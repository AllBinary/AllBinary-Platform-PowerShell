# Generated Code Do Not Modify
# package org.allbinary.business.user.password

class Password : JObject {
    [object] $logUtil = $null
    [object] $password = $null

    [void] initFields_Password() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_Password_1($password_l) {
        $this.jinit_JObject_0()
        $this.initFields_Password()
        $this.password = $password_l
        return $this
    }
    [void] set_1($value) {
        $this.password = $value
    }
    [object] get_0() {
        return $this.password
        return $null
    }
    [object] isValid_0() {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            $valid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VALIDATION)) {
                $this.logUtil.putF_3(('Password: ' + $this.password), $this, $commonStrings.IS_VALID)
            }
            if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($this.password, 6, [UserData]::MAXLEN))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VALIDATION)) {
                    $this.logUtil.putF_3('Password is invalid', $this, $commonStrings.IS_VALID)
                }
                $valid = $false
            }
            return $valid
        } catch {
            $jcaughtN70700 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70700, [Exception])) {
                $e = $jcaughtN70700
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VALIDATIONERROR)) {
                $this.logUtil.put_4('Failed to validate form', 'Password', $commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70700
            }
        }
        return $null
    }
    [object] getValidationInfo_0() {
        if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($this.password, 6, [UserData]::MAXLEN))) {
            return 'Please enter a Password with more than 6 characters.<br />'
        }
        $stringUtil = [StringUtil]::getInstance_0()
        return $stringUtil.EMPTY_STRING
        return $null
    }
    [object] toVector_1($secret) {
        $this.password = [StringUtil]::getInstance_0().getNonNull_1($this.password)
        $random = [Random]::new().jinit_Random_0().nextInt_1([SuperCrypt]::KEYMAX)
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.add_1($random.toString_0())
        $vector.add_1($secret)
        $vector.add_1([SuperCrypt]::new().jinit_SuperCrypt_1($random).encrypt_1($this.password))
        return $vector
        return $null
    }
    [object] toHashMap_1($secret) {
        $this.password = [StringUtil]::getInstance_0().getNonNull_1($this.password)
        $values = [StdUtil]::getInstance_0().createHashMap_0()
        $random = [Random]::new().jinit_Random_0().nextInt_1([SuperCrypt]::KEYMAX)
        $values.put_2([EntryData]::getInstance_0().ENCRYPTION, $random.toString_0())
        $values.put_2([UserData]::SECRET, $secret)
        $values.put_2([UserData]::PASSWORD, [SuperCrypt]::new().jinit_SuperCrypt_1($random).encrypt_1($this.password))
        return $values
        return $null
    }
}


