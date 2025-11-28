param(
    [Parameter(Position = 0)]
    [string]$FileName
)

$archivePath = "./zips/$FileName.zip"

md zips
7zz a -v5m $archivePath $FileName 

cd zips

Get-ChildItem "$FileName.zip.???" | ForEach-Object {
    base64Encode-file $_.Name
}

md encoded
mv *.base64 encoded 
cd encoded

Get-ChildItem "$FileName.zip.???.base64" |
    ForEach-Object {
        openssl sha256 $_.FullName
    } | Set-Content 'sha256.txt'

code .
