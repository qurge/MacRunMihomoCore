# Mac 运行 Mihome 内核

mac 下面有很多 clash 的 gui 客户端，他们都是基于 mihomo 内核进行开发。借鉴在 windows 下面使用服务形式运行，同样的思路在 mac 下面运行，内存占用基本上和 windows 差不多。

## 版本信息

- 使用设备：Apple M4 Pro
- 系统版本：macOS 15.5
- mihomo 版本：mihomo-darwin-arm64-v1.19.31.gz

## 配置 ~/.zshrc

```shell
echo '[ -f "$HOME/.config/mihomo/mihomo.sh" ] && source "$HOME/.config/mihomo/mihomo.sh"' >> ~/.zshrc && source ~/.zshrc
```

## 使用方法

```shell
ms
mx
```

## 目录结构

```text
~/.config/mihomo/
├── mihomo-darwin-arm64   # mihomo 二进制文件
├── config.yaml           # 配置文件
└── mihomo.sh             # 管理脚本
```

## 其他

可以搭配管理面板进行管理，查看等操作

配置文件添加以下内容

```yaml
external-controller: 127.0.0.1:9090
external-ui: ui
external-ui-url: "https://github.com/Zephyruso/zashboard/releases/latest/download/dist.zip"
```

打开网址 `http://127.0.0.1:9090/ui` 进行查看
