add-content -path "C:/Users/Administrator/.ssh/config" -value @'
Host ${hostname}
  Hostname ${hostname}
  User ${user}
  IdentityFile ${IdentityFile}
'@
