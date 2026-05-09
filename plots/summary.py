
import seaborn as sns
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import gnuplot_style as gp
from functools import reduce
from util import *
import tabulate


import argparse

parser = argparse.ArgumentParser(description='Process some integers.')
parser.add_argument('files', metavar='F', type=str, nargs='+',
                    help='csv files to process')
parser.add_argument('--summary', dest='tool', action='store_const',
                    const="summary", default="summary",
                    help='summary table')
parser.add_argument('--procs', dest='tool', action='store_const',
                    const="procs", default="summary",
                    help='list procs')
args = parser.parse_args()

files=args.files


cols = ["slug", "program", "proc", "split", "transform",  "result", "time"]
data = []

d1 = {}

k = 0
j = 0

guardinfo = {}

# only get unsat
for i in files:


    with open(i + "/output", 'r') as f:
        i = i.removesuffix("/")
        label = "out/" + (i.removesuffix("/").split("out/")[-1])
        linfo =  {'before-stmt-count': 1, 'before-guard-total-count': 1, 'before-guard-simple-count': 0, 
                  'before-guard-complex-unique-count': 0, 'before-guard-complex-HasFlagRegisters-count': 0, 
                'after-guard-total-count': 1, 'after-guard-simple-count': 1, 'after-guard-complex-unique-count': 0, 
                  'after-stmt-count': 0}
        for l in f.readlines():
            if not "tv-eval-marker" in l:
                continue
            segs = l.split("tv-eval-marker:")[1].strip().split(" ")[0].split('=')
            linfo[segs[0]] = int(segs[1])

        gbefore = linfo['before-guard-total-count']
        gsimp = linfo['after-guard-simple-count']
        gsimp = 100 * float(gsimp) / gbefore

        stmtbefore = linfo['before-stmt-count']
        stmtdelta = 100.0 * (linfo['after-stmt-count'] - stmtbefore) / stmtbefore


        guardinfo[label] = (stmtbefore, stmtdelta, gbefore, gsimp)



    with open(i + "/tv_veri_result.csv", 'r') as f:

        for line in f.readlines():
            line = line.strip()
            if line == "file,sizebytes,outcome,time":
                continue;
            k = k + 1
            secs = line.split(",")
            name = secs[0]
            size = int(secs[1])
            result = secs[2]

            #if result != 'unsat':
            #    continue
            time = float(secs[3])
            ex = name.split("$")[0]
            tf = name.split("$")[1]
            #if tf == "AssumeCallPreserved":
            #    continue
            proc = name.split("$")[2]
            spl = name.split("$")[3]
            data.append(([name,ex, proc, spl, tf, result, time ]))


sns.set_style("whitegrid")


data = pd.DataFrame((data), columns=cols)
#data = data.assign(A = lambda x: x['time'].str.extract('(\d+)'))

#print(data.groupby(['transform'],as_index=False).agg({'time': 'sum'}))

n_bins = 5

fig, (ax2) = plt.subplots(nrows=1, ncols=1, figsize=(7,2))

params = {'text.usetex' : True,
          'font.size' : 11,
          'font.family' : 'times',
          }
plt.rcParams.update(params) 





x = {}

"""
for name, df in data.groupby('transform'):
    df = pd.DataFrame(df)
    df = df.sort_values(by='time')
    df['cum'] = df.time.cumsum()
    df['idx'] = range(len(df))
    ax1.plot(df['cum'], df['idx'] , label=name)

ax1.legend()

ax1.set(title="Cumulative time by transform",
       ylabel="Cuts solved", xlabel="Cumulative time (s)")
"""

#jx = pd.DataFrame(x)

#x.plot()

#pd.DataFrame(x).plot.hist(bins=n_bins, ax=ax, fill=False)

def plot():
    #    df.time.plot(kind="hist", histtype='bar', density=True, bins=n_bins, ax=ax, label=label)

    order = [
        'nop-init',
        'nop-params',
        'nop-dsa',
        'nop-copyprop',
        'nop-guardcleanup',
    ]

    #sns.barplot(data.groupby('transform').agg({'time':'sum'}), y='time', x='transform', ax=ax1, hue='transform', order=['Parameters', 'GuardCleanup', 'CopyProp', 'DSA'])
    sns.barplot(data, y='time', x='transform', ax=ax2, hue='transform', order=order)
    #ax = sns.displot(data, x='time', bins=15, hue='transform', multiple='fill', ax=ax2)

    #ax1.set(title="Total time by transform",
    #       ylabel="time (s)", xlabel=None)

    ax2.set(ylabel="time (s)", xlabel=None)


    fig.tight_layout()
    plt.savefig("plot.pdf")

    #ax.show()
    #for i in data['transform'].unique():
    #    ax.hist(data[data['transform'] == i]['time'], n_bins, density=True, histtype='bar')
    #plt.show()
    #plt.show()


def compare_res(a, b):
    if b == "sat":
        return "sat"
    elif b == "unknown":
        return "sat"
    elif b == "":
        return "sat"
    return a



def proc():
    df = data
    e = df[df['transform'] == "PerturbExpr"]
    with pd.option_context('display.max_rows', None,
                        'display.max_columns', None,
                        'display.precision', 3,
                        ):
        proc = e.groupby(['proc'],as_index=False).agg({'result': (lambda series : reduce(lambda x, y : compare_res(x,y), series)), 'time': 'sum' })
        print(proc)



def join_res(a):
    u,s,to = a
    if (s > 0):
        return "sat"
    elif to > 0:
        return "unknown"
    else:
        return "unsat"

def agg_proc(series):
    return reduce(lambda x, y : acc_res(x,join_res(y)), series, (0,0,0))

def summary_table():
    df = data
    summary = pd.DataFrame({"prog": [], "stmts": [] , "Delta stmt. %": [] , "guards" : [], "simp. guards %": [], "result U,S,TO":[],"procs U,S,TO": [], "time (min)": [], 'time U (min)': [], 'time U max': []})
    for label,df in  df.groupby(['program']):
        label = label[0].removesuffix("/")
        res=df.agg({'result': agg_result, 'time': 'sum' })
        res.time /= 60
        by_proc = df.groupby(['proc']).agg({'result': agg_result})
        proc_res = by_proc.agg({'result': agg_proc})['result']

        utime=df[df['result'] == 'unsat'].agg({'time': 'sum' })['time'] / 60.0
        umax=df[df['result'] == 'unsat'].agg({'time': 'max' })['time'] / 60.0


        (stmtbefore, stmtdelta, gbefore, gsimp) = guardinfo[label]

        row = pd.DataFrame({"prog": [label], "stmts": [stmtbefore] , "Delta stmt. %": [stmtdelta] , 
                            "guards" : [gbefore], "simp. guards %": [gsimp], 
                            "result U,S,TO":[res['result']], "procs U,S,TO": [proc_res], 
                            "time (min)": [res['time']], 'time U (min)': [utime] , 'time U max': [umax]} )
        summary=pd.concat([summary, row])
    print(tabulate.tabulate(summary, headers='keys', tablefmt='psql'))



if (args.tool == "summary"):
    summary_table()
if (args.tool == "procs"):
    proc()

