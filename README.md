# LPT3000 Linux 版

## 简介
由 LPT3000 系列软件的非官方 Linux 的程序。

## 快速开始
```bash
mkdir LPT3000 && cd LPT3000
./install.sh && ./run.sh
```

## 系统要求
- x86-64 Linux/Deepin，GTK 运行库

## 界面说明
### 统计面板
- **实时电流**: 当前电流(大字) + 当前/最大/最小/平均/RMS
- **实时电压**: 当前电压(大字) + 当前/最大/最小/平均/RMS
- **功率**: 实时/累计/平均
### 图表
- 功率/时间 曲线，Y轴自适应间隔+居中
- 时间轴滚动窗口，右上角可选: 0.0001s ~ 3600s
### 重置按钮
- 清除所有历史数据和图表，重新开始绘制

## 连接设备前置条件
1. 用户在 dialout 组: `sudo usermod -aG dialout $USER`(重启动生效)
2. 若有 ModemManager，装 udev 规则(已含在 install.sh)

## 文件说明
- LPT3000Linux     主程序
- run.sh/install.sh  启动/安装脚本
- Config.ini        配置文件
- Fonts/DigitalNumbers.ttf  数字字体(可替换)
- *.dotx            报告模板

## 界面
![界面](./LPT3000Linux.png)

## 下载
![下载](./LPT3000Linux.tar.gz)
