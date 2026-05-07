
from functools import reduce

def acc_res(a, b):
    u,s,to = a
    if b == "sat":
        return (u,s+1,to)
    elif b == "unsat":
        return (u+1,s,to)
    else:
        print((b))
        return (u,s,to+1)

def agg_result(series):
    return reduce(lambda x, y : acc_res(x,y), series, (0,0,0))
