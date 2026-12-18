all:;cat -n Makefile
nix-installer.sh:;curl -sOL https://github.com/DeterminateSystems/nix-installer/releases/download/v3.25.0/nix-installer.sh
l-cli:;nix run . -- cli -hf ggml-org/gemma-4-12B-it-GGUF:Q8_0 --spec-type draft-mtp --flash-attn on --reasoning on --reasoning-effort max 
l-serve:;nix run . -- serve -hf ggml-org/gemma-4-12B-it-GGUF:Q8_0 --spec-type draft-mtp --flash-attn on --reasoning on --reasoning-effort max 
g-cli:;nix run github:ontouchstart/2026-12-18-aarch64-darwin-llama-cpp -- cli -hf ggml-org/gemma-4-12B-it-GGUF:Q8_0 --spec-type draft-mtp --flash-attn on --reasoning on --reasoning-effort max 
g-serve:;nix run github:ontouchstart/2026-12-18-aarch64-darwin-llama-cpp -- serve -hf ggml-org/gemma-4-12B-it-GGUF:Q8_0 --spec-type draft-mtp --flash-attn on --reasoning on --reasoning-effort max 
