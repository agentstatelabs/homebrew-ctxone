# frozen_string_literal: true

class Ctxone < Formula
  desc "Persistent, searchable, accountable memory for AI agents"
  homepage "https://github.com/agentstatelabs/ctxone"
  version "1.4.2"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.2/ctxone-v1.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "84ed2267e5da9a8105057943bf1987e2d01cfb2df735a3fc022a23b74193b612"
    end
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.2/ctxone-v1.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "865798095f04a4b7724ba7bde32dd1d70c7b58632204d18c1daed1628dc25ff2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.2/ctxone-v1.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65468454abf91a4312dee8d8433db3574632cbe9b48f9bd5ea11855f05031d28"
    end
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.2/ctxone-v1.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6f7d9c2fa41a127339cc02a8ad858752e61c08ae26ceb4124d1d9d58d87e117"
    end
  end

  def install
    bin.install "ctx"
    bin.install "ctxone-hub"
  end

  def caveats
    <<~EOS
      CtxOne is installed. Next steps:

        ctx init          # Auto-configure your AI tools (Claude Code, Cursor, etc.)
        ctx serve --http  # Start the Hub (port 3001)
        ctx serve --http --lens  # Hub + Lens web UI at http://localhost:3001
        ctx demo          # Seed demo data and see live token savings

      Docs: https://ctxone.com
    EOS
  end

  test do
    assert_match "ctx", shell_output("#{bin}/ctx --version")
  end
end
