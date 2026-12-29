{ ext
, lib
, ...
}:

{ owner
, repo
, targetLatestCommit ? false # When false it targets the latest release
}:

{
  command = { packagePath, attrPath, ... }: [
    ./update.nu
    packagePath
    attrPath
    "${owner}/${repo}"
    "${lib.trivial.boolToString targetLatestCommit}"
  ];
  supportedFeatures = [];
}
