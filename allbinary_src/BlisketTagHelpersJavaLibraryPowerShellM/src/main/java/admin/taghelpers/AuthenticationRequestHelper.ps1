# Generated Code Do Not Modify
# package admin.taghelpers

class AuthenticationRequestHelper : TagHelper {
    [object] $logUtil = $null
    [object] $abeClientInformation = $null
    [object] $weblisketSession = $null
    [object] $request = $null

    [void] initFields_AuthenticationRequestHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
    }
    [object] jinit_AuthenticationRequestHelper_2([object]$hashMap, [object]$pageContext) {
        $this.jinit_TagHelper_0()
        $this.initFields_AuthenticationRequestHelper()
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $pageContext)
        $this.request = $pageContext.getRequest_0()
        return $this
    }
    [object] jinit_AuthenticationRequestHelper_2([object]$hashMap, [object]$httpServletRequest) {
        $this.jinit_TagHelper_0()
        $this.initFields_AuthenticationRequestHelper()
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $httpServletRequest)
        $this.request = $httpServletRequest
        return $this
    }
    [object] generateNewPassword_0() {
        if (((-not [JR]::isNull($this.weblisketSession)) -and (-not [JR]::isNull($this.weblisketSession.getId_0())))) {
            $startIndex = $this.weblisketSession.getId_0().length_0()
            if (($startIndex -ge 8)) {
                return $this.weblisketSession.getId_0().substring_1([JR]::i32($startIndex - 8))
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Error Generating New Password'))
            }
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Session Available For Generating New Password'))
        }
        return $null
    }
    [object] newPassword_0() {
        try {
            $userName = $this.request.getParameter_1([WeblisketSessionData]::REMOVABLEUSERNAME)
            $email = $this.request.getParameter_1([UserData]::MAINEMAIL)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                $this.logUtil.putF_3(('Generating New Password For: ' + $userName), $this, 'newPassword()')
            }
            $userEntityInterface = [UserEntityFactory]::getInstance_0()
            $userInterface = $userEntityInterface.getUser_1($userName)
            if (($userInterface.getMainEmail_0().compareTo_1($email) -ne 0)) {
                if (((-not [JR]::isNull($userInterface.getSecondaryEmail_0())) -and ($userInterface.getSecondaryEmail_0().compareTo_1($email) -ne 0))) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                        $this.logUtil.putF_3('Requested Email Is Not In User Profile', $this, 'newPassword()')
                    }
                    return $false
                }
            }
            $newPassword = $this.generateNewPassword_0()
            $userInterface.setPassword_1($newPassword)
            $newPasswordHashMap = $userInterface.toPasswordHashMap_0()
            [UserEntityFactory]::getInstance_0().update_2($userName, $newPasswordHashMap)
            [NewPasswordEmail]::new().jinit_NewPasswordEmail_3($this.abeClientInformation, $userInterface, $newPassword).process_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                $this.logUtil.putF_3(('Generated New Password For: ' + $userName), $this, 'newPassword()')
            }
            return $true
        } catch {
            $jcaughtN73207 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73207, [Exception])) {
                $e = $jcaughtN73207
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'newPassword()', $e)
            }
            return $false
            } else {
                throw $jcaughtN73207
            }
        }
        return $null
    }
    [object] changePassword_0() {
        try {
            $userName = $this.request.getParameter_1([WeblisketSessionData]::REMOVABLEUSERNAME)
            $passwordString = $this.request.getParameter_1([WeblisketSessionData]::REMOVABLEPASSWORD)
            $newPassword = $this.request.getParameter_1([WeblisketSessionData]::REMOVABLENEWPASSWORD)
            $newReenteredPassword = $this.request.getParameter_1([WeblisketSessionData]::REMOVABLEREENTERNEWPASSWORD)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                $this.logUtil.putF_3(('Changing Password For User: ' + $userName), $this, 'changePassword()')
            }
            $password = [Password]::new().jinit_Password_1($newPassword)
            if ((-not $password.isValid_0().booleanValue_0())) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                    $this.logUtil.putF_3('New Password Is Not Valid', $this, 'changePassword()')
                }
                return $false
            }
            if (($newPassword.compareTo_1($newReenteredPassword) -ne 0)) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                    $this.logUtil.putF_3('New Password Fields Do Not Match', $this, 'changePassword()')
                }
                return $false
            }
            $sessionPassword = $this.weblisketSession.getPassword_0()
            $userEntityInterface = [UserEntityFactory]::getInstance_0()
            $userInterface = $userEntityInterface.getUser_1($userName)
            $login = $userEntityInterface.login_2($userName, $passwordString)
            if (($login.compareTo_1([GLOBALS2]::LOGINSUCCESS) -eq 0)) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                    $this.logUtil.putF_3('Authentication Successful', $this, 'changePassword()')
                }
                $newPasswordHashMap = $password.toHashMap_1($null)
                [UserEntityFactory]::getInstance_0().update_2($userName, $newPasswordHashMap)
                [NewPasswordEmail]::new().jinit_NewPasswordEmail_3($this.abeClientInformation, $userInterface, $newPassword).process_0()
                return $true
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                $this.logUtil.putF_3('Authentication Failed', $this, 'changePassword()')
            }
            return $false
        } catch {
            $jcaughtN74375 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74375, [Exception])) {
                $e = $jcaughtN74375
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4('Authentication Failed', $this, 'changePassword()', $e)
            }
            return $false
            } else {
                throw $jcaughtN74375
            }
        }
        return $null
    }
    [object] isRoleValid_3($userName, $password, $roles) {
        try {
            $userEntityInterface = [UserEntityFactory]::getInstance_0()
            $userInterface = $userEntityInterface.getUser_1($userName)
            if (([JR]::isNull($userInterface.getRole_0()))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                    $this.logUtil.putF_3(((('Role is null: ' + [JR]::str($userInterface.getRole_0())) + ' Valid Roles: ') + $roles.toString_0()), $this, 'isRoleValid()')
                }
                return $false
            }
            $basicUserRoleArray = $roles.toArray_0()
            $size = $basicUserRoleArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $nextRole = $basicUserRoleArray[$index]
                if ($userInterface.getRole_0().getBasicUserRole_0().equals_1($nextRole)) {
                    $userInterface.validateSession_1($this.weblisketSession)
                    $this.request.removeAttribute_1([WeblisketSessionData]::REMOVABLEUSERNAME)
                    $this.request.removeAttribute_1([WeblisketSessionData]::REMOVABLEPASSWORD)
                    return $true
                }
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Role is not valid: ')
                $stringBuffer.append_1($userInterface.getRole_0().toString_0())
                $stringBuffer.append_1(' Valid Roles: ')
                $stringBuffer.append_1($roles.toString_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'isRoleValid()')
            }
            return $false
        } catch {
            $jcaughtN75977 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75977, [Exception])) {
                $e = $jcaughtN75977
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isRoleValid()', $e)
            }
            return $false
            } else {
                throw $jcaughtN75977
            }
        }
        return $null
    }
}


