# Generated Code Do Not Modify
# package org.allbinary.business.user.username

class UserName : JObject {
    [object] $logUtil = $null
    [object] $userName = $null
    static [object] $instance = $null

    static UserName() {
        [UserName]::instance = [UserName]::new().jinit_UserName_0()
    }

    [void] initFields_UserName() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [UserName]::instance
        return $null
    }
    [object] jinit_UserName_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserName()
        return $this
    }
    [object] jinit_UserName_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_UserName()
        $this.userName = $hashMap.get_1([UserData]::USERNAME)
        return $this
    }
    [object] isValid_0() {
        try {
            return $this.isValid_1($this.userName)
        } catch {
            $jcaughtN69088 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69088, [Exception])) {
                $e = $jcaughtN69088
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, 'isUserNameValid()', $e)
            }
            return $false
            } else {
                throw $jcaughtN69088
            }
        }
        return $null
    }
    [object] get_0() {
        return $this.userName
        return $null
    }
    [object] isValid_1($aUserName) {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            $booleanFactory = [BooleanFactory]::getInstance_0()
            $valid = $booleanFactory.TRUE
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VALIDATION)) {
                $this.logUtil.putF_3(('UserName: ' + $aUserName), $this, $commonStrings.IS_VALID)
            }
            if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($aUserName, 5, [UserData]::MAXLEN))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VALIDATION)) {
                    $this.logUtil.putF_3('UserName is invalid', $this, $commonStrings.IS_VALID)
                }
                $valid = $booleanFactory.FALSE
            }
            return $valid
        } catch {
            $jcaughtN69415 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69415, [Exception])) {
                $e = $jcaughtN69415
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN69415
            }
        }
        return $null
    }
    static [object] getValidationInfo_1($aUserName) {
        if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($aUserName, 5, [UserData]::MAXLEN))) {
            return 'Please enter a User Name with more than 5 characters.<br/>'
        }
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
}


