<p align="center">
  <img src="./icon.svg" alt="JupyterLab" width="64" height="64">
</p>

<h1 align="center">NoctNode JupyterLab</h1>

<p align="center">在 CPU 上用 Python 笔记本处理表格、绘制图表和验证轻量模型。</p>

| 环境 | 说明 |
| --- | --- |
| 镜像版本 | `4.7.0-py312-r3` |
| 运行平台 | Ubuntu 24.04 · x86-64 · CPU |
| 笔记本 | JupyterLab 4.7.0 · Python 3.12（`/opt/jupyter`） |
| 数据与建模 | NumPy 2.5.5 · pandas 3.1.2 · Matplotlib 3.11.2 · scikit-learn 1.10.0 |
| 常用工具 | Git、`curl`、`wget`、Vim、nano、`tmux`、`jq`、`htop`、`unzip` |

该模板运行在 CPU 上，不含 GPU 库或 C/C++ 编译器，业务数据集需自行准备。

创建实例时选择 **CPU** 套餐，在「预装环境与应用」中选择 **JupyterLab**，核对上表中的版本。实例运行后，打开网页终端或通过 SSH 登录。

## 启动笔记本服务

```bash
cd /home/work
/opt/jupyter/bin/jupyter lab --no-browser --ip=127.0.0.1 --port=8888
```

## 在自己的电脑上打开页面

保持服务运行。在**自己电脑**上另开终端，复制实例详情里的 SSH 命令，在 `ssh` 后插入 `-N -L 127.0.0.1:8888:127.0.0.1:8888`，保留原来的登录名、地址和 SSH 端口。执行后不要关闭这个终端，在浏览器访问 `127.0.0.1:8888`。

在登录页粘贴 JupyterLab 启动时显示的令牌，请勿分享。进入启动页，选择 **Notebook → Python 3**。

## 绘制三次测量结果

将下面的代码复制到一个单元格，按 **Shift + Enter** 运行。示例无需下载数据。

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

应看到均值 `14.0` 和一张柱状图，文件栏里会出现 `timings.png`。处理自己的数据时，用左侧文件栏上传 CSV，再用 `pd.read_csv("your-file.csv")` 读取。

## 常见问题

**需要为项目安装额外 Python 包？** 在 `/home/work` 的项目目录中创建虚拟环境（`python -m venv .venv && source .venv/bin/activate`），再用 `python -m pip install` 安装。若要在笔记本中切换该环境，安装 `ipykernel` 后执行 `python -m ipykernel install --user --name project`。

**找不到登录令牌？** 在实例中另开终端运行 `/opt/jupyter/bin/jupyter server list`。

**浏览器打不开？** 确认 SSH 隧道还在运行。若本机 8888 端口已被占用，只把转发参数里的第一个 8888 换成 8889，再访问 `127.0.0.1:8889`。

> 请将文件保存在 `/home/work`，销毁实例前先备份到实例外。关闭终端后，运行中的实例仍会计费。
