cask "kubeport" do
  version "0.4.1"
  sha256 "4193686c98380e3a974062513a716fd99b1a0a1cd43cc8160ea2f91e63e91ef9"

  url "https://github.com/kubeli-lab/Kubeport/releases/download/v#{version}/Kubeport-#{version}.dmg"
  name "Kubeport"
  desc "Kubernetes port-forwards from the menu bar"
  homepage "https://github.com/kubeli-lab/Kubeport"

  depends_on macos: :sonoma

  app "Kubeport.app"

  uninstall quit: "fr.kubeli-lab.kubeport"

  zap trash: [
    "~/Library/Application Support/Kubeport",
    "~/Library/Application Support/k8s_forwarder",
    "~/Library/Preferences/fr.deki-lab.kubeport.plist",
    "~/Library/Preferences/fr.kubeli-lab.kubeport.plist",
  ]
end
