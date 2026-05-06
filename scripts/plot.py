import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import gnuplot_style as gp

# https://gist.github.com/felixvuo/403bad18aa59e159680387121b5f80e1


import argparse

parser = argparse.ArgumentParser(description='Process some integers.')
parser.add_argument('files', metavar='F', type=str, nargs='+',
                    help='csv files to process')
args = parser.parse_args()

files=args.files

data = {}

def proc(df):
    df.rename(columns={
        df.columns[0]: "result",
        df.columns[1]: "time",
    }, inplace=True)

    df = df[df['result'] == 'unsat']
    df = df.sort_values(by='time')
    df['cumulative'] = df['time'].cumsum()
    #    df = df.drop(columns=['result', 'time'])
    df['solved'] = range(len(df))

    df = df[df['cumulative'] <= 2500]

    return df


for f in files:
    ack = pd.read_csv(f)
    for c in ack.iloc[:, 1:-1]:
        if (not c.endswith(".time")) and (not c == ""):
            r = ack[[c, c + ".time"]]
            data[c] = proc(r)




sanity = ack[['tvsanity', 'tvsanity.time']]
axiom = ack[['axiom', 'axiom.time']]
ackermann = ack[['ackermann', 'ackermann.time']]
#incr = ack[['Incr', 'Incr.time']]
#incr_dom = ack[['IncrDom', 'IncrDom.time']]
#incr_dom_spec = ack[['IncrDomSpecFI', 'IncrDomSpecFI.time']]
#incr_fallback = ack[['IncrFallback', 'IncrFallback.time']]



#data = pd.concat(data, ignore_index=True)

### Mk Plot

#Direct input 
#plt.rcParams['text.latex.preamble']=[r"\usepackage{lmodern}"]
#Options

params = {'text.usetex' : True,
          'font.size' : 11,
          'font.family' : 'times',
          }
plt.rcParams.update(params) 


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

plt.savefig("graph.pdf", 
            #This is simple recomendation for publication plots
            dpi=1000, 
            # Plot will be occupy a maximum of available space
            bbox_inches='tight', 
            )


