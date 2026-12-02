# frozen_string_literal: true

class Ctxone < Formula
  desc "Persistent, searchable, accountable memory for AI agents"
  homepage "https://github.com/agentstatelabs/ctxone"
  version "1.4.4"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.4/ctxone-v1.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "c9dcd03d42a01e1b2ef39ebc5de2c889880e532ff8fcee1c73566aee9a0094d4"
    end
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.4/ctxone-v1.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "9361f1d629837f55c25760470ca6e3fac2ffb3bd76ed6162da0612c69ee7cb0a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.4/ctxone-v1.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd95492eba43082a8734497ed2f6e44a65d4a4b009ce795b5383dd6ba5dd2879"
    end
    on_arm do
      url "https://github.com/agentstatelabs/ctxone-releases/releases/download/v1.4.4/ctxone-v1.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13d3036e1e66fc17ff0df91e9b55851db22c94ea3c0af9d6b36f8fde4454aaaa"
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
