# PonWrt-XG140G-KmodDummy 构建说明

本目录基于 `wpm369079365/ponwrt-xg140g`，用于编译带 `kmod-dummy` 的 XG-140G-MD 固件，方便后续安装 Nikki。

## 改了什么

- `.config` 增加 `CONFIG_PACKAGE_kmod-dummy=y`
- 移除 SMB/Samba、KSMBD、NFS、OpenList、Transmission/aria2、miniDLNA、WSDD2、Avahi、vlmcsd
- 保留 HomeProxy + sing-box 作为备用代理
- 保留 USB 存储与自动挂载，便于备份
- `diy-part1.sh` 保留 XG-140G-MD 设备别名补丁
- `diy-part2.sh` 不写入实际 LAN IP、root 密码或运营商配置

## 构建

1. 把本目录内容推到你的 GitHub 仓库（或 fork `wpm369079365/ponwrt-xg140g` 后替换文件）。
2. GitHub Actions 里运行 **Build XG-140G-MD**。
3. 下载 artifact 里的 `ponwrt-airoha-an7581-nokia_xg-040g-md-ubi-squashfs-sysupgrade.itb`。
4. 检查镜像大小，确认小于当前 `fit` 卷 89MB 左右。

## 刷机前

```bash
sysupgrade -b /tmp/ponwrt-config-before-upgrade.tar.gz
```

保存当前配置和旧 sysupgrade 镜像，作为回滚。

## 刷机

LuCI → 系统 → 备份/升级 → 刷入新 sysupgrade，勾选“保留配置”。

## 刷完后装 Nikki

```bash
wget -O - https://github.com/nikkinikki-org/OpenWrt-nikki/raw/refs/heads/main/feed.sh | ash
apk add nikki luci-app-nikki luci-i18n-nikki-zh-cn
```

## 验证

```bash
lsmod | grep dummy
apk info -a kmod-dummy
ponctl status
ifstatus wan
```

PON 应保持 `O5`，WAN 应保持 `up=true`。

## 注意

- 不要把 `mihomo`（43MB）编进 rootfs；当前 `fit` 卷约 89MB，容易超。
- Nikki 装到 `/overlay`，你还有约 136MB 可用。
- 升级上游新固件时，必须继续使用本构建配置（带 `kmod-dummy`），否则 Nikki 会因缺模块失效。
