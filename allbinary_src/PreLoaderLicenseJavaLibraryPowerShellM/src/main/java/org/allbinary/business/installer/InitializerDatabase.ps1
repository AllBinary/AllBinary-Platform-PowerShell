# Generated Code Do Not Modify
# package org.allbinary.business.installer

class InitializerDatabase : JObject {
    [object] $logUtil = $null
    [object] $adminDbUserName = $null
    [object] $adminDbPassword = $null
    [object] $adminJdbcDriver = $null
    [object] $adminSchema = $null
    [object] $adminServer = $null
    [object] $adminPort = $null
    [object] $initDb = $null
    static [object] $MAXDB = 30
    static [object] $MAX = 16
    static [object] $MIN = 4
    static [object] $MINPASSWORD = 0

    [void] initFields_InitializerDatabase() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InitializerDatabase_2([object]$abeClientInformation, [object]$map) {
        $this.jinit_JObject_0()
        $this.initFields_InitializerDatabase()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $keys = $map.keySet_0()
        $keyArray = $keys.toArray_0()
        $size = $keyArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $key = $keyArray[$index]
            $values = $map.get_1($key)
            $hashMap.put_2([JString]::newString_1($key), [JString]::newString_1($values[0]))
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1('key: ')
            $stringBuffer.append_1($key)
            $stringBuffer.append_1(' Value: ')
            $stringBuffer.append_1($values[0])
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'getFormData()')
        }
        $this.getFormData_2($abeClientInformation, $hashMap)
        return $this
    }
    [object] jinit_InitializerDatabase_2([object]$abeClientInformation, [object]$initHashMap) {
        $this.jinit_JObject_0()
        $this.initFields_InitializerDatabase()
        $this.getFormData_2($abeClientInformation, $initHashMap)
        return $this
    }
    [void] getFormData_2($abeClientInformation, $hashMap) {
        try {
            $initializerData = [InitializerData]::getInstance_0()
            $this.setAdminDbUserName_1($hashMap.get_1($initializerData.DBUSER))
            $this.setAdminDbPassword_1($hashMap.get_1($initializerData.DBPASSWORD))
            $this.setAdminJdbcDriver_1($hashMap.get_1($initializerData.ADMINJDBCDRIVER))
            $this.setAdminSchema_1($hashMap.get_1($initializerData.ADMINSCHEMA))
            $this.setAdminServer_1($hashMap.get_1($initializerData.ADMINSERVER))
            $this.setAdminPort_1($hashMap.get_1($initializerData.ADMINPORT))
            $dbConnectionInfo = [DbConnectionInfo]::new().jinit_DbConnectionInfo_0()
            $adminDbName = [StringUtil]::getInstance_0().EMPTY_STRING
            $dbConnectionInfo.setJdbcDriver_1($this.getAdminJdbcDriver_0())
            $dbConnectionInfo.setName_1($adminDbName)
            $dbConnectionInfo.setUserName_1($this.getAdminDbUserName_0())
            $dbConnectionInfo.setPassword_1($this.getAdminDbPassword_0())
            $dbConnectionInfo.setSchema_1($this.getAdminSchema_0())
            $dbConnectionInfo.setServer_1($this.getAdminServer_0())
            $dbConnectionInfo.setPort_1($this.getAdminPort_0())
            $this.initDb = [DynamicInitDb]::new().jinit_DynamicInitDb_2($abeClientInformation, $dbConnectionInfo)
        } catch {
            $jcaughtN72627 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72627, [Exception])) {
                $e = $jcaughtN72627
            $this.logUtil.put_4('Unable to get form data', $this, 'getFormData()', $e)
            } else {
                throw $jcaughtN72627
            }
        }
    }
    [object] isJdbcDriverValid_1($jdbcDriverClassPathString) {
        try {
            [JClass]::forName_1($jdbcDriverClassPathString).newInstance_0()
            return $true
        } catch {
            $jcaughtN73593 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73593, [Exception])) {
                $e = $jcaughtN73593
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN73593
            }
        }
        return $null
    }
    [object] isValid_0() {
        $isValid = $true
        if ((-not $this.isJdbcDriverValid_1($this.adminJdbcDriver))) {
            $isValid = $false
        }
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ((-not $stringValidationUtil.isValidRequired_3($this.adminDbUserName, [InitializerDatabase]::MIN, [InitializerDatabase]::MAX))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.adminDbPassword, [InitializerDatabase]::MINPASSWORD, [InitializerDatabase]::MAX))) {
            $isValid = $false
        }
        return $isValid
        return $null
    }
    [object] getJdbcDriverValidationInfo_1($jdbcDriver) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('The JDBC driver (')
        $stringBuffer.append_1($jdbcDriver)
        $stringBuffer.append_1(') you have provided is not valid.<br/>')
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getInvalidInfo_0() {
        $isValid = $true
        $isJdbcDriversValid = $true
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        if ((-not $this.isJdbcDriverValid_1($this.adminJdbcDriver))) {
            $isJdbcDriversValid = $false
            $stringBuffer.append_1($this.getJdbcDriverValidationInfo_1($this.getAdminJdbcDriver_0()))
        }
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ((-not $stringValidationUtil.isValidRequired_3($this.adminDbUserName, [InitializerDatabase]::MIN, [InitializerDatabase]::MAX))) {
            $stringBuffer.append_1((((('Admin username should be < ' + [JR]::str([InitializerDatabase]::MAX)) + ' and > ') + [JR]::str([InitializerDatabase]::MIN)) + ' characters in length.<br />'))
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.adminDbPassword, [InitializerDatabase]::MINPASSWORD, [InitializerDatabase]::MAX))) {
            $stringBuffer.append_1((((('Admin password should be < ' + [JR]::str([InitializerDatabase]::MAX)) + ' and > ') + [JR]::str([InitializerDatabase]::MINPASSWORD)) + ' characters in length.<br />'))
        }
        if ((-not $isJdbcDriversValid)) {
            $stringBuffer.append_1([InitializerData]::getInstance_0().getJdbcDriverSolutionInfo_0())
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createUsers_0() {
        try {
            $this.initDb.addUsers_0()
            return $true
        } catch {
            $jcaughtN75176 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75176, [Exception])) {
                $e = $jcaughtN75176
            $this.logUtil.put_4('Unable to Create Users', $this, 'createUsers()', $e)
            return $false
            } else {
                throw $jcaughtN75176
            }
        }
        return $null
    }
    [object] createDatabases_0() {
        try {
            $this.initDb.addDatabases_0()
            return $true
        } catch {
            $jcaughtN75332 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75332, [Exception])) {
                $e = $jcaughtN75332
            $this.logUtil.put_4('Unable to Create Databases', $this, 'createDatabases()', $e)
            return $false
            } else {
                throw $jcaughtN75332
            }
        }
        return $null
    }
    [object] createTables_0() {
        try {
            $this.initDb.addTables_0()
            return $true
        } catch {
            $jcaughtN75484 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75484, [Exception])) {
                $e = $jcaughtN75484
            $this.logUtil.put_4('Unable to Create Tables', $this, 'createTables()', $e)
            return $false
            } else {
                throw $jcaughtN75484
            }
        }
        return $null
    }
    [object] getAdminDbUserName_0() {
        return $this.adminDbUserName
        return $null
    }
    [void] setAdminDbUserName_1($adminDbUserName_l) {
        $this.adminDbUserName = $adminDbUserName_l
    }
    [object] getAdminDbPassword_0() {
        return $this.adminDbPassword
        return $null
    }
    [void] setAdminDbPassword_1($adminDbPassword_l) {
        $this.adminDbPassword = $adminDbPassword_l
    }
    [object] getAdminJdbcDriver_0() {
        return $this.adminJdbcDriver
        return $null
    }
    [void] setAdminJdbcDriver_1($adminJdbcDriver_l) {
        $this.adminJdbcDriver = $adminJdbcDriver_l
    }
    [object] getAdminSchema_0() {
        return $this.adminSchema
        return $null
    }
    [void] setAdminSchema_1($adminSchema_l) {
        $this.adminSchema = $adminSchema_l
    }
    [object] getAdminServer_0() {
        return $this.adminServer
        return $null
    }
    [void] setAdminServer_1($adminServer_l) {
        $this.adminServer = $adminServer_l
    }
    [object] getAdminPort_0() {
        return $this.adminPort
        return $null
    }
    [void] setAdminPort_1($adminPort_l) {
        $this.adminPort = $adminPort_l
    }
}


