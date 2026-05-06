
IMG=$(podman build -f Bitwuzla.dockerfile)

podman run --rm $IMG > bitwuzla
