# IncludeHelper

Module for testing and hosting shared functionality between modules

> Module generated with [TestingHelper Powershell Module](https://www.powershellgallery.com/packages/TestingHelper/)

## Tag separators

`Add-TagToString` and `Remove-TagFromString` accept `-Separator` for the literal
string between leading or trailing tag groups and the text. It defaults to a
single space; use `""` for no separator. Tags within the group remain adjacent,
and no separator is added when there is no text.

```powershell
"Your string" | Add-TagToString "tag1" -Separator " - "
# [tag1] - Your string

"Your string" | Add-TagToString "tag1" -End -Separator " - "
# Your string - [tag1]

"[tag1][tag2] - Your string" | Remove-TagFromString "tag1" -Separator " - "
# [tag2] - Your string

"Your string - [tag1]" | Remove-TagFromString "tag1" -Separator " - "
# Your string
```

Reuse the same separator when adding, repositioning, or removing tags in an
already separated string. Removing the last tag in a group removes its separator.
