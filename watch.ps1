$source = "src/main/webapp"
$destination = "target/cargo/configurations/tomcat9x/webapps/refresh-with-java"

Write-Host "Watching $source for changes..."

$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = $source
$watcher.IncludeSubdirectories = $true
$watcher.EnableRaisingEvents = $true

$action = {
    $path = $Event.SourceEventArgs.FullPath
    $name = $Event.SourceEventArgs.Name
    $changeType = $Event.SourceEventArgs.ChangeType
    
    Write-Host "File $name $changeType"
    
    # Simple copy
    Copy-Item -Path $path -Destination "$destination\$name" -Force
    Write-Host "Copied to $destination\$name"
}

Register-ObjectEvent $watcher "Changed" -Action $action
Register-ObjectEvent $watcher "Created" -Action $action
Register-ObjectEvent $watcher "Renamed" -Action $action

try {
    while ($true) {
        Start-Sleep -Seconds 1
    }
}
finally {
    Unregister-Event -SourceIdentifier "Changed"
    Unregister-Event -SourceIdentifier "Created"
    Unregister-Event -SourceIdentifier "Renamed"
}
