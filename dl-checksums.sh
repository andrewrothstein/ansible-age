#!/usr/bin/env sh
set -e
DIR=$(mktemp -d)
trap 'rm -rf "$DIR"' EXIT
MIRROR=https://github.com/FiloSottile/age/releases/download

# https://github.com/FiloSottile/age/releases/download/v1.3.1/age-v1.3.1-linux-amd64.tar.gz

dl() {
    local ver=$1
    local os=$2
    local arch=$3
    local archive_type=${4:-tar.gz}
    local platform="${os}-${arch}"
    local file="age-v${ver}-${platform}.${archive_type}"
    local lfile="$DIR/$file"
    local url="$MIRROR/v$ver/$file"
    local sum
    if ! curl -fsSL --proto '=https' --tlsv1.2 -o "$lfile" "$url"
    then
        echo "failed to download $url" >&2
        exit 1
    fi
    sum=$(sha256sum "$lfile" | awk '{print $1}')
    if ! printf '%s' "$sum" | grep -Eq '^[0-9a-f]{64}$'
    then
        echo "bad sha256 for $url: '$sum'" >&2
        exit 1
    fi
    printf "    # %s\n" "$url"
    printf "    %s: sha256:%s\n" "$platform" "$sum"
}

dl_ver() {
    local ver=$1
    printf "  '%s':\n" "$ver"

    dl "$ver" darwin amd64
    dl "$ver" darwin arm64
    dl "$ver" freebsd amd64
    dl "$ver" linux amd64
    dl "$ver" linux arm
    dl "$ver" linux arm64
}

for v in "${@:-1.4.0}"
do
    dl_ver "$v"
done
