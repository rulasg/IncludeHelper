function Test_EditTagString_SurroundingTags {
    Invoke-PrivateContext {
        Assert-AreEqual -Expected '[one][two] New text [three][four]' -Presented (
            '[one][two] Old text [three][four]' | Edit-TagString -NewString 'New text'
        )
        Assert-AreEqual -Expected ' [one]  [two]  New text  [three] [four] ' -Presented (
            Edit-TagString -String ' [one]  [two]  Old text  [three] [four] ' -NewString 'New text'
        )
    }
}

function Test_EditTagString_TagPlacement {
    Invoke-PrivateContext {
        Assert-AreEqual -Expected '[one] New' -Presented (Edit-TagString '[one] Old' 'New')
        Assert-AreEqual -Expected 'New [one]' -Presented (Edit-TagString 'Old [one]' 'New')
        Assert-AreEqual -Expected 'New' -Presented (Edit-TagString 'Old' 'New')
        Assert-AreEqual -Expected 'New' -Presented (Edit-TagString '' 'New')
        Assert-AreEqual -Expected '[one][two] New' -Presented (Edit-TagString '[one][two]' 'New')
        Assert-AreEqual -Expected '[one]New[old]' -Presented (Edit-TagString '[one]Old[old]' 'New')
    }
}

function Test_EditTagString_ReplacementAndPipeline {
    Invoke-PrivateContext {
        Assert-AreEqual -Expected '[one] $1 [new] [two]' -Presented (
            Edit-TagString '[one] Old [middle] text [two]' '$1 [new]'
        )
        Assert-AreEqual -Expected '[one]  [two]' -Presented (Edit-TagString '[one] Old [two]' '')
        $results = @('[one] A', 'B [two]' | Edit-TagString -NewString 'New')
        Assert-AreEqual -Expected 2 -Presented $results.Count
        Assert-AreEqual -Expected '[one] New' -Presented $results[0]
        Assert-AreEqual -Expected 'New [two]' -Presented $results[1]
    }
}
