function PLUGIN:PreInstall(ctx)
    local version = ctx.version
    local url="https://github.com/bats-core/bats-assert/archive/refs/tags/v" .. version .. ".tar.gz"

    return {
        version = version,
        url = url,
        note = "Installing bats-assert " .. version,
    }
end
