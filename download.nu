const official_url: string = "https://ziglang.org/download/"

def main [
    --version: string = "0.17.1", 
    --base_url: string = $official_url
] {
    mut server_url = $base_url
    # ensure base_url does not end with '/'
    let ends_with_slash = $server_url | str ends-with "/"
    if $ends_with_slash {
        $server_url = $server_url | str trim -r -c "/"
    }
    $server_url = $"($server_url)/($version)"

    let file_names = [
        $"zig-x86_64-windows-($version).zip",
        $"zig-x86_64-linux-($version).tar.xz",
        $"zig-aarch64-macos-($version).tar.xz",
        $"zig-aarch64-linux-($version).tar.xz",
    ]

    for file_name in $file_names {
        let url = $"($server_url)/($file_name)"
        print $"Downloading ($file_name) from ($url)..."
        http get $url | save -p $file_name
    }
}
