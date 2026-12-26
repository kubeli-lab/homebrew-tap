# kubeli-lab Homebrew tap

Casks for the macOS apps of [kubeli-lab](https://github.com/kubeli-lab).

```sh
brew tap kubeli-lab/tap
brew trust kubeli-lab/tap   # Homebrew 7+: third-party taps must be trusted
brew install --cask kubeli-lab/tap/<cask>
```

| Cask | App |
|---|---|
| `tunnelbar` | [TunnelBar](https://github.com/kubeli-lab/tunnelbar): Cloudflare Tunnels and Kubernetes port-forwards from the macOS menu bar |
| `kubeport` | [Kubeport](https://github.com/kubeli-lab/Kubeport): Kubernetes port-forwards from the macOS menu bar |

Each cask in `Casks/` is updated by its app's release workflow.
