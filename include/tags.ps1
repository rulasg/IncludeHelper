<#
.SYNOPSIS
    Replaces the text between leading and trailing tags.
.DESCRIPTION
    Tags are nonempty values enclosed in square brackets. Leading and trailing
    tags and their surrounding whitespace are preserved; tags inside the text
    being replaced are removed with that text.
.EXAMPLE
    '[first] Old text [last]' | Edit-TagString -NewString 'New text'
#>
function Edit-TagString {
    [CmdletBinding()]
    [OutputType([string])]
    param (
        [Parameter(ValueFromPipeline, Position = 0)]
        [AllowEmptyString()]
        [string]$String,

        [Parameter(Mandatory, Position = 1)]
        [AllowEmptyString()]
        [string]$NewString
    )

    process {
        $leading = [regex]::Match($String, '^\s*\[[^\]]+\](?:\s*\[[^\]]+\])*\s*')
        $prefix = $leading.Value
        $remaining = $String.Substring($leading.Length)
        $trailing = [regex]::Match($remaining, '\s*\[[^\]]+\](?:\s*\[[^\]]+\])*\s*$')

        if ($prefix -and -not $remaining -and $NewString -and $prefix -notmatch '\s$') {
            $prefix += ' '
        }

        return $prefix + $NewString + $trailing.Value
    }
}
