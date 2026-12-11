{ ext
, ...
}:

{ owner
, repo
}:

{
  command = { packagePath, attrPath, ... }: [
    ./update.nu
    packagePath
    attrPath
    "${owner}/${repo}"
  ];
  supportedFeatures = [];
}
