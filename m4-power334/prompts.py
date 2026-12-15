TOPICS = [
    ('请总结下列水文记录，并指出变化趋势。', '河流水位为{j}厘米，观测员同步记录了降雨量和风速。', '请用一句话概括。'),
    ('Calculate the total cost from a warehouse ledger.', 'Order {j} includes four bolts, three washers, and two nuts. ', 'List the quantities by type.'),
    ('请解释这段程序中循环的作用。', 'for sample_{j} in dataset: counts.update(sample_{j})\n', '它统计的是什么？'),
    ('Summarize the observations from a greenhouse.', 'Plot {j} received water on Monday and showed new leaves on Thursday. ', 'What changed after watering?'),
    ('整理下面的列车时刻信息。', '第{j}班列车在上午出发，下午抵达，途经三站。', '请提取共同点。'),
    ('Review this experimental notebook.', 'Trial {j}: the reference remained constant while the sensor warmed. ', 'Suggest one follow-up measurement.'),
    ('根据订单写一份简短交接。', '货架{j}存有两箱茶叶和一箱咖啡，需核对标签。', '交接时应核对什么？'),
    ('Write a concise release note.', 'Build {j} adds a CSV export and fixes the date format in reports. ', 'Summarize the user-visible changes.')
]

def prompts(tok, length, batch, block):
    def encode(s): return tok.encode(s,add_special_tokens=False)
    rows=[]
    for i in range(batch):
        head, body, tail = TOPICS[(i+block)%len(TOPICS)]
        ids=encode(head+'\n')
        end=encode('\n'+tail)
        j=0
        while len(ids)+len(end)<length:
            ids+=encode(body.format(j=100*i+block+j))
            j+=1
        rows.append(ids[:length-len(end)]+end)
    assert all(len(r)==length for r in rows)
    return rows
