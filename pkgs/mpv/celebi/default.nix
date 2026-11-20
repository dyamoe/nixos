{
  buildLua,
  fetchFromGitHub,
}:
buildLua {
  pname = "celebi";
  version = "unstable-2023-10-28";

  scriptPath = "celebi.lua";
  src = fetchFromGitHub {
    owner = "po5";
    repo = "celebi";
    rev = "170156640fdf7fea3c78882db9832fee722dfa71";
    hash = "sha256-HnDTn9ylhzxPulTa+Qk9TELewZhiksm0btTqRXs7MNA=";
  };

  patches = [./state-path.patch];

  meta.homepage = "https://github.com/po5/celebi";
}
