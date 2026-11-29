# Generated Code Do Not Modify
# package org.allbinary.business.user.modules

class User : JObject {
    static [string] $jinterfaces = ' UserInterface '
    [object] $logUtil = $null
    [object] $userName = $null
    [object] $prefixName = $null
    [object] $firstName = $null
    [object] $lastName = $null
    [object] $middleName = $null
    [object] $suffixName = $null
    [object] $company = $null
    [object] $positionAtCompany = $null
    [object] $mainEmail = $null
    [object] $secondaryEmail = $null
    [object] $homePhone = $null
    [object] $cellPhone = $null
    [object] $workPhone = $null
    [object] $otherContact = $null
    [object] $electronicDevice = $null
    [object] $fax = $null
    [object] $role = $null
    [object] $encryption = $null
    [object] $secret = $null
    [object] $password = $null
    [object] $enable = $null
    [object] $permissions = $null
    [object] $userConfigurationInterface = $null

    [void] initFields_User() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_User_0() {
        $this.jinit_JObject_0()
        $this.initFields_User()
        $this.userConfigurationInterface = [UserConfigurationInterfaceFactory]::getInstance_0()
        $this.password = [Password]::new().jinit_Password_1([StringUtil]::getInstance_0().EMPTY_STRING)
        return $this
    }
    [object] jinit_User_1([object]$request) {
        $this.jinit_JObject_0()
        $this.initFields_User()
        $this.getFormData_1([RequestParams]::new().jinit_RequestParams_1($request).toHashMap_0())
        $this.userConfigurationInterface = [UserConfigurationInterfaceFactory]::getInstance_1($this.getRole_0())
        return $this
    }
    [object] jinit_User_1([object]$userHashMap) {
        $this.jinit_JObject_0()
        $this.initFields_User()
        $this.getFormData_1($userHashMap)
        $this.userConfigurationInterface = [UserConfigurationInterfaceFactory]::getInstance_1($this.getRole_0())
        return $this
    }
    [void] getFormData_1($userHashMap) {
        $this.userName = [UserName]::new().jinit_UserName_1($userHashMap).get_0()
        $stringUtil = [StringUtil]::getInstance_0()
        $passwordString = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::PASSWORD))
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if (($stringValidationUtil.isEmpty_1($this.userName) -and $stringValidationUtil.isEmpty_1($passwordString))) {
            $this.userName = $stringUtil.getNonNull_1($userHashMap.get_1([WeblisketSessionData]::REMOVABLEUSERNAME))
            $passwordString = $stringUtil.getNonNull_1($userHashMap.get_1([WeblisketSessionData]::REMOVABLEPASSWORD))
        }
        $encryption_l = $stringUtil.getNonNull_1($userHashMap.get_1([EntryData]::getInstance_0().ENCRYPTION))
        $secret_l = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::SECRET))
        $this.password = [Password]::new().jinit_Password_1($passwordString)
        $this.prefixName = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::PREFIXNAME))
        $this.firstName = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::FIRSTNAME))
        $this.lastName = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::LASTNAME))
        $this.middleName = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::MIDDLENAME))
        $this.suffixName = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::SUFFIXNAME))
        $this.company = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::COMPANY))
        $this.positionAtCompany = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::POSITIONATCOMPANY))
        $this.mainEmail = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::MAINEMAIL))
        $this.secondaryEmail = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::SECONDARYEMAIL))
        $this.homePhone = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::HOMEPHONE))
        $this.cellPhone = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::CELLPHONE))
        $this.workPhone = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::WORKPHONE))
        $this.otherContact = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::OTHERCONTACT))
        $this.electronicDevice = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::ELECTRONICDEVICE))
        $this.fax = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::FAX))
        $this.role = [UserRoleB]::getRole_1($userHashMap.get_1([UserRoleData]::NAME.toString_0()))
        $this.permissions = $stringUtil.getNonNull_1($userHashMap.get_1([UserData]::PERMISSIONS))
        if (((-not $stringValidationUtil.isEmpty_1($this.permissions)) -and ($this.permissions.compareTo_1([StoreFrontData]::getInstance_0().NAME) -eq 0))) {
            $this.permissions = $stringUtil.getNonNull_1($userHashMap.get_1([StoreFrontData]::getInstance_0().NAME))
        } elseif (([JR]::isNull($this.permissions))) {
            $this.permissions = 'No Permissions'
        }
        $this.enable = $stringUtil.getNonNull_1($userHashMap.get_1([EntryData]::getInstance_0().ENABLE))
    }
    [object] isValid_0() {
        try {
            $valid = $true
            if ((-not [UserName]::getInstance_0().isValid_1($this.userName).booleanValue_0())) {
                $valid = $false
            }
            if ((-not $this.password.isValid_0().booleanValue_0())) {
                $valid = $false
            }
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            if ((-not $stringValidationUtil.isValidRequired_3($this.firstName, 1, [UserData]::MAXLEN))) {
                $valid = $false
            }
            if ((-not $stringValidationUtil.isValidRequired_3($this.lastName, 1, [UserData]::MAXLEN))) {
                $valid = $false
            }
            if (((-not $stringValidationUtil.isValidRequired_3($this.mainEmail, 1, [UserData]::MAXLEN)) -or ($this.mainEmail.indexOf_1('@') -eq [JR]::i32(-1)))) {
                $valid = $false
            }
            return $valid
        } catch {
            $jcaughtN79445 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN79445, [Exception])) {
                $e = $jcaughtN79445
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VALIDATIONERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4('Failed to validate form', $this, $commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN79445
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([UserName]::getValidationInfo_1($this.userName))
            $stringBuffer.append_1($this.password.getValidationInfo_0())
            if ((-not $stringValidationUtil.isValidRequired_3($this.firstName, 1, [UserData]::MAXLEN))) {
                $stringBuffer.append_1('Please enter a valid First Name.<br />')
            }
            if ((-not $stringValidationUtil.isValidRequired_3($this.lastName, 1, [UserData]::MAXLEN))) {
                $stringBuffer.append_1('Please enter a valid Last Name.<br />')
            }
            if (((-not $stringValidationUtil.isValidRequired_3($this.mainEmail, 1, [UserData]::MAXLEN)) -or ($this.mainEmail.indexOf_1('@') -eq [JR]::i32(-1)))) {
                $stringBuffer.append_1('Please enter a valid email address.<br />')
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN80324 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80324, [Exception])) {
                $e = $jcaughtN80324
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN80324
            }
        }
        return $null
    }
    [void] setUserName_1($value) {
        $this.userName = $value
    }
    [void] setPrefixName_1($value) {
        $this.prefixName = $value
    }
    [void] setFirstName_1($value) {
        $this.firstName = $value
    }
    [void] setLastName_1($value) {
        $this.lastName = $value
    }
    [void] setMiddleName_1($value) {
        $this.middleName = $value
    }
    [void] setSuffixName_1($value) {
        $this.suffixName = $value
    }
    [void] setCompany_1($value) {
        $this.company = $value
    }
    [void] setPositionAtCompany_1($value) {
        $this.positionAtCompany = $value
    }
    [void] setMainEmail_1($value) {
        $this.mainEmail = $value
    }
    [void] setSecondaryEmail_1($value) {
        $this.secondaryEmail = $value
    }
    [void] setHomePhone_1($value) {
        $this.homePhone = $value
    }
    [void] setCellPhone_1($value) {
        $this.cellPhone = $value
    }
    [void] setWorkPhone_1($value) {
        $this.workPhone = $value
    }
    [void] setOtherContact_1($value) {
        $this.otherContact = $value
    }
    [void] setElectronicContact_1($value) {
        $this.electronicDevice = $value
    }
    [void] setFax_1($value) {
        $this.fax = $value
    }
    [void] setRole_1($role_l) {
        $this.role = $role_l
    }
    [void] setPermissions_1($value) {
        $this.permissions = $value
    }
    [void] setEncryption_1($value) {
        $this.encryption = $value
    }
    [void] setSecret_1($value) {
        $this.secret = $value
    }
    [void] setPassword_1($value) {
        $this.password.set_1($value)
    }
    [void] enable_0() {
        $this.setEnable_1('Yes')
    }
    [void] disable_0() {
        $this.setEnable_1('No')
    }
    [void] setEnable_1($enable_l) {
        $this.enable = $enable_l
    }
    [object] getUserName_0() {
        return $this.userName
        return $null
    }
    [object] getPrefixName_0() {
        return $this.prefixName
        return $null
    }
    [object] getFirstName_0() {
        return $this.firstName
        return $null
    }
    [object] getLastName_0() {
        return $this.lastName
        return $null
    }
    [object] getMiddleName_0() {
        return $this.middleName
        return $null
    }
    [object] getSuffixName_0() {
        return $this.suffixName
        return $null
    }
    [object] getCompany_0() {
        return $this.company
        return $null
    }
    [object] getPositionAtCompany_0() {
        return $this.positionAtCompany
        return $null
    }
    [object] getMainEmail_0() {
        return $this.mainEmail
        return $null
    }
    [object] getSecondaryEmail_0() {
        return $this.secondaryEmail
        return $null
    }
    [object] getHomePhone_0() {
        return $this.homePhone
        return $null
    }
    [object] getCellPhone_0() {
        return $this.cellPhone
        return $null
    }
    [object] getWorkPhone_0() {
        return $this.workPhone
        return $null
    }
    [object] getOtherContact_0() {
        return $this.otherContact
        return $null
    }
    [object] getElectronicContact_0() {
        return $this.electronicDevice
        return $null
    }
    [object] getFax_0() {
        return $this.fax
        return $null
    }
    [object] getRole_0() {
        return $this.role
        return $null
    }
    [object] getPermissions_0() {
        return $this.permissions
        return $null
    }
    [object] getEncryption_0() {
        return $this.encryption
        return $null
    }
    [object] getSecret_0() {
        return $this.secret
        return $null
    }
    [object] getPassword_0() {
        return $this.password.get_0()
        return $null
    }
    [object] toVector_0() {
        $values = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $values.add_1($this.userName)
        $values.add_1($this.prefixName)
        $values.add_1($this.firstName)
        $values.add_1($this.lastName)
        $values.add_1($this.middleName)
        $values.add_1($this.suffixName)
        $values.add_1($this.company)
        $values.add_1($this.positionAtCompany)
        $values.add_1($this.mainEmail)
        $values.add_1($this.secondaryEmail)
        $values.add_1($this.homePhone)
        $values.add_1($this.cellPhone)
        $values.add_1($this.workPhone)
        $values.add_1($this.otherContact)
        $values.add_1($this.electronicDevice)
        $values.add_1($this.fax)
        $values.add_1($this.getRole_0().toString_0())
        $userConfigurationDomDocumentMapping = [UserConfigurationDomDocumentMapping]::new().jinit_UserConfigurationDomDocumentMapping_1($this.getUserConfigurationInterface_0())
        $values.add_1($userConfigurationDomDocumentMapping.toDomDocumentString_0())
        $values.add_1($this.permissions)
        $values.addAllList_1($this.password.toVector_1($this.secret))
        $values.add_1($this.enable)
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $values.add_1($time)
        $values.add_1($time)
        return $values
        return $null
    }
    [object] toHashMap_0() {
        $values = [StdUtil]::getInstance_0().createHashMap_0()
        $values.put_2([UserData]::USERNAME, $this.userName)
        $values.put_2([UserData]::PREFIXNAME, $this.prefixName)
        $values.put_2([UserData]::FIRSTNAME, $this.firstName)
        $values.put_2([UserData]::LASTNAME, $this.lastName)
        $values.put_2([UserData]::MIDDLENAME, $this.middleName)
        $values.put_2([UserData]::SUFFIXNAME, $this.suffixName)
        $values.put_2([UserData]::COMPANY, $this.company)
        $values.put_2([UserData]::POSITIONATCOMPANY, $this.positionAtCompany)
        $values.put_2([UserData]::MAINEMAIL, $this.mainEmail)
        $values.put_2([UserData]::SECONDARYEMAIL, $this.secondaryEmail)
        $values.put_2([UserData]::HOMEPHONE, $this.homePhone)
        $values.put_2([UserData]::CELLPHONE, $this.cellPhone)
        $values.put_2([UserData]::WORKPHONE, $this.workPhone)
        $values.put_2([UserData]::OTHERCONTACT, $this.otherContact)
        $values.put_2([UserData]::ELECTRONICDEVICE, $this.electronicDevice)
        $values.put_2([UserData]::FAX, $this.fax)
        if ((-not [JR]::isNull($this.getRole_0()))) {
            $values.put_2([UserRoleData]::NAME.toString_0(), $this.getRole_0().toString_0())
        }
        $userConfigurationDomDocumentMapping = [UserConfigurationDomDocumentMapping]::new().jinit_UserConfigurationDomDocumentMapping_1($this.getUserConfigurationInterface_0())
        $values.put_2([UserData]::CONFIGURATION, $userConfigurationDomDocumentMapping.toDomDocumentString_0())
        $values.put_2([UserData]::PERMISSIONS, $this.permissions)
        $values.putAll_1($this.password.toHashMap_1($this.secret))
        $values.put_2([EntryData]::getInstance_0().ENABLE, $this.enable)
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $values.put_2([EntryData]::getInstance_0().LASTMODIFIED, $time)
        return $values
        return $null
    }
    [object] toPasswordHashMap_0() {
        return $this.password.toHashMap_1($this.secret)
        return $null
    }
    [void] validateSession_1($weblisketSession) {
        $weblisketSession.setAuthenticated_0()
        $weblisketSession.setRole_1($this.getRole_0())
        $weblisketSession.setUserName_1($this.getUserName_0())
    }
    [void] updateSession_1($weblisketSession) {
    }
    [object] isSessionValid_0() {
        return $true
        return $null
    }
    [object] getKey_0() {
        return $this.userName
        return $null
    }
    [object] toValidationInfoDoc_0() {
        return $null
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        return $null
        return $null
    }
    [object] getUserConfigurationInterface_0() {
        return $this.userConfigurationInterface
        return $null
    }
    [void] setUserConfigurationInterface_1($userConfigurationInterface_l) {
        $this.userConfigurationInterface = $userConfigurationInterface_l
    }
}


