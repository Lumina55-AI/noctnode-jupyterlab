<p align="center">
  <img src="./icon.svg" alt="JupyterLab" width="64" height="64">
</p>

<h1 align="center">NoctNode JupyterLab</h1>

<p align="center">Analyze tables, plot charts, and validate lightweight models in a browser notebook on CPU.</p>

| Environment | Details |
| --- | --- |
| Version | `4.7.0-py312-r2` |
| Platform | Ubuntu 24.04 · x86-64 · CPU |
| Notebook | JupyterLab 4.7.0 · Python 3.12 (`/opt/jupyter`) |
| Data & ML | NumPy 2.5.5 · pandas 3.1.2 · Matplotlib 3.11.2 · scikit-learn 1.10.0 |
| Utilities | Git, `curl`, `wget`, Vim, nano, `tmux`, `jq`, `htop`, `unzip` |

This template runs on CPU and does not include GPU libraries or C/C++ compilers. Bring your own datasets.

Choose a **CPU** plan. Under **Preinstalled environment**, select **JupyterLab** and check the version shown above. Once the instance is running, open the web terminal or connect over SSH.

## Start JupyterLab

```bash
cd /home/work
/opt/jupyter/bin/jupyter lab --no-browser --ip=127.0.0.1 --port=8888
```

## Open the notebook from your computer

Keep the server running. Open a new terminal on **your own computer**, copy the instance's SSH command, insert `-N -L 127.0.0.1:8888:127.0.0.1:8888` right after `ssh`, and keep the login user, host, and port unchanged. Leave that terminal open and visit `127.0.0.1:8888` in your browser.

Paste the login token shown by JupyterLab (do not share it) and choose **Notebook → Python 3**.

## Plot three measurements

Paste the code below into a cell and press **Shift + Enter**. It runs offline without downloading data.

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

Expect `14.0`, a bar chart, and `timings.png` in the file browser. For your own data, upload a CSV in the left sidebar and read it with `pd.read_csv("your-file.csv")`.

## Troubleshooting

**Need extra Python packages for a project?** Create a project virtual environment in `/home/work` (`python -m venv .venv && source .venv/bin/activate`) and install packages with `python -m pip install`. To add a custom kernel for JupyterLab, install `ipykernel` in `.venv` and run `python -m ipykernel install --user --name project`.

**Lost the login token?** Run `/opt/jupyter/bin/jupyter server list` in another terminal on the instance.

**Browser cannot connect?** Make sure the SSH tunnel is still running. If port `8888` is busy on your computer, change only the first `8888` in `-L` to `8889` and open `127.0.0.1:8889`.

> Save your work in `/home/work` and back it up outside the instance before destroying it. Closing the terminal leaves the instance running and billable.
