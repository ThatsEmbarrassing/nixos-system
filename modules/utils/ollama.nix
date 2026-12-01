{ pkgs, ... }: {
  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;

    loadModels = [
      "qwen3.5:4b"
      "qwen3:8b"
      "qwen2.5-coder:7b"
      "deepseek-r1:8b"
      "gemma3:4b"
    ];
  };
}
