cask "kathara" do
  version "3.9.0"
  name "Kathara"
  desc "Lightweight network emulation tool."
  homepage "https://github.com/KatharaFramework/Kathara"

  if Hardware::CPU.arm?
    url "https://github.com/KatharaFramework/Kathara/releases/download/#{version}/Kathara-macos-installer-arm64-#{version}-signed.pkg"
    sha256 "7d38641089ebad3b329e31b742e62b3585e488297b150e79fd91f0a16d0c36bd"

    pkg "Kathara-macos-installer-arm64-#{version}-signed.pkg"
  end

  if Hardware::CPU.intel?
    url "https://github.com/KatharaFramework/Kathara/releases/download/#{version}/Kathara-macos-installer-x86_64-#{version}-signed.pkg"
    sha256 "39f1a956c425f44175202d4c99164b4ed7744265891523a2f1803ffa8851c263"

    pkg "Kathara-macos-installer-x86_64-#{version}-signed.pkg"
  end

  livecheck do
    url :homepage
    regex(/^((\d+)\.(\d+)\.(\d+))$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]
  
        match = json[0]["tag_name"]&.match(regex)
        next if match.blank?
  
        match[1]
      end
    end
  end

  uninstall script:  {
    executable: "/Library/Kathara/uninstall.sh",
    sudo:       true,
  },
  pkgutil: "org.kathara.kathara"
end
