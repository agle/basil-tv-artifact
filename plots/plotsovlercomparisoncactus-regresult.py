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
args = parser.parse_args()

files=args.files

data = {}

aggdata = {}
aggrules = {}

def proc(df):

    df = df[df['outcome'] == 'unsat']
    print(df)
#    df = df.sort_values(by='time')
    df['cumulative'] = df['time'].cumsum()
    #    df = df.drop(columns=['result', 'time'])
    df['solved'] = range(len(df))

    #    df = df[df['cumulative'] <= 2500]

    return df

aggdata = []


for f in files:
    if len(f.split("=")) > 1:
        label = f.split("=")[1]
    else:
        label = f
    f = f.split("=")[0]

    ack = pd.read_csv(f)
    print(ack)
    print(data)
    print(label)
    r =  proc(ack)
    print(r)
    data[label] = r

    u,s,to = util.agg_result(ack["outcome"])
    row = [label, u, s, to, ack["time"].sum() / 60.0]
    aggdata.append(row)


print(pd.DataFrame(aggdata, columns=["solver", "unsat", "sat", "unk", "time (min)"]))



#params = {'text.usetex' : True,
#          'font.size' : 11,
#          'font.family' : 'times',
#          }
#plt.rcParams.update(params) 


fig,ax = plt.subplots(figsize=(5,3))

markers = ['x', '+', 'o', '1', 'o']
i = 0
for (s,df) in data.items():
    ax.plot(df['cumulative'], df['solved'], label=s,linestyle=None,linewidth=1)
    i += 1

plt.grid(True)
ax.set(title="Cumulative time for number of cuts solved",
       ylabel="Cuts solved", xlabel="Cumulative time (s)")
fig.tight_layout()
ax.legend()

plt.savefig("out/comparison_plot_cactus.pdf", 
            dpi=1000, 
            bbox_inches='tight', 
            )


#plt.show()

