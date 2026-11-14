# OBS Studio 录屏/直播
# 注意：这是 home-manager 模块，由 users/ 下的用户配置 import，
# 不能加入 flake.nix 的 NixOS modules 列表
{ pkgs, ... }:

{
  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      obs-vkcapture # 游戏捕获（OpenGL/Vulkan），Steam 启动选项填 obs-vkcapture %command%
      obs-pipewire-audio-capture # PipeWire 音频捕获
    ];
  };
}
