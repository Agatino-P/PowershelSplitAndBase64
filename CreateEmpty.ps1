param(
    [Parameter(Position = 0)]
    [Int16]$HowMany,
    [Parameter(Position = 1)]
    [string]$FileName = "emptyfile"
 )

mkdir ./encoded
Set-Location ./encoded

1..$HowMany | ForEach-Object {
    New-Item "emptyfile_$_.base64" -ItemType File
}

code .