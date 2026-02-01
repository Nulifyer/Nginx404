$envMap = Load-EnvFile -Path $EnvPath

$imageName = $envMap["IMAGE_NAME"]

podman build -t $imageName -f .\Dockerfile