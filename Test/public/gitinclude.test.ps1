function Test_GetNoteLink_ReturnsGitHubUrl{

    Invoke-PrivateContext {
        
        # Arrange

        $repoRoot = $MODULE_ROOT_PATH
        $notePath = $repoRoot | Join-Path -childPath "include/gitinclude.ps1"
        Assert-ItemExist -Path $notePath -Comment "Note path should exist"
        
        # Act
        $result = Get-GitRemoteLink -NotePath $notePath
        
        # Assert
        Assert-IsTrue -Condition ([bool]($result -match "^https://github\.com/.+/blob/.+/include/gitinclude\.ps1$")) -Comment "Should return a valid GitHub URL"
    }
}

function Test_GetNoteLink_InvalidPath {

    Invoke-PrivateContext {

        # Arrange
        $notePath = "/nonexistent/path/file.ps1"

        # Act
        $result = Get-GitRemoteLink -NotePath $notePath -ErrorAction SilentlyContinue

        # Assert
        Assert-IsNull -Object $result -Comment "Should return null for invalid path"
    }
}

function Test_GetNoteLink_NotInGitRepo{

    Invoke-PrivateContext {

        # Arrange
        $notePath = "/tmp"

        # Act
        $result = Get-GitRemoteLink -NotePath $notePath -ErrorAction SilentlyContinue

        # Assert
        Assert-IsNull -Object $result -Comment "Should return null when path is not in a Git repository"
    }
}

function Test_GetNoteLink_UsesHostnameFromRemote{
    
    Invoke-PrivateContext {

        # Arrange
        $repoRoot = $PSScriptRoot | Split-Path -Parent | Split-Path -Parent
        $notePath = Join-Path $repoRoot "README.md"
        
        # Get the expected hostname from the actual remote (HTTPS format only)
        $remoteUrl = git -C $repoRoot remote get-url origin 2>$null
        if ($remoteUrl -match '^https://([^/]+)/') {
            $expectedHost = $matches[1]
        }

        # Act
        $result = Get-GitRemoteLink -NotePath $notePath

        # Assert
        Assert-IsTrue -Condition ([bool]($result -match "^https://$expectedHost/")) -Comment "Should use hostname from remote URL"
    }
}
