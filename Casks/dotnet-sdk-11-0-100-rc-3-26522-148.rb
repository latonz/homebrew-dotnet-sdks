cask "dotnet-sdk-11-0-100-rc-3-26522-148" do
    version "11.0.100-rc.3.26522.148,11.0.0-rc.3"
    
    if Hardware::CPU.intel?
        url "https://builds.dotnet.microsoft.com/dotnet/Sdk/#{version.before_comma}/dotnet-sdk-#{version.before_comma}-osx-x64.pkg"
        sha256 "F16037A9CADDC2C1731B62B6648A4377DCD11487356680CCE4ED4B323A5B4708"
        pkg "dotnet-sdk-11.0.100-rc.3.26522.148-osx-x64.pkg"
    else
        url "https://builds.dotnet.microsoft.com/dotnet/Sdk/#{version.before_comma}/dotnet-sdk-#{version.before_comma}-osx-arm64.pkg"
        sha256 "87422304AA5911A703AE784746579DF74020C621665FC5C4EF937161D6C5147D"
        pkg "dotnet-sdk-11.0.100-rc.3.26522.148-osx-arm64.pkg"
    end

    name ".NET SDK 11.0.100-rc.3.26522.148,11.0.0-rc.3"
    desc "Developer platform"
    homepage "https://www.microsoft.com/net/core#macos"

    conflicts_with cask: [
        "dotnet-sdk",
        "homebrew/cask-versions/dotnet-preview",
        "homebrew/cask-versions/dotnet-sdk-preview",
    ]

    uninstall pkgutil: [
        "com.microsoft.dotnet.*.#{version.after_comma}.*",
        "com.microsoft.netstandard.pack.targeting.*.#{version.after_comma}.*",
        "com.microsoft.dotnet.*.#{version.before_comma}.*",
        "com.microsoft.netstandard.pack.targeting.*.#{version.before_comma}.*",
    ]

    zap trash: ["~/.dotnet", "~/.nuget", "/etc/paths.d/dotnet", "/etc/paths.d/dotnet-cli-tools"]
end