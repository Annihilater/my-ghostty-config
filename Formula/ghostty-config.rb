class GhosttyConfig < Formula
  desc "Annihilater's Ghostty terminal configuration with shaders and themes"
  homepage "https://github.com/Annihilater/my-ghostty-config"
  url "https://github.com/Annihilater/my-ghostty-config/archive/refs/heads/master.tar.gz"
  version "1.0.0"
  license "MIT"

  def install
    # 将所有配置文件安装到 share 目录
    (share/"ghostty-config").install "config"
    (share/"ghostty-config").install "shaders"
    (share/"ghostty-config").install "themes"
    (share/"ghostty-config").install "install.sh"
  end

  def post_install
    system "bash", "#{share}/ghostty-config/install.sh"
  end

  def caveats
    <<~EOS
      配置已安装到 ~/.config/ghostty/
      如果之前有配置，已备份为 ~/.config/ghostty.bak.<timestamp>

      重启 Ghostty 或按 Cmd+Shift+R 重载配置。
    EOS
  end

  test do
    assert_predicate share/"ghostty-config/config", :exist?
  end
end
