# Generated Code Do Not Modify
# package admin.taghelpers

class UserHelper : Table {
    [object] $logUtil = $null
    [object] $hashMap = $null
    [object] $pageContext = $null
    [object] $request = $null
    [object] $path = $null
    [object] $portion = $null

    [void] initFields_UserHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UserHelper_2($hashMap_l, $pageContext_l) {
        $this.jinit_Table_0()
        $this.initFields_UserHelper()
        $this.hashMap = $hashMap_l
        $this.pageContext = $pageContext_l
        $this.request = $pageContext_l.getRequest_0()
        $this.path = ([URLGLOBALS]::getMainPath_0() + [FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
        $this.portion = [Portion]::new().jinit_Portion_1($hashMap_l)
        return $this
    }
    [object] delete_0() {
        try {
            $requestHashMap = [RequestParams]::new().jinit_RequestParams_1($this.request).toHashMap_0()
            $userName = [UserName]::new().jinit_UserName_1($requestHashMap)
            [UserEntityFactory]::getInstance_0().deleteWhere_2([UserData]::USERNAME, $userName.get_0())
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Successfully Removed the user with ')
            $stringBuffer.append_1([UserData]::USERNAME)
            $stringBuffer.append_1('=')
            $stringBuffer.append_1($userName.get_0())
            $stringBuffer.append_1(' from to the user table')
            $success = $stringBuffer.toString_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'delete()')
            }
            return $success
        } catch {
            $jcaughtN88980 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN88980, [Exception])) {
                $e = $jcaughtN88980
            $error_ = (('Failed to remove user with ' + [UserData]::USERNAME) + ' from User table')
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN88980
            }
        }
        return $null
    }
    [object] insert_0() {
        try {
            $userInterface = [NewUserFactory]::getInstance_2($this.request, $this.hashMap)
            $enable = $this.hashMap.get_1([EntryData]::getInstance_0().ENABLE)
            if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($enable))) {
                $userInterface.setEnable_1($enable)
            }
            $values = $userInterface.toVector_0()
            [UserEntityFactory]::getInstance_0().insert_1($values)
            $success = 'New User Successfully added to the Users Table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'add()')
            }
            return $success
        } catch {
            $jcaughtN89777 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN89777, [Exception])) {
                $e = $jcaughtN89777
            $error_ = 'Failed to add User'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'add()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN89777
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $user = [NewUserFactory]::getInstance_2($this.request, $this.hashMap)
            $values = $user.toHashMap_0()
            [UserEntityFactory]::getInstance_0().update_2($user.getUserName_0(), $values)
            $success = 'New User Successfully added to the Users Table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'update()')
            }
            return $success
        } catch {
            $jcaughtN90489 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN90489, [Exception])) {
                $e = $jcaughtN90489
            $error_ = 'Failed to add User'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN90489
            }
        }
        return $null
    }
    [object] drop_0() {
        try {
            $success = [UserEntityFactory]::getInstance_0().dropTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                $this.logUtil.putF_3($success, $this, $this.commonStrings.DROP)
            }
            return $success
        } catch {
            $jcaughtN91035 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91035, [Exception])) {
                $e = $jcaughtN91035
            $error_ = 'Failed to drop user table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN91035
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $success = [UserEntityFactory]::getInstance_0().createTable_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                $this.logUtil.putF_3($success, $this, 'create()')
            }
            return $success
        } catch {
            $jcaughtN91468 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91468, [Exception])) {
                $e = $jcaughtN91468
            $error_ = 'Failed to create user table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN91468
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().restoreTable_2([UserEntityFactory]::getInstance_0(), $this.portion)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGS)) {
                $this.logUtil.putF_3($success, $this, 'restore()')
            }
            return $result
        } catch {
            $jcaughtN91871 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN91871, [Exception])) {
                $e = $jcaughtN91871
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN91871
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $success = 'Restore Successful'
            $result = [AbSqlTableUtil]::getInstance_0().backupTable_1([UserEntityFactory]::getInstance_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                $this.logUtil.putF_3($success, $this, 'backup()')
            }
            return $result
        } catch {
            $jcaughtN92349 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN92349, [Exception])) {
                $e = $jcaughtN92349
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN92349
            }
        }
        return $null
    }
}


