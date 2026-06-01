variable "REGISTRY" {
  default = "replace-with-your-cache-repo"
}

variable "TAG" {
  default = "bake-shared-stage-repro-v10"
}

group "default" {
  targets = ["alpha","beta"]
}

target alpha{
  inherits= ["common"]
  context = "alpha"
  dockerfile = "../Dockerfile"
  args = {
    SVC = "alpha"
  }
  cache-from =  [
    "type=registry,ref=${REGISTRY}/cache/buildkit-alpha:${TAG}",
  ]
  cache-to = [
    "type=registry,ref=${REGISTRY}/cache/buildkit-alpha:${TAG},mode=max"
  ]
}
target beta{
  inherits= ["common"]
  context= "beta"
  dockerfile = "../Dockerfile"
  args = {
    SVC = "beta"
  }
  cache-from =  [
    "type=registry,ref=${REGISTRY}/cache/buildkit-beta:${TAG}",
  ]
  cache-to = [
    "type=registry,ref=${REGISTRY}/cache/buildkit-beta:${TAG},mode=max"
  ]

}


target "common" {
  contexts = {
    api  = "./api"
  }
  pull = true
  target = "runtime"
  output = ["type=cacheonly"]


}

