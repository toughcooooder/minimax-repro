#include <cublasLt.h>
#include <array>
#include <vector>
#include <cstdio>
#include <memory>

// Pointers are column-major views of row-major (N,K), (M,K), (M,N).
struct Plan {
    cublasLtHandle_t lt{};
    cublasLtMatmulDesc_t operation{};
    cublasLtMatrixLayout_t w{}, x{}, y{};
    cublasLtMatmulPreference_t pref{};
    std::vector<cublasLtMatmulAlgo_t> algorithms;
    ~Plan() {
        if (pref) cublasLtMatmulPreferenceDestroy(pref);
        if (y) cublasLtMatrixLayoutDestroy(y);
        if (x) cublasLtMatrixLayoutDestroy(x);
        if (w) cublasLtMatrixLayoutDestroy(w);
        if (operation) cublasLtMatmulDescDestroy(operation);
        if (lt) cublasLtDestroy(lt);
    }
};
#define REQUIRE(call) do { if ((call) != CUBLAS_STATUS_SUCCESS) { std::fprintf(stderr,"failed %s\n", #call); return nullptr; } } while(0)
extern "C" Plan* create_plan(int m, int n, int k, int* count) {
    std::unique_ptr<Plan> p(new Plan);
    REQUIRE(cublasLtCreate(&p->lt));
    REQUIRE(cublasLtMatmulDescCreate(&p->operation, CUBLAS_COMPUTE_32F, CUDA_R_32F));
    cublasOperation_t trans = CUBLAS_OP_T;
    REQUIRE(cublasLtMatmulDescSetAttribute(p->operation, CUBLASLT_MATMUL_DESC_TRANSA, &trans, sizeof(trans)));
    REQUIRE(cublasLtMatrixLayoutCreate(&p->w, CUDA_R_16BF, k, n, k));
    REQUIRE(cublasLtMatrixLayoutCreate(&p->x, CUDA_R_16BF, k, m, k));
    REQUIRE(cublasLtMatrixLayoutCreate(&p->y, CUDA_R_16BF, n, m, n));
    REQUIRE(cublasLtMatmulPreferenceCreate(&p->pref));
    // Zero temporary workspace and no split-K keep the candidate arithmetic comparable.
    std::array<cublasLtMatmulHeuristicResult_t,32> result;
    int found=0;
    REQUIRE(cublasLtMatmulAlgoGetHeuristic(p->lt,p->operation,p->w,p->x,p->y,p->y,p->pref,result.size(),result.data(),&found));
    for (int i=0; i<found; ++i) {
        const auto& r=result[i];
        int split=0;
        REQUIRE(cublasLtMatmulAlgoConfigGetAttribute(&r.algo,CUBLASLT_ALGO_CONFIG_SPLITK_NUM,&split,sizeof(split),nullptr));
        if (r.state==CUBLAS_STATUS_SUCCESS && !r.workspaceSize && split<=1) p->algorithms.push_back(r.algo);
    }
    *count=p->algorithms.size();
    return p.release();
}
extern "C" int algorithm_config(Plan* p, int index, int attr) {
    int result=-1;
    cublasLtMatmulAlgoConfigGetAttribute(&p->algorithms.at(index),static_cast<cublasLtMatmulAlgoConfigAttributes_t>(attr),&result,sizeof(result),nullptr);
    return result;
}
extern "C" int execute_plan(Plan* p,int index,const void* w,const void* x,void* y,cudaStream_t stream) {
    const float one=1, zero=0;
    return cublasLtMatmul(p->lt,p->operation,&one,w,p->w,x,p->x,&zero,y,p->y,y,p->y,&p->algorithms.at(index),nullptr,0,stream);
}
