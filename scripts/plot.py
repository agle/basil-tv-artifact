import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import gnuplot_style as gp

# https://gist.github.com/felixvuo/403bad18aa59e159680387121b5f80e1

ack = pd.read_csv("out/ackermann.csv")
axiom = pd.read_csv("out/axiom.csv")
uf = pd.read_csv("out/uf.csv")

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

    return df

sanity_ack = ack[['tvsanity', 'tvsanity.time']]
cvc_ack = ack[['cvc5', 'cvc5.time']]
z3_ack = ack[['z3', 'z3.time']]

z3_axiom = axiom[['z3', 'z3.time']]
cvc_axiom = axiom[['cvc5quf', 'cvc5quf.time']]

cvc_uf = uf[['cvc5uf', 'cvc5uf.time']]
z3_uf = uf[['cvc5uf', 'cvc5uf.time']]

data = {
    "Ack. incremental": proc(sanity_ack),
    "Ack. CVC5": proc(cvc_ack),
    "Ack. Z3": proc(z3_ack),
    "Axiom Z3":  proc(z3_axiom),
    "Axiom CVC5": proc(cvc_axiom),
    "UF Z3":  proc(z3_uf),
    "UF CVC5": proc(cvc_uf)
}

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
    ax.plot(df['cumulative'], df['solved'], label=s,linestyle=None)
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


