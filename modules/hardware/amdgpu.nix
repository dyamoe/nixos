{pkgs, ...}: {
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [libva];
  };
  hardware.amdgpu.overdrive.enable = true;

  programs.coolercontrol = {
    enable = true;
    plugins.coolerdash.enable = true;
  };

  environment.systemPackages = [pkgs.nvtop];
}
