# Offline checks for the versioned NSIS installer and its nested x64 payload.
# Do not execute candidate manifest code or launch the installer during tests.
Describe 'DotaSense package' {
    It 'pins the versioned Windows installer and its checksum' {
        $manifest = Get-Content -LiteralPath "$PSScriptRoot/bucket/dotasense.json" -Raw | ConvertFrom-Json
        $version = $manifest.version
        if ($version -notmatch '^\d+\.\d+\.\d+$' -or [version]$version -lt [version]'1.4.78') {
            throw 'Check the package version against the approved Windows release.'
        }
        $asset = $manifest.architecture.'64bit'
        $expected = "https://github.com/Shjabbour/dota-releases/releases/download/v$version/DotaSense.Setup.$version.exe#/dl.7z"
        if ($asset.url -cne $expected -or $asset.hash -cnotmatch '^[a-f0-9]{64}$') {
            throw 'The versioned download and SHA-256 are required.'
        }
        if ($version -eq '1.4.78' -and $asset.hash -cne 'dcefc0518edfc9bc49b9f9bce38af4bf7213f760bba26e86dfd75d33b78431f7') {
            throw 'The installer must match the signed 1.4.78 release.'
        }
        $template = $manifest.autoupdate.architecture.'64bit'.url
        if ($template.Replace('$version', $version) -cne $expected) {
            throw 'Updates must use the same installer naming and archive format.'
        }
    }

    It 'reads the stable version from the release endpoint' {
        $manifest = Get-Content -LiteralPath "$PSScriptRoot/bucket/dotasense.json" -Raw | ConvertFrom-Json
        $check = $manifest.checkver
        if ($check.url -cne 'https://api.github.com/repos/Shjabbour/dota-releases/releases/latest' -or $check.jsonpath -cne '$.tag_name') {
            throw 'Use the latest published release endpoint directly.'
        }
        $tag = "v$($manifest.version)"
        if ($tag -cnotmatch $check.regex -or $Matches[1] -cne $manifest.version -or "$tag-beta" -cmatch $check.regex) {
            throw 'Only a complete stable release tag should produce a package version.'
        }
    }

    It 'unpacks the nested app archive before creating the shortcut' {
        $manifest = Get-Content -LiteralPath "$PSScriptRoot/bucket/dotasense.json" -Raw | ConvertFrom-Json
        $expected = 'Expand-7zipArchive -Path (Join-Path $dir ''setup\$PLUGINSDIR\app-64.7z'') -DestinationPath $dir -Removal'
        if ($manifest.extract_to -cne 'setup' -or ($manifest.pre_install -join ' ') -cne $expected) {
            throw 'One extraction leaves the app in the nested archive.'
        }
        if ($manifest.shortcuts.Count -ne 1 -or $manifest.shortcuts[0][0] -cne 'DotaSense.exe') {
            throw 'The Start menu shortcut must point to the extracted executable.'
        }
    }

    It 'directs players to the current file check without linking a historical tag' {
        $guide = Get-Content -LiteralPath "$PSScriptRoot/README.md" -Raw
        if (!$guide.Contains('https://dotasense.com/download/verify') -or $guide -match 'releases/tag/v\d|download#windows-release-evidence') {
            throw 'Use the Windows file checker and the current release.'
        }
    }
}
