Get-ChildItem "0.base64" |
    ForEach-Object {
        openssl sha256 $_.FullName
    } | Set-Content 'sha256.txt'