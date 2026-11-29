# Generated Code Do Not Modify
# package org.allbinary.business.installer

class Initializer : JObject {
    [object] $logUtil = $null
    [object] $userJdbcDriver = $null
    [object] $userName = $null
    [object] $userUserName = $null
    [object] $userPassword = $null
    [object] $userSchema = $null
    [object] $userServer = $null
    [object] $userPort = $null
    [object] $historyJdbcDriver = $null
    [object] $historyName = $null
    [object] $historyUserName = $null
    [object] $historyPassword = $null
    [object] $historySchema = $null
    [object] $historyServer = $null
    [object] $historyPort = $null
    [object] $logJdbcDriver = $null
    [object] $logName = $null
    [object] $logUserName = $null
    [object] $logPassword = $null
    [object] $logSchema = $null
    [object] $logServer = $null
    [object] $logPort = $null
    [object] $inventoryJdbcDriver = $null
    [object] $inventoryName = $null
    [object] $inventoryUserName = $null
    [object] $inventoryPassword = $null
    [object] $inventorySchema = $null
    [object] $inventoryServer = $null
    [object] $inventoryPort = $null
    [object] $staticPagesJdbcDriver = $null
    [object] $staticPagesName = $null
    [object] $staticPagesUserName = $null
    [object] $staticPagesPassword = $null
    [object] $staticPagesSchema = $null
    [object] $staticPagesServer = $null
    [object] $staticPagesPort = $null
    static [object] $MAXDB = 30
    static [object] $MAX = 16
    static [object] $MIN = 4
    static [object] $MINPASSWORD = 0

    [void] initFields_Initializer() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_Initializer_1([object]$map) {
        $this.jinit_JObject_0()
        $this.initFields_Initializer()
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
        $this.getFormData_1($hashMap)
        return $this
    }
    [object] jinit_Initializer_1([object]$initHashMap) {
        $this.jinit_JObject_0()
        $this.initFields_Initializer()
        $this.getFormData_1($initHashMap)
        return $this
    }
    [void] getFormData_1($hashMap) {
        try {
            $initializerData = [InitializerData]::getInstance_0()
            $this.userJdbcDriver = $hashMap.get_1($initializerData.CUSTOMERJDBCDRIVER)
            $this.userName = $hashMap.get_1($initializerData.CUSTOMERNAME)
            $this.userUserName = $hashMap.get_1($initializerData.CUSTOMERUSERNAME)
            $this.userPassword = $hashMap.get_1($initializerData.CUSTOMERPASSWORD)
            $this.userSchema = $hashMap.get_1($initializerData.CUSTOMERSCHEMA)
            $this.userServer = $hashMap.get_1($initializerData.CUSTOMERSERVER)
            $this.userPort = $hashMap.get_1($initializerData.CUSTOMERPORT)
            $this.historyJdbcDriver = $hashMap.get_1($initializerData.HISTORYJDBCDRIVER)
            $this.historyName = $hashMap.get_1($initializerData.HISTORYNAME)
            $this.historyUserName = $hashMap.get_1($initializerData.HISTORYUSERNAME)
            $this.historyPassword = $hashMap.get_1($initializerData.HISTORYPASSWORD)
            $this.historySchema = $hashMap.get_1($initializerData.HISTORYSCHEMA)
            $this.historyServer = $hashMap.get_1($initializerData.HISTORYSERVER)
            $this.historyPort = $hashMap.get_1($initializerData.HISTORYPORT)
            $this.logJdbcDriver = $hashMap.get_1($initializerData.LOGJDBCDRIVER)
            $this.logName = $hashMap.get_1($initializerData.LOGNAME)
            $this.logUserName = $hashMap.get_1($initializerData.LOGUSERNAME)
            $this.logPassword = $hashMap.get_1($initializerData.LOGPASSWORD)
            $this.logSchema = $hashMap.get_1($initializerData.LOGSCHEMA)
            $this.logServer = $hashMap.get_1($initializerData.LOGSERVER)
            $this.logPort = $hashMap.get_1($initializerData.LOGPORT)
            $this.inventoryJdbcDriver = $hashMap.get_1($initializerData.INVENTORYJDBCDRIVER)
            $this.inventoryName = $hashMap.get_1($initializerData.INVENTORYNAME)
            $this.inventoryUserName = $hashMap.get_1($initializerData.INVENTORYUSERNAME)
            $this.inventoryPassword = $hashMap.get_1($initializerData.INVENTORYPASSWORD)
            $this.inventorySchema = $hashMap.get_1($initializerData.INVENTORYSCHEMA)
            $this.inventoryServer = $hashMap.get_1($initializerData.INVENTORYSERVER)
            $this.inventoryPort = $hashMap.get_1($initializerData.INVENTORYPORT)
            $this.staticPagesJdbcDriver = $hashMap.get_1($initializerData.STATICPAGESJDBCDRIVER)
            $this.staticPagesName = $hashMap.get_1($initializerData.STATICPAGESNAME)
            $this.staticPagesUserName = $hashMap.get_1($initializerData.STATICPAGESUSERNAME)
            $this.staticPagesPassword = $hashMap.get_1($initializerData.STATICPAGESPASSWORD)
            $this.staticPagesSchema = $hashMap.get_1($initializerData.STATICPAGESSCHEMA)
            $this.staticPagesServer = $hashMap.get_1($initializerData.STATICPAGESSERVER)
            $this.staticPagesPort = $hashMap.get_1($initializerData.STATICPAGESPORT)
        } catch {
            $jcaughtN73526 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73526, [Exception])) {
                $e = $jcaughtN73526
            $this.logUtil.put_4('Unable to get form data', $this, 'getFormData()', $e)
            } else {
                throw $jcaughtN73526
            }
        }
    }
    [object] isJdbcDriverValid_1($jdbcDriverClassPathString) {
        try {
            [JClass]::forName_1($jdbcDriverClassPathString).newInstance_0()
            return $true
        } catch {
            $jcaughtN76046 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76046, [Exception])) {
                $e = $jcaughtN76046
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PRELOADERERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN76046
            }
        }
        return $null
    }
    [object] isValid_0() {
        $isValid = $true
        if ((-not $this.isJdbcDriverValid_1($this.userJdbcDriver))) {
            $isValid = $false
        }
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ((-not $stringValidationUtil.isValidRequired_3($this.userName, [Initializer]::MIN, [Initializer]::MAXDB))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.userUserName, [Initializer]::MIN, [Initializer]::MAX))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.userPassword, [Initializer]::MINPASSWORD, [Initializer]::MAX))) {
            $isValid = $false
        }
        if ((-not $this.isJdbcDriverValid_1($this.historyJdbcDriver))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.historyName, [Initializer]::MIN, [Initializer]::MAXDB))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.historyUserName, [Initializer]::MIN, [Initializer]::MAX))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.historyPassword, [Initializer]::MINPASSWORD, [Initializer]::MAX))) {
            $isValid = $false
        }
        if ((-not $this.isJdbcDriverValid_1($this.logJdbcDriver))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.logName, [Initializer]::MIN, [Initializer]::MAXDB))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.logUserName, [Initializer]::MIN, [Initializer]::MAX))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.logPassword, [Initializer]::MINPASSWORD, [Initializer]::MAX))) {
            $isValid = $false
        }
        if ((-not $this.isJdbcDriverValid_1($this.inventoryJdbcDriver))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.inventoryName, [Initializer]::MIN, [Initializer]::MAXDB))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.inventoryUserName, [Initializer]::MIN, [Initializer]::MAX))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.inventoryPassword, [Initializer]::MINPASSWORD, [Initializer]::MAX))) {
            $isValid = $false
        }
        if ((-not $this.isJdbcDriverValid_1($this.staticPagesJdbcDriver))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.staticPagesName, [Initializer]::MIN, [Initializer]::MAXDB))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.staticPagesUserName, [Initializer]::MIN, [Initializer]::MAX))) {
            $isValid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.staticPagesPassword, [Initializer]::MINPASSWORD, [Initializer]::MAX))) {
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
    [object] getJdbcDriverSolutionInfo_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>')
        $stringBuffer.append_1('1. A JDBC driver you specified is not in your classpath.<br/>')
        $stringBuffer.append_1('Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>')
        $stringBuffer.append_1('Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>')
        $stringBuffer.append_1('Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>')
        $stringBuffer.append_1('2. The JDBC driver you specified does not exit.<br/>')
        $stringBuffer.append_1('Solution: Get a JDBC driver. <br/>')
        $stringBuffer.append_1('3. The JDBC driver you specified is not valid.<br/>')
        $stringBuffer.append_1('Solution: Use a valid JDBC driver.<p/>')
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getInvalidInfo_0() {
        $isJdbcDriversValid = $true
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        if ((-not $this.isJdbcDriverValid_1($this.userJdbcDriver))) {
            $isJdbcDriversValid = $false
            $stringBuffer.append_1($this.getJdbcDriverValidationInfo_1($this.userJdbcDriver))
        }
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ((-not $stringValidationUtil.isValidRequired_3($this.userName, [Initializer]::MIN, [Initializer]::MAXDB))) {
            $stringBuffer.append_1((((('User db name should be < ' + [JR]::str([Initializer]::MAXDB)) + ' and > ') + [JR]::str([Initializer]::MIN)) + ' characters in length.<br />'))
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.userUserName, [Initializer]::MIN, [Initializer]::MAX))) {
            $stringBuffer.append_1((((('User db username should be < ' + [JR]::str([Initializer]::MAX)) + ' and > ') + [JR]::str([Initializer]::MIN)) + ' characters in length.<br />'))
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.userPassword, [Initializer]::MINPASSWORD, [Initializer]::MAX))) {
            $stringBuffer.append_1((((('User DB password should be < ' + [JR]::str([Initializer]::MAX)) + ' and > ') + [JR]::str([Initializer]::MINPASSWORD)) + ' characters in length.<br />'))
        }
        if ((-not $this.isJdbcDriverValid_1($this.historyJdbcDriver))) {
            $isJdbcDriversValid = $false
            $stringBuffer.append_1($this.getJdbcDriverValidationInfo_1($this.historyJdbcDriver))
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.historyName, [Initializer]::MIN, [Initializer]::MAXDB))) {
            $stringBuffer.append_1((((('History db should be < ' + [JR]::str([Initializer]::MAXDB)) + ' and > ') + [JR]::str([Initializer]::MIN)) + ' characters in length.<br />'))
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.historyUserName, [Initializer]::MIN, [Initializer]::MAX))) {
            $stringBuffer.append_1((((('History db username should be < ' + [JR]::str([Initializer]::MAX)) + ' and > ') + [JR]::str([Initializer]::MIN)) + ' characters in length.<br />'))
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.historyPassword, [Initializer]::MINPASSWORD, [Initializer]::MAX))) {
            $stringBuffer.append_1((((('History db password should be < ' + [JR]::str([Initializer]::MAX)) + ' and > ') + [JR]::str([Initializer]::MINPASSWORD)) + ' characters in length.<br />'))
        }
        if ((-not $this.isJdbcDriverValid_1($this.logJdbcDriver))) {
            $isJdbcDriversValid = $false
            $stringBuffer.append_1($this.getJdbcDriverValidationInfo_1($this.logJdbcDriver))
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.logName, [Initializer]::MIN, [Initializer]::MAXDB))) {
            $stringBuffer.append_1((((('Log db should be < ' + [JR]::str([Initializer]::MAXDB)) + ' and > ') + [JR]::str([Initializer]::MIN)) + ' characters in length.<br />'))
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.logUserName, [Initializer]::MIN, [Initializer]::MAX))) {
            $stringBuffer.append_1((((('Log db username should be < ' + [JR]::str([Initializer]::MAX)) + ' and > ') + [JR]::str([Initializer]::MIN)) + ' characters in length.<br />'))
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.logPassword, [Initializer]::MINPASSWORD, [Initializer]::MAX))) {
            $stringBuffer.append_1((((('Log db password should be < ' + [JR]::str([Initializer]::MAX)) + ' and > ') + [JR]::str([Initializer]::MINPASSWORD)) + ' characters in length.<br />'))
        }
        if ((-not $this.isJdbcDriverValid_1($this.inventoryJdbcDriver))) {
            $isJdbcDriversValid = $false
            $stringBuffer.append_1($this.getJdbcDriverValidationInfo_1($this.inventoryJdbcDriver))
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.inventoryName, [Initializer]::MIN, [Initializer]::MAXDB))) {
            $stringBuffer.append_1((((('Inventory db should be < ' + [JR]::str([Initializer]::MAXDB)) + ' and > ') + [JR]::str([Initializer]::MIN)) + ' characters in length.<br />'))
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.inventoryUserName, [Initializer]::MIN, [Initializer]::MAX))) {
            $stringBuffer.append_1((((('Inventory db username should be < ' + [JR]::str([Initializer]::MAX)) + ' and > ') + [JR]::str([Initializer]::MIN)) + ' characters in length.<br />'))
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.inventoryPassword, [Initializer]::MINPASSWORD, [Initializer]::MAX))) {
            $stringBuffer.append_1((((('Inventory DB password should be < ' + [JR]::str([Initializer]::MAX)) + ' and > ') + [JR]::str([Initializer]::MINPASSWORD)) + ' characters in length.<br />'))
        }
        if ((-not $this.isJdbcDriverValid_1($this.staticPagesJdbcDriver))) {
            $isJdbcDriversValid = $false
            $stringBuffer.append_1($this.getJdbcDriverValidationInfo_1($this.staticPagesJdbcDriver))
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.staticPagesName, [Initializer]::MIN, [Initializer]::MAXDB))) {
            $stringBuffer.append_1((((('Static Pages db should be < ' + [JR]::str([Initializer]::MAXDB)) + ' and > ') + [JR]::str([Initializer]::MIN)) + ' characters in length.<br />'))
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.staticPagesUserName, [Initializer]::MIN, [Initializer]::MAX))) {
            $stringBuffer.append_1((((('Static Pages db username should be < ' + [JR]::str([Initializer]::MAX)) + ' and > ') + [JR]::str([Initializer]::MIN)) + ' characters in length.<br />'))
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.staticPagesPassword, [Initializer]::MINPASSWORD, [Initializer]::MAX))) {
            $stringBuffer.append_1((((('Static Pages DB password should be < ' + [JR]::str([Initializer]::MAX)) + ' and > ') + [JR]::str([Initializer]::MINPASSWORD)) + ' characters in length.<br />'))
        }
        if ((-not $isJdbcDriversValid)) {
            $stringBuffer.append_1($this.getJdbcDriverSolutionInfo_0())
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [void] set_0() {
        $this.logUtil.putF_3('Creating DB connection files', $this, 'set()')
        $userDbInitInfo = [UserDbInitInfo]::new().jinit_UserDbInitInfo_1($false)
        $userDbInitInfo.setJdbcDriver_1($this.userJdbcDriver)
        $userDbInitInfo.setName_1($this.userName)
        $userDbInitInfo.setUserName_1($this.userUserName)
        $userDbInitInfo.setPassword_1($this.userPassword)
        $userDbInitInfo.setSchema_1($this.userSchema)
        $userDbInitInfo.setServer_1($this.userServer)
        $userDbInitInfo.setPort_1($this.userPort)
        $userDbInitInfo.setHasRead_1($true)
        $userDbInitInfo.write_0()
        $historyDbInitInfo = [HistoryDbInitInfo]::new().jinit_HistoryDbInitInfo_1($false)
        $historyDbInitInfo.setJdbcDriver_1($this.historyJdbcDriver)
        $historyDbInitInfo.setName_1($this.historyName)
        $historyDbInitInfo.setUserName_1($this.historyUserName)
        $historyDbInitInfo.setPassword_1($this.historyPassword)
        $historyDbInitInfo.setSchema_1($this.historySchema)
        $historyDbInitInfo.setServer_1($this.historyServer)
        $historyDbInitInfo.setPort_1($this.historyPort)
        $historyDbInitInfo.setHasRead_1($true)
        $historyDbInitInfo.write_0()
        $logDbInitInfo = [LogDbInitInfo]::new().jinit_LogDbInitInfo_1($false)
        $logDbInitInfo.setJdbcDriver_1($this.logJdbcDriver)
        $logDbInitInfo.setName_1($this.logName)
        $logDbInitInfo.setUserName_1($this.logUserName)
        $logDbInitInfo.setPassword_1($this.logPassword)
        $logDbInitInfo.setSchema_1($this.logSchema)
        $logDbInitInfo.setServer_1($this.logServer)
        $logDbInitInfo.setPort_1($this.logPort)
        $logDbInitInfo.setHasRead_1($true)
        $logDbInitInfo.write_0()
        $staticPagesDbInitInfo = [StaticPagesDbInitInfo]::new().jinit_StaticPagesDbInitInfo_1($false)
        $staticPagesDbInitInfo.setJdbcDriver_1($this.staticPagesJdbcDriver)
        $staticPagesDbInitInfo.setName_1($this.staticPagesName)
        $staticPagesDbInitInfo.setUserName_1($this.staticPagesUserName)
        $staticPagesDbInitInfo.setPassword_1($this.staticPagesPassword)
        $staticPagesDbInitInfo.setSchema_1($this.staticPagesSchema)
        $staticPagesDbInitInfo.setServer_1($this.staticPagesServer)
        $staticPagesDbInitInfo.setPort_1($this.staticPagesPort)
        $staticPagesDbInitInfo.setHasRead_1($true)
        $staticPagesDbInitInfo.write_0()
        $inventoryDbInitInfo = [InventoryDbInitInfo]::new().jinit_InventoryDbInitInfo_1($false)
        $inventoryDbInitInfo.setJdbcDriver_1($this.inventoryJdbcDriver)
        $inventoryDbInitInfo.setName_1($this.inventoryName)
        $inventoryDbInitInfo.setUserName_1($this.inventoryUserName)
        $inventoryDbInitInfo.setPassword_1($this.inventoryPassword)
        $inventoryDbInitInfo.setSchema_1($this.inventorySchema)
        $inventoryDbInitInfo.setServer_1($this.inventoryServer)
        $inventoryDbInitInfo.setPort_1($this.inventoryPort)
        $inventoryDbInitInfo.setHasRead_1($true)
        $inventoryDbInitInfo.write_0()
        $this.logUtil.putF_3('Created DB connection files', $this, 'set()')
    }
}


