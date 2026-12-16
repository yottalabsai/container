variable "PUBLISHER"  { default = "yottalabsai" }
variable "TAG_SUFFIX" { default = "20260429" }

group "default" {
  targets = ["pytorch290"]
}

group "cuda" {
  targets   = ["pytorch290"]
  platforms = ["linux/amd64"]
}

target "pytorch290" {
  platforms  = ["linux/amd64"]
  dockerfile = "Dockerfile"

  tags = [
    "${PUBLISHER}/pytorch:2.9.0",
    "${PUBLISHER}/pytorch:2.9.0-py3.11-cuda12.8.1-cudnn-devel-ubuntu22.04",
    "${PUBLISHER}/pytorch:${TAG_SUFFIX}",
  ]

  contexts = {
    scripts = "../../container-template"
    proxy   = "../../container-template/proxy"
    logo    = "../../container-template"
  }

  args = {
    BASE_IMAGE     = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"        
    PYTHON_VERSION = "3.11.14"
    TORCH          = "torch==2.9.0+cu128 torchvision==0.24.0+cu128 torchaudio==2.9.0+cu128 --index-url https://download.pytorch.org/whl/cu128"
  }
}
