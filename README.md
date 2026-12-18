<p align="center">
  <img src="./icon.svg" alt="JupyterLab" width="64" height="64">
</p>

<h1 align="center">NoctNode JupyterLab</h1>

<p align="center">Explore CSV files, chart trends and test a model in a Python notebook on CPU.</p>

| Environment | Details |
| --- | --- |
| Version | `4.7.0-py312-r1` |
| Platform | Ubuntu 24.04 · x86-64 · CPU |
| Notebook | JupyterLab 4.7.0 · Python 3.12 |
| Data | NumPy 2.5.5 · pandas 3.1.2 |
| Tools | Matplotlib 3.11.2 · scikit-learn 1.10.0 |

Choose a **CPU** plan. Under **Preinstalled environment**, select **JupyterLab** and check the version above. Open the web terminal or connect over SSH when the instance is running.

## Start a notebook server

```bash
cd /home/work
source /opt/jupyter/bin/activate
jupyter lab --no-browser --ip=127.0.0.1 --port=8888
```

## Open the app on your computer

Keep the service running. In a separate **local** terminal, copy the SSH command from the instance details and insert `-N -L 127.0.0.1:8888:127.0.0.1:8888` immediately after `ssh`. Keep the original login, host and SSH port. Leave that terminal open and visit `127.0.0.1:8888` in your browser.

Paste the sign-in token printed by JupyterLab into the login page. Keep it private. In the launcher, choose **Notebook → Python 3**.

## Plot three measurements

Paste this into one cell and press **Shift + Enter**. The example uses no external data.

```python
import pandas as pd
from matplotlib import pyplot as plt

df = pd.DataFrame({"run": ["A", "B", "C"], "seconds": [12, 14, 16]})
print(df["seconds"].mean())
df.plot.bar(x="run", y="seconds", legend=False, rot=0)
plt.ylabel("Seconds")
plt.savefig("/home/work/timings.png")
plt.show()
```

Expect `14.0` and a bar chart. To use your own file, upload it in the file browser and load it with `pd.read_csv("your-file.csv")`.

## Troubleshooting

**Lost the token?** Open a second instance terminal and run `/opt/jupyter/bin/jupyter server list`.

**Browser cannot connect?** Check that the SSH tunnel is still open. If port 8888 is taken locally, change only the first 8888 in the tunnel to 8889 and visit `127.0.0.1:8889`.

> Keep your files in `/home/work` and back them up outside the instance before destroying it. Closing a terminal does not stop billing for a running instance.
