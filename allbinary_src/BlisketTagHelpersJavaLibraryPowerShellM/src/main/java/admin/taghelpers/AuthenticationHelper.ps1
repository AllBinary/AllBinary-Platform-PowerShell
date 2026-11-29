# Generated Code Do Not Modify
# package admin.taghelpers

class AuthenticationHelper : TagHelper {
    [object] $logUtil = $null
    [object] $weblisketSession = $null
    [object] $authenticated = $null
    [object] $sessionUserName = $null
    [object] $role = $null
    [object] $timeout = $null
    [object] $attemptsInteger = $null

    [void] initFields_AuthenticationHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AuthenticationHelper_2([object]$hashMap, [object]$pageContext) {
        $this.jinit_AuthenticationHelper_2($hashMap, $pageContext.getRequest_0())
        return $this
    }
    [object] jinit_AuthenticationHelper_2([object]$hashMap, [object]$httpServletRequest) {
        $this.jinit_TagHelper_0()
        $this.initFields_AuthenticationHelper()
        $this.weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $httpServletRequest)
        $this.getFormData_0()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATION)) {
            $this.logUtil.putF_3($this.outputSessionInfo_0(), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [void] getFormData_0() {
        $this.authenticated = $this.weblisketSession.getAuthentication_0()
        $this.sessionUserName = $this.weblisketSession.getUserName_0()
        $this.role = $this.weblisketSession.getRole_0()
        $this.attemptsInteger = $this.weblisketSession.getAttempts_0()
        $this.timeout = $this.weblisketSession.getTimeout_0()
    }
    [object] invalidateSession_0() {
        try {
            $this.weblisketSession.clear_0()
            return [TagSupport]::EVAL_BODY_INCLUDE
        } catch {
            $jcaughtN73276 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73276, [Exception])) {
                $e = $jcaughtN73276
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATIONERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'invalidateSession()', $e)
            }
            return $null
            } else {
                throw $jcaughtN73276
            }
        }
        return $null
    }
    [object] isSessionOld_0() {
        if ((-not [JR]::isNull($this.role))) {
            $timeCreated = $this.weblisketSession.getCreationTime_0()
            $sessionTimout = $this.role.getSessionTimeout_0()
            $calendar = [Calendar]::getInstance_0()
            $timeFirst = [JR]::i64($calendar.getTimeInMillis_0() - $sessionTimout)
            if (($timeFirst -gt $timeCreated)) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATION)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('Session Is Old - Timeout: ')
                    $stringBuffer.appendlong_1($sessionTimout)
                    $stringBuffer.append_1(' Eval: ')
                    $stringBuffer.appendlong_1($timeFirst)
                    $stringBuffer.append_1(' > ')
                    $stringBuffer.appendlong_1($timeCreated)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'isSessionOld()')
                }
                return $true
            }
        } else {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATION)) {
                $this.logUtil.putF_3('Role Is Not In Session', $this, 'isSessionOld()')
            }
        }
        return $this.isRarelyUsedSession_0()
        return $null
    }
    [object] isRarelyUsedSession_0() {
        if ((-not [JR]::isNull($this.role))) {
            $timeCreated = $this.weblisketSession.getCreationTime_0()
            $lastAccess = $this.weblisketSession.getLastAccessedTime_0()
            $inactivityAllowed = $this.role.getSessionInactivityTimeout_0()
            $calendar = [Calendar]::getInstance_0()
            $timeFirst = [JR]::i64($calendar.getTimeInMillis_0() - $lastAccess)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATION)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Session Is Rarely Used - Timeout: ')
                $stringBuffer.appendlong_1($lastAccess)
                $stringBuffer.append_1(' Eval: ')
                $stringBuffer.appendlong_1($timeFirst)
                $stringBuffer.append_1(' > ')
                $stringBuffer.appendlong_1($inactivityAllowed)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'isRarelyUsedSession()')
            }
        } else {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATION)) {
                $this.logUtil.putF_3('Role Is Not In Session', $this, 'isRarelyUsedSession()')
            }
        }
        return $false
        return $null
    }
    [object] validRole_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Trying New login<p/>')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN75021 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75021, [Exception])) {
                $e = $jcaughtN75021
            $error_ = 'Failed to set valid role'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATIONERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'validRole()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75021
            }
        }
        return $null
    }
    [object] invalidRole_0() {
        try {
            $this.weblisketSession.setAuthenticated_1($false)
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Sorry your username and password is invalid on this page. ')
            $stringBuffer.append_1('Trying New login<p/>')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN75348 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75348, [Exception])) {
                $e = $jcaughtN75348
            $error_ = 'Failed to set role invalid'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATIONERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'invalidRole()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75348
            }
        }
        return $null
    }
    [object] isAuthenticated_0() {
        if ([BooleanUtil]::getInstance_0().getFromString_1($this.authenticated)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isAuthenticationSessionValid_1($roles) {
        try {
            if ((-not [JR]::isNull($this.role))) {
                if ($this.isAuthenticated_0()) {
                    if ((-not [JR]::isNull($this.sessionUserName))) {
                        $basicUserRole = $this.role.getBasicUserRole_0()
                        $basicUserRoleArray = $roles.toArray_0()
                        $size = $basicUserRoleArray.Length
                        $index = 0
                        for (; ($index -lt $size); $index++) {
                            $mustBeOfRole = $basicUserRoleArray[$index]
                            if ($basicUserRole.equals_1($mustBeOfRole)) {
                                if ($basicUserRole.equals_1([UserRoleFactory]::getInstance_0().CUSTOMER)) {
                                    $userEntityInterface = [UserEntityFactory]::getInstance_0()
                                    $userInterface = $userEntityInterface.getUser_1($this.sessionUserName)
                                    if ((-not $userInterface.isSessionValid_0().booleanValue_0())) {
                                        return $false
                                    }
                                }
                                return $true
                            }
                        }
                    }
                    return $false
                }
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATION)) {
                    $this.logUtil.putF_3('Role Is Not In Session', $this, 'isAuthenticationSessionValid()')
                }
            }
            return $false
        } catch {
            $jcaughtN75837 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75837, [Exception])) {
                $e = $jcaughtN75837
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATIONERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isAuthenticatedSessionValid()', $e)
            }
            return $false
            } else {
                throw $jcaughtN75837
            }
        }
        return $null
    }
    [void] nextAttempt_0() {
        if (((-not [JR]::isNull($this.attemptsInteger)) -and ($this.attemptsInteger.intValue_0() -gt 0))) {
            $this.weblisketSession.setAttempts_1([JR]::i32($this.attemptsInteger.intValue_0() + 1))
        } else {
            $this.weblisketSession.setAttempts_1(1)
        }
    }
    [object] processIfNewLogin_2($userName, $password) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATIONERROR)) {
                $this.logUtil.putF_3(('Starting: ' + $userName), $this, 'processIfNewLogin()')
            }
            if (((((-not [JR]::isNull($userName)) -and ($userName.compareTo_1([StringUtil]::getInstance_0().EMPTY_STRING) -ne 0)) -and (-not [JR]::isNull($password))) -and ($password.compareTo_1([StringUtil]::getInstance_0().EMPTY_STRING) -ne 0))) {
                $login = $null
                $userEntityInterface = [UserEntityFactory]::getInstance_0()
                $login = $userEntityInterface.login_2($userName, $password)
                if (($login.compareTo_1([GLOBALS2]::LOGINSUCCESS) -eq 0)) {
                    $userInterface = $userEntityInterface.getUser_1($userName)
                    if ($userInterface.isSessionValid_0().booleanValue_0()) {
                        $this.weblisketSession.setAttempts_1(0)
                        return $true
                    }
                }
                $this.nextAttempt_0()
                return $false
            }
            $this.nextAttempt_0()
            return $false
        } catch {
            $jcaughtN77064 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77064, [Exception])) {
                $e = $jcaughtN77064
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATIONERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'processIfNewLogin()', $e)
            }
            return $false
            } else {
                throw $jcaughtN77064
            }
        }
        return $null
    }
    [object] processInvalidation_0() {
        try {
            if ([BooleanUtil]::getInstance_0().getFromString_1($this.timeout)) {
                $this.invalidateSession_0()
                return $true
            }
            if ($true) {
                $this.weblisketSession.setTimeout_1([BooleanFactory]::getInstance_0().TRUE_STRING)
                return $false
            }
        } catch {
            $jcaughtN77998 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77998, [Exception])) {
                $e = $jcaughtN77998
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATIONERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'processInvalidation()', $e)
            }
            return $false
            } else {
                throw $jcaughtN77998
            }
        }
        return $null
    }
    [object] outputSessionInfo_0() {
        try {
            $calendar = [Calendar]::getInstance_0()
            $timeCreated = $this.weblisketSession.getCreationTime_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $lastAccess = $this.weblisketSession.getLastAccessedTime_0()
            $stringBuffer.append_1((('Time Since Last Access: ' + [JR]::str(([JR]::i64($calendar.getTimeInMillis_0() - $lastAccess)))) + "<br/>`n"))
            if ((-not [JR]::isNull($this.role))) {
                $stringBuffer.append_1('Auth: ')
                $stringBuffer.append_1($this.authenticated)
                $stringBuffer.append_1(' UserName: ')
                $stringBuffer.append_1($this.sessionUserName)
                $stringBuffer.append_1(' Role: ')
                $stringBuffer.append_1($this.role.toString_0())
                $stringBuffer.append_1("<br/>`n")
                $stringBuffer.append_1('Time Left: ')
                $stringBuffer.appendlong_1(([JR]::i64($this.role.getSessionTimeout_0() - ([JR]::i64($calendar.getTimeInMillis_0() - $timeCreated)))))
                $stringBuffer.append_1("<br/>`n")
                $stringBuffer.append_1('Inactivity Time Allowed: ')
                $stringBuffer.appendlong_1($this.role.getSessionTimeout_0())
                $stringBuffer.append_1("<br/>`n")
                $stringBuffer.append_1('Inactivity Time Allowed: ')
                $stringBuffer.appendlong_1($this.role.getSessionInactivityTimeout_0())
                $stringBuffer.append_1("<br/>`n")
            } else {
                $stringBuffer.append_1("Role Is Not Set<br/>`n")
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN78373 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78373, [Exception])) {
                $e = $jcaughtN78373
            return 'Error'
            } else {
                throw $jcaughtN78373
            }
        }
        return $null
    }
    [object] getRole_0() {
        return $this.role
        return $null
    }
}


