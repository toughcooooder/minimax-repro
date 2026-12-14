"""Two integer operations only. No power sensor, frequency search or actuator model."""
def signed(v):
    return ((v+2**31)%2**32)-2**31

def q12(x,r):
    return ((x*r & 0xffffffff)+2048)>>12

def step(history,index,limit,measurement,h,lo,hi):
    """One update. The caller supplies the actual initial history and index."""
    if not history:return limit,None,None,index
    if not 0<h<=255 or not 0<=lo<=hi<65536 or not 0<=index<len(history)<=255:
        raise ValueError('invalid active policy')
    history[index]=signed(measurement-limit)
    err=signed(sum(history))
    raw=signed(limit-((abs(err)//h)*(-1 if err<0 else 1)))
    return min(q12(limit,hi),max(q12(limit,lo),raw,0)),err,raw,(index+1)%len(history)

def smooth(old,candidate,up,down):
    """Input is the already normalized previous value and candidate, before x1000."""
    gain=up if candidate>old else down
    if not gain:return candidate
    delta=q12(abs(old-candidate),gain)
    return (old+(delta if candidate>old else -delta))&0xffffffff
