"On Pharo 14, `pharo metacello install` waits forever for an answer to this warning,
signaled when updating the Zinc packages included in the image"
[ Metacello new
    baseline: 'Superluminal';
    repository: 'gitlocal://.';
    load: 'Examples' ]
  on: MCMergeOrLoadWarning
  do: [ :warning | warning load ]
