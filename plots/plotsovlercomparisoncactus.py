import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
import gnuplot_style as gp

# https://gist.github.com/felixvuo/403bad18aa59e159680387121b5f80e1

import os.path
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

transform_order = ['DSA', 'CopyProp', 'GuardCleanup']
transform_labels = ['DSA', 'CopyProp', 'GuardCleanup']

def proc(df):
    df.rename(columns={
        df.columns[0]: "result",
        df.columns[1]: "time",
    }, inplace=True)

    data: list[dict] = df.to_dict(orient='records')

    data = [row for row in data if row['transform'] in transform_order]

    # this line moves all timeouts to the right of each transform block.
    data.sort(key=lambda row: (transform_order.index(row['transform']), row['result'] == 'timeout'))

    # data = [row & {'time'}]

    df = pd.DataFrame.from_records(data)

    # df = df.sort_values(by='time')
    df.loc[(df['result'] == 'timeout'), 'time'] = 0
    df['cumulative'] = df['time'].cumsum()
    #    df = df.drop(columns=['result', 'time'])
    df['solved'] = range(len(df))

    for i, k in enumerate(transform_order):
        before_sum = df.loc[(df['transform'].isin(transform_order[:i])), 'time'].sum()
        df.loc[(df['transform'] == k), 'cumulative'] -= before_sum
        max_cum = df.loc[(df['transform'] == k), 'cumulative'].max()
        df['cumulative'] = np.ma.masked_where(
            (df['transform'] == k) & (df['cumulative'] == max_cum),
            df['cumulative']
        )

    df['cumulative'] = np.ma.masked_where(df['result'] == 'timeout', df['cumulative'])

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
            r = ack[[c, c + ".time", "problem"]]

            # expecting filename like:
            # .../cntlm-axiom/$AssumeCallPreserved$acl_add_4213600$split-1.smt2

            r['series'] = label(c)
            r['transform'] = r.apply(
                lambda row: os.path.basename(row['problem']).strip('$').split('$')[0],
                axis=1
            )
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

fig,ax = plt.subplots(figsize=(5,2.5))

# ax.set_yscale('log');
markers = ['x', '+', 'o', '1', 'o']
i = 0
items_per_transform = 0
items = 0
for (s,df) in data.items():
    ax.plot(df['solved'], df['cumulative'],   label=s,linestyle=None,linewidth=1)
    i += 1

    items_per_transform = len(df[(df['transform'] == 'GuardCleanup')])
    items = len(df)
    print(frozenset(df['transform']))
assert items_per_transform > 0
assert items > 0

plt.grid(True)
plt.xticks(np.arange(0, items+1, step=items_per_transform), labels=[])
plt.xticks(np.arange(items_per_transform//2, items, step=items_per_transform), minor=True, labels=transform_labels, size='x-small')
upper_time = 500
plt.yticks(np.arange(0, upper_time, step=60), minor=True)
plt.yticks(np.arange(0, upper_time, step=120))
plt.ylim(0, upper_time)
plt.xlim(0, items + 1)
ax.set(title="Cumulative time for number of cuts solved",
       xlabel="Cuts solved", ylabel="Cumulative time (s)")
# fig.tight_layout()
ax.legend(loc='upper right', fontsize='small')

plt.savefig("comparison_plot_cactus.pdf",
            dpi=1000,
            bbox_inches='tight',
            )


#plt.show()

