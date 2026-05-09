import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import gnuplot_style as gp

# https://gist.github.com/felixvuo/403bad18aa59e159680387121b5f80e1


import argparse
import util


parser = argparse.ArgumentParser(description='Process some integers.')
parser.add_argument('files', metavar='F', type=str, nargs='+',
                    help='csv files to process')
parser.add_argument('-e','--exclude',action='append',nargs='+',
    metavar=('exclude'),help='help:')
parser.add_argument('-l','--label',action='append',nargs='+',
    metavar=('label'),help='help:', default=[])
args = parser.parse_args()

files=args.files

data = {}

aggdata = {}
aggrules = {}

def proc(df):
    df.rename(columns={
        df.columns[0]: "result",
        df.columns[1]: "time",
    }, inplace=True)

#    df = df.sort_values(by='time')
    df['solved'] = range(len(df))
    df['cumulative'] = df['time'].cumsum()
    #    df = df.drop(columns=['result', 'time'])
#    df = df[df['result'] == 'unsat']

    #    df = df[df['cumulative'] <= 2500]

    return df

aggdata = []

labels = dict(map(lambda x : x[0].split("="), args.label))

def label(l):
    if labels.get(l) is None:
        return l
    else:
        return labels[l]


for f in files:
    ack = pd.read_csv(f)
    for c in ack.iloc[:, 1:-1]:
        if (not c.endswith(".time")) and (not c == "") and not [c] in args.exclude:
            r = ack[[c, c + ".time"]]
            data[label(c)] = proc(r)

            u,s,to = util.agg_result(ack[c])
            row = [label(c), u, s, to, ack[c + ".time"].sum() / 60.0]
            aggdata.append(row)


print(pd.DataFrame(aggdata, columns=["solver", "unsat", "sat", "unk", "time (min)"]))



params = {'text.usetex' : True,
          'font.size' : 11,
          'font.family' : 'times',
          }
plt.rcParams.update(params) 


fig,ax = plt.subplots(figsize=(5,3))

xticks=[0,      232,      464,      696,      928]
xticks=[0,    116, 232, 348,      464, 580,  696,  812, 928]
xlabels= ["0", "ACP", "", "CopyProp", "", "DSA", "", "GuardCleanup", ""]
ax.set_xticks(xticks, labels=xlabels)

ax.set_ylim(top=1000)
ax.axvspan(0, 232, color='grey', alpha=0.3)
ax.axvspan(465, 696, color='grey', alpha=0.3)

#ax.set_yscale('log');
markers = ['x', '+', 'o', '1', 'o']
i = 0
for (s,df) in data.items():
    ax.plot(df['solved'], df['cumulative'],   label=s,linestyle=None,linewidth=1)
    i += 1

plt.grid(True)
ax.set(title="Cumulative time for number of cuts solved",
       xlabel="Progress (no. cuts solved) ", ylabel="Cumulative time (s)")
fig.tight_layout()
ax.legend()

plt.savefig("comparison_plot_cactus.pdf", 
            dpi=1000, 
            bbox_inches='tight', 
            )


#plt.show()

