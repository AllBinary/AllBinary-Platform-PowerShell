# Generated Code Do Not Modify
# package org.allbinary.data.tables.user

class UserEntity : AbSqlBean {
    static [string] $jinterfaces = ' UserEntityInterface '
    [object] $logUtil = $null
    [object] $tableName = $null
    [object] $COMMAND_SUCCESS_FOR_USER = $null
    [object] $PASSWORD_LABEL = $null
    [object] $EQUALS = $null
    [object] $COMMAND_SUCCESS_BUT_LOGIN_FAILED = $null
    [object] $INVALID_PASSWORD_LABEL = $null
    [object] $NOT_EQUAL = $null
    [object] $END_QUOTES = $null

    [void] initFields_UserEntity() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.tableName = 'user'
        $this.COMMAND_SUCCESS_FOR_USER = 'Command Success for user: '
        $this.PASSWORD_LABEL = ' Password: '
        $this.EQUALS = '=='
        $this.COMMAND_SUCCESS_BUT_LOGIN_FAILED = 'Command Success but login failed for user: '
        $this.INVALID_PASSWORD_LABEL = " Password: `n`""
        $this.NOT_EQUAL = "`"!=`""
        $this.END_QUOTES = [CommonSeps]::getInstance_0().QUOTE
    }
    [object] jinit_UserEntity_0() {
        $this.jinit_AbSqlBean_1([UserDbInitInfo]::new().jinit_UserDbInitInfo_0())
        $this.initFields_UserEntity()
        $this.setTableName_1($this.tableName)
        return $this
    }
    [void] insert_1($values) {
        try {
            ([AbSqlBean]$this).insert_1($values)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, $this.INSERT)
            }
        } catch {
            $jcaughtN78430 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78430, [Exception])) {
                $e = $jcaughtN78430
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, $this.INSERT, $e)
            }
            } else {
                throw $jcaughtN78430
            }
        }
    }
    [object] getAdministrators_0() {
        return $this.getUsersWithRole_1([UserRoleFactory]::getInstance_0().ADMINISTRATOR)
        return $null
    }
    [object] getStoreManagers_1($storeFrontInterface) {
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $usersVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $keysAndValues.put_2([UserRoleData]::NAME.toString_0(), [UserRoleFactory]::getInstance_0().STOREMANAGER.toString_0())
        $keysAndValues.put_2([UserData]::PERMISSIONS, $storeFrontInterface.getName_0())
        $usersHashMapVector = ([AbSqlBean]$this).getRows_1($keysAndValues)
        $size = $usersHashMapVector.size_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $userHashMap = $usersHashMapVector.get_1($i)
            if ((-not [JR]::isNull($userHashMap))) {
                $usersVector.add_1([User]::new().jinit_User_1($userHashMap))
            }
        }
        return $usersVector
        return $null
    }
    [object] getCustomers_0() {
        return $this.getUsersWithRole_1([UserRoleFactory]::getInstance_0().CUSTOMER)
        return $null
    }
    [object] getUsersWithRole_1($userRole) {
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $usersVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $keysAndValues.put_2([UserRoleData]::NAME.toString_0(), $userRole.toString_0())
        $usersHashMapVector = ([AbSqlBean]$this).getRows_1($keysAndValues)
        $size = $usersHashMapVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $userHashMap = $usersHashMapVector.get_1($index)
            if ((-not [JR]::isNull($userHashMap))) {
                $usersVector.add_1([User]::new().jinit_User_1($userHashMap))
            }
        }
        return $usersVector
        return $null
    }
    [object] getUsers_1($storeFrontInterface) {
        $keysAndValues = [StdUtil]::getInstance_0().createHashMap_0()
        $usersVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $keysAndValues.put_2([StoreFrontData]::getInstance_0().NAME, $storeFrontInterface.getName_0())
        $usersHashMapVector = ([AbSqlBean]$this).getRows_1($keysAndValues)
        $size = $usersHashMapVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $userHashMap = $usersHashMapVector.get_1($index)
            if ((-not [JR]::isNull($userHashMap))) {
                $usersVector.add_1([User]::new().jinit_User_1($userHashMap))
            }
        }
        return $usersVector
        return $null
    }
    [object] getUser_1($userName) {
        $row = [StdUtil]::getInstance_0().createHashMap_0()
        $row.put_2([UserData]::USERNAME, $userName)
        $userHashMap = ([AbSqlBean]$this).getRow_1($row)
        if ((-not [JR]::isNull($userHashMap))) {
            return [CreateUserFactory]::getInstance_1($userHashMap)
        } else {
            return $null
        }
        return $null
    }
    [void] deleteWhere_2($key, $value) {
        try {
            ([AbSqlBean]$this).deleteWhere_2($key, $value)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.putF_3($this.commonStrings.SUCCESS, $this, 'deleteWhere')
            }
        } catch {
            $jcaughtN80878 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80878, [Exception])) {
                $e = $jcaughtN80878
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'deleteWhere', $e)
            }
            } else {
                throw $jcaughtN80878
            }
        }
    }
    [object] login_2($userName, $password) {
        try {
            $isUserNameAndPasswordCorrect = 0
            $result = ([AbSqlBean]$this).getField_3([UserData]::USERNAME, $userName, [UserData]::PASSWORD)
            $encryption = ([AbSqlBean]$this).getField_3([UserData]::USERNAME, $userName, [EntryData]::getInstance_0().ENCRYPTION)
            if (((-not [JR]::isNull($encryption)) -and ($encryption.compareTo_1($this.stringUtil.EMPTY_STRING) -ne 0))) {
                $isUserNameAndPasswordCorrect = $result.compareTo_1([SuperCrypt]::new().jinit_SuperCrypt_1($encryption.intValue_0()).encrypt_1($password))
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $this.logUtil.putF_3((('Command Success but login failed for user: ' + $userName) + ' because user did not exist'), $this, 'login')
                }
                return [GLOBALS2]::LOGINFAILED
            }
            if (($isUserNameAndPasswordCorrect -eq 0)) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1($this.COMMAND_SUCCESS_FOR_USER)
                    $stringBuffer.append_1($userName)
                    $stringBuffer.append_1($this.PASSWORD_LABEL)
                    $stringBuffer.append_1($password)
                    $stringBuffer.append_1($this.EQUALS)
                    $stringBuffer.append_1($result)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'login')
                }
                return [GLOBALS2]::LOGINSUCCESS
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1($this.COMMAND_SUCCESS_BUT_LOGIN_FAILED)
                    $stringBuffer.append_1($userName)
                    $stringBuffer.append_1($this.INVALID_PASSWORD_LABEL)
                    $stringBuffer.append_1([SuperCrypt]::new().jinit_SuperCrypt_1($encryption.intValue_0()).encrypt_1($password))
                    $stringBuffer.append_1($this.NOT_EQUAL)
                    $stringBuffer.append_1($result)
                    $stringBuffer.append_1($this.END_QUOTES)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'login')
                }
                return [GLOBALS2]::LOGINFAILED
            }
        } catch {
            $jcaughtN81252 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN81252, [Exception])) {
                $e = $jcaughtN81252
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'login', $e)
            }
            return 'Error'
            } else {
                throw $jcaughtN81252
            }
        }
        return $null
    }
    [void] update_2($userName, $updatedValues) {
        ([AbSqlBean]$this).updateWhere_3([UserData]::USERNAME, $userName, $updatedValues)
    }
    [object] dropTables_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
    [object] createTableStatement_0() {
        $entryData = [EntryData]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.sqlStrings.CREATE_TABLE).append_1($this.tableName).append_1($this.sqlStrings.START).append_1([UserData]::USERNAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([UserData]::PREFIXNAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::FIRSTNAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::LASTNAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::MIDDLENAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::SUFFIXNAME).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::COMPANY).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::POSITIONATCOMPANY).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::MAINEMAIL).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([UserData]::SECONDARYEMAIL).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::HOMEPHONE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::CELLPHONE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::WORKPHONE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::OTHERCONTACT).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::ELECTRONICDEVICE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::FAX).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserRoleData]::NAME.toString_0()).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1([UserData]::CONFIGURATION).append_1($this.sqlTypeStrings.BLOB_NOT_NULL).append_1([UserData]::PERMISSIONS).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1($entryData.ENCRYPTION).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1([UserData]::SECRET).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1([UserData]::PASSWORD).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1($entryData.ENABLE).append_1($this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1($entryData.TIMECREATED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($entryData.LASTMODIFIED).append_1($this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($this.sqlStrings.PRIMARY_KEY).append_1([UserData]::USERNAME).append_1($this.sqlStrings.END)
        return $stringBuffer.toString_0()
        return $null
    }
    [object] createTable_0() {
        return ([AbSqlBean]$this).createTable_1($this.createTableStatement_0())
        return $null
    }
    [object] dropTable_0() {
        return ([AbSqlBean]$this).dropTable_0()
        return $null
    }
}


