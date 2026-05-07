
import seaborn as sns
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import gnuplot_style as gp


files = [
    "out/basilbenchbase-catcatgtirb/tv_veri_result.csv",
    "out/basilbenchbase-datedategtirb/tv_veri_result.csv",
    "out/basilbenchbase-stringsstringsgtirb/tv_veri_result.csv",
    "out/basilbenchcntlm-nodukcntlm-noduk_gtirb/tv_veri_result.csv",
    "out/basilbenchcntlm-nodukcntlm-nodukgtirb/tv_veri_result.csv",
    "out/basilbenchgzipgzip_gtirb/tv_veri_result.csv",
    "out/basilbenchgzipgzipgtirb/tv_veri_result.csv",
    "out/brokendsa-basilbenchbase-catcatgtirb/tv_veri_result.csv",
    "out/brokendsa-/tv_veri_result.csv",
]

cols = ["slug", "program", "proc", "split", "transform",  "result", "time"]
data = []

d1 = {}

k = 0
j = 0

# only get unsat
for i in files:
    with open(i, 'r') as f:
        for line in f.readlines():
            line = line.strip()
            if line == "file,sizebytes,outcome,time":
                continue;
            k = k + 1
            secs = line.split(",")
            name = secs[0]
            size = int(secs[1])
            result = secs[2]

            if result != 'unsat':
                print(name)
                continue
            time = float(secs[3])
            if False:
                j = j+ 1
                continue
            ex = name.split("$")[0]
            tf = name.split("$")[1]
            if tf == "AssumeCallPreserved":
                continue
            proc = name.split("$")[2]
            spl = name.split("$")[3]
            data.append(([name,ex, proc, spl, tf, result, time ]))

print((float(k) - j)* 100.0 / (float(k))) 

sns.set_style("whitegrid")


data = pd.DataFrame((data), columns=cols)
#data = data.assign(A = lambda x: x['time'].str.extract('(\d+)'))

#print(data.groupby(['transform'],as_index=False).agg({'time': 'sum'}))

n_bins = 5

fig, (ax2) = plt.subplots(nrows=1, ncols=1, figsize=(5,2))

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

#for label, df in data.groupby('transform'):
#    df.time.plot(kind="hist", histtype='bar', density=True, bins=n_bins, ax=ax, label=label)


#sns.barplot(data.groupby('transform').agg({'time':'sum'}), y='time', x='transform', ax=ax1, hue='transform', order=['Parameters', 'GuardCleanup', 'CopyProp', 'DSA'])
sns.barplot(data, y='time', x='transform', ax=ax2, hue='transform', order=['Parameters', 'DSA', 'CopyProp', 'GuardCleanup'])
#ax = sns.displot(data, x='time', bins=15, hue='transform', multiple='fill', ax=ax2)

#ax1.set(title="Total time by transform",
#       ylabel="time (s)", xlabel=None)

ax2.set(ylabel="time (s)", xlabel=None)


fig.tight_layout()
plt.savefig("out/plot.pdf")

#ax.show()
#for i in data['transform'].unique():
#    ax.hist(data[data['transform'] == i]['time'], n_bins, density=True, histtype='bar')
#plt.show()
#plt.show()
