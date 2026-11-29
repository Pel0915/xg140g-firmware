#!/bin/bash
# diy-part2.sh — 在 feeds install、.config 载入之后执行
# 工作目录: openwrt/

# 关闭 sing-box naive 出站（避免 libcronet/gn 交叉编译失败）
if [ -f .config ]; then
    sed -i 's/^CONFIG_SING_BOX_BUILD_NAIVE_OUTBOUND=y/# CONFIG_SING_BOX_BUILD_NAIVE_OUTBOUND is not set/' .config
    sed -i 's/^CONFIG_SING_BOX_TINY_BUILD_NAIVE_OUTBOUND=y/# CONFIG_SING_BOX_TINY_BUILD_NAIVE_OUTBOUND is not set/' .config
fi

# ---------------------------------------------------------------------------
# 网络配置安全说明：
# 固件构建包不写入任何实际 LAN IP、root 密码、PPPoE、LOID 或运营商配置。
# 刷机时选择“保留配置”，现有网络配置会保留；如果需要全新配置，刷完后
# 通过串口/LuCI 设置。不要把真实网络配置提交到 GitHub。
# ---------------------------------------------------------------------------
