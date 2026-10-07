function Test_ConfigInclude{

    # Mock_Config already called from Run_BeforeEach
    # Mock_Config

    Set-IncludeHelperConfigValue -Name "config_name" -Value "test_config_value"

    # Add Value String
    $value = "Some value"
    Set-IncludeHelperConfigValue -Name "TestKey" -Value $value
    $result = Get-IncludeHelperConfig
    Assert-AreEqual -Expected $value -Presented $result.TestKey

    # Add Value Hashtable
    $htable = @{ Key1 = "Value1"; Key2 = "Value2" }
    Set-IncludeHelperConfigValue -Name "TestHashtable" -Value $htable
    $result = Get-IncludeHelperConfig
    Assert-AreEqual -Expected $htable.Key1 -Presented $result.TestHashtable.Key1
    Assert-AreEqual -Expected $htable.Key2 -Presented $result.TestHashtable.Key2

    # Previuse value still there
    Assert-AreEqual -Expected $value -Presented $result.TestKey

}

function Test_ConfigInclude_BackupFile{

    #First save
    Set-IncludeHelperConfigValue -Name "config_name" -Value "test_config_value"

    # Act - SAve config with no previouse so no backup to be created
    $mockPath = $MOCK_CONFIG_PATH
    $childs = (Get-ChildItem -Path $mockPath).Name
    Assert-Count -Expected 1 -Presented $childs
    Assert-Contains -Expected "config.json" -Presented $childs
    
    $actualContent = Get-Content -Path (Join-Path -Path $mockPath -ChildPath "config.json") -Raw
    
    # Act
    Set-IncludeHelperConfigValue -Name "config_name2" -Value "test_config_value2"
    $childs = (Get-ChildItem -Path $mockPath).Name
    Assert-Count -Expected 2 -Presented $childs
    Assert-Contains -Expected "config.json" -Presented $childs
    
    # check backup content is equal
    $dateString = (Get-Date -Format "yyMMdd")
    $backup  = Get-ChildItem -Path $mockPath -Filter "config-$dateString*.json"
    Assert-Count -Expected 1 -Presented $backup
    $backupContent = Get-Content -Path $backup.FullName -Raw
    Assert-AreEqual -Expected $actualContent -Presented $backupContent

}
