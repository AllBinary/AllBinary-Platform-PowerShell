# Generated Code Do Not Modify
# package admin.tags

class FileAuthenticationTag : CustomTagSupport {
    [object] $logUtil = $null
    [object] $attemptsInteger = $null
    [object] $weblisketSession = $null
    [object] $request = $null
    [object] $command = $null
    [object] $userName = $null
    [object] $password = $null
    [object] $newPassword = $null
    [object] $authenticated = $null
    [object] $sessionUserName = $null
    [object] $role = $null
    [object] $timeout = $null
    [object] $roles = $null

    [void] initFields_FileAuthenticationTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_FileAuthenticationTag_0() {
        $this.jinit_CustomTagSupport_0()
        $this.initFields_FileAuthenticationTag()
        return $this
    }
    [void] setCommand_1($command_l) {
        $this.command = $command_l
    }
    [void] setUserName_1($userName_l) {
        $this.userName = $userName_l
    }
    [void] setPassword_1($value) {
        $this.password = $value
    }
    [void] setNewPassword_1($value) {
        $this.newPassword = $value
    }
    [void] setRoles_1($values) {
        $this.roles = $values
    }
    [void] makeSessionValid_2($storedRole, $userName_l) {
        $this.weblisketSession.setAuthenticated_0()
        $this.weblisketSession.setRole_1($storedRole)
        $this.weblisketSession.setUserName_1($userName_l)
        $this.request.removeAttribute_1([WeblisketSessionData]::REMOVABLEUSERNAME)
        $this.request.removeAttribute_1([WeblisketSessionData]::REMOVABLEPASSWORD)
    }
    [void] getFormData_0() {
        $this.authenticated = $this.weblisketSession.getAuthentication_0()
        $this.sessionUserName = $this.weblisketSession.getUserName_0()
        $this.role = $this.weblisketSession.getRole_0()
        $this.attemptsInteger = $this.weblisketSession.getAttempts_0()
        $this.timeout = $this.weblisketSession.getTimeout_0()
    }
    [void] nextAttempt_0() {
        if (((-not [JR]::isNull($this.attemptsInteger)) -and ($this.attemptsInteger.intValue_0() -gt 0))) {
            $this.weblisketSession.setAttempts_1([JR]::i32($this.attemptsInteger.intValue_0() + 1))
        } else {
            $this.weblisketSession.setAttempts_1(1)
        }
    }
    [object] changePassword_0() {
        try {
            $userName_l = $this.request.getParameter_1([WeblisketSessionData]::REMOVABLEUSERNAME)
            $password_l = $this.request.getParameter_1([WeblisketSessionData]::REMOVABLEPASSWORD)
            $newPassword_l = $this.request.getParameter_1([WeblisketSessionData]::REMOVABLENEWPASSWORD)
            $newReenteredPassword = $this.request.getParameter_1([WeblisketSessionData]::REMOVABLEREENTERNEWPASSWORD)
            if (($newPassword_l.compareTo_1($newReenteredPassword) -ne 0)) {
                return $false
            }
            $installerInfo = [InstallerInfo]::new().jinit_InstallerInfo_0()
            if ($installerInfo.isValid_2($userName_l, $password_l)) {
                $installerInfo.setPassword_1($newPassword_l)
                $installerInfo.write_0()
                $this.weblisketSession.setUserName_1($userName_l)
                $this.weblisketSession.setPassword_1($newPassword_l)
                return $true
            }
            return $false
        } catch {
            $jcaughtN72339 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72339, [LicensingException])) {
                $e = $jcaughtN72339
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN72339, [Exception])) {
                $e = $jcaughtN72339
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'invalidateSession()', $e)
            }
            return $false
            } else {
                throw $jcaughtN72339
            }
        }
        return $null
    }
    [object] invalidateSession_0() {
        try {
            $this.weblisketSession.clear_0()
            return [TagSupport]::EVAL_BODY_INCLUDE.intValue_0()
        } catch {
            $jcaughtN73131 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73131, [Exception])) {
                $e = $jcaughtN73131
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'invalidateSession()', $e)
            }
            return [TagSupport]::SKIP_BODY
            } else {
                throw $jcaughtN73131
            }
        }
        return $null
    }
    [object] isSessionOld_0() {
        try {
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
                    return $true.booleanValue_0()
                }
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATION)) {
                    $this.logUtil.putF_3('Role Is Not In Session', $this, 'isSessionOld()')
                }
            }
            return $this.isRarelyUsedSession_0().booleanValue_0()
        } catch {
            $jcaughtN73407 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73407, [Exception])) {
                $e = $jcaughtN73407
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isSessionOld()', $e)
            }
            return $false
            } else {
                throw $jcaughtN73407
            }
        }
        return $null
    }
    [object] isRarelyUsedSession_0() {
        if ((-not [JR]::isNull($this.role))) {
            $timeCreated = $this.weblisketSession.getCreationTime_0()
            $lastAccess = $this.weblisketSession.getLastAccessedTime_0()
            $timePassed = $this.role.getSessionInactivityTimeout_0()
            $calendar = [Calendar]::getInstance_0()
            $timeFirst = [JR]::i64($calendar.getTimeInMillis_0() - $lastAccess)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().AUTHENTICATION)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Session Is Rarely Used - Timeout: ')
                $stringBuffer.appendlong_1($lastAccess)
                $stringBuffer.append_1(' Eval: ')
                $stringBuffer.appendlong_1($timeFirst)
                $stringBuffer.append_1(' > ')
                $stringBuffer.appendlong_1($timePassed)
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
    [object] isRoleValid_0() {
        try {
            $this.makeSessionValid_2([BasicUserRoleFactory]::getInstance_0().INSTALLER, $this.userName)
            return $true.booleanValue_0()
        } catch {
            $jcaughtN75073 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75073, [Exception])) {
                $e = $jcaughtN75073
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isRoleValid()', $e)
            }
            return $false
            } else {
                throw $jcaughtN75073
            }
        }
        return $null
    }
    [object] validRole_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Trying New login<p>')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN75360 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75360, [Exception])) {
                $e = $jcaughtN75360
            $error_ = 'Failed to set valid role'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'validRole()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75360
            }
        }
        return $null
    }
    [object] invalidRole_0() {
        try {
            $this.weblisketSession.setAuthenticated_1($false)
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Sorry your username and password is invalid on this page.')
            $stringBuffer.append_1('Trying New login<p>')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN75698 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75698, [Exception])) {
                $e = $jcaughtN75698
            $error_ = 'Failed to set role invalid'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'invalidRole()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75698
            }
        }
        return $null
    }
    [object] isAuthenticationSessionValid_0() {
        try {
            if ([BooleanUtil]::getInstance_0().getFromString_1($this.authenticated)) {
                $size = $this.roles.size_0()
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $mustBeOfRole = $this.roles.get_1($index)
                    if (((-not [JR]::isNull($this.sessionUserName)) -and $this.role.equals_1($mustBeOfRole))) {
                        return $true.booleanValue_0()
                    }
                }
                return $false.booleanValue_0()
            }
            return $false.booleanValue_0()
        } catch {
            $jcaughtN76089 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76089, [Exception])) {
                $e = $jcaughtN76089
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isAuthenticationSessionValid()', $e)
            }
            return $false
            } else {
                throw $jcaughtN76089
            }
        }
        return $null
    }
    [object] processIfNewLogin_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.putF_3(((('Starting for User: ' + $this.userName) + ' Attempt: ') + [JR]::str($this.weblisketSession.getAttempts_0())), $this, 'processIfNewLogin()')
            }
            if (((((-not [JR]::isNull($this.userName)) -and ($this.userName.compareTo_1([StringUtil]::getInstance_0().EMPTY_STRING) -ne 0)) -and (-not [JR]::isNull($this.password))) -and ($this.password.compareTo_1([StringUtil]::getInstance_0().EMPTY_STRING) -ne 0))) {
                $login = $null
                $installerInfo = [InstallerInfo]::new().jinit_InstallerInfo_0()
                if ($installerInfo.isValid_2($this.userName, $this.password)) {
                    $login = [GLOBALS2]::LOGINSUCCESS
                } else {
                    $login = [GLOBALS2]::LOGINFAILED
                }
                if (($login.compareTo_1([GLOBALS2]::LOGINSUCCESS) -eq 0)) {
                    $this.weblisketSession.setAttempts_1(0)
                    return $true.booleanValue_0()
                }
                $this.nextAttempt_0()
                return $false.booleanValue_0()
            }
            $this.nextAttempt_0()
            return $false.booleanValue_0()
        } catch {
            $jcaughtN76696 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76696, [Exception])) {
                $e = $jcaughtN76696
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'processIfNewLogin()', $e)
            }
            return $false
            } else {
                throw $jcaughtN76696
            }
        }
        return $null
    }
    [object] processInvalidation_0() {
        try {
            if ([BooleanUtil]::getInstance_0().getFromString_1($this.timeout)) {
                $this.invalidateSession_0()
                return $true.booleanValue_0()
            }
            if ($true) {
                $this.weblisketSession.setTimeout_1([BooleanFactory]::getInstance_0().TRUE_STRING)
                return $false.booleanValue_0()
            }
        } catch {
            $jcaughtN77640 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77640, [Exception])) {
                $e = $jcaughtN77640
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isSetToInvalidate()', $e)
            }
            return $false
            } else {
                throw $jcaughtN77640
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            $stringUtil = [StringUtil]::getInstance_0()
            $this.request = $this.pageContext.getRequest_0()
            $this.weblisketSession = [BasicWeblisketSession]::new().jinit_BasicWeblisketSession_1($this.pageContext)
            $this.getFormData_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3('Started', $this, $this.tagStrings.DO_START_TAG)
            }
            if ((-not [JR]::isNull($this.command))) {
                if (($this.command.compareTo_1([GLOBALS2]::CHANGEPASSWORD) -eq 0)) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                        $this.logUtil.putF_3('Change Password', $this, $this.tagStrings.DO_START_TAG)
                    }
                    if ((-not $this.changePassword_0())) {
                        $this.pageContext.getOut_0().print_1('Password Change Attempt Failed.<p>')
                        return [JR]::getStatic([FileAuthenticationTag], 'EVAL_BODY_INCLUDE')
                    } else {
                        $this.pageContext.getOut_0().print_1('Password Changed Successfully.<p>')
                        return [JR]::getStatic([FileAuthenticationTag], 'SKIP_BODY')
                    }
                } elseif (($this.command.compareTo_1([WeblisketSessionData]::INVALIDATESESSION) -eq 0)) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                        $this.logUtil.putF_3('INVALIDATESESSION', $this, $this.tagStrings.DO_START_TAG)
                    }
                    return $this.invalidateSession_0()
                } else {
                    if ($this.isSessionOld_0()) {
                        if ($this.processInvalidation_0()) {
                            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                                $this.logUtil.putF_3('Processing Invalidation', $this, $this.tagStrings.DO_START_TAG)
                            }
                            $this.pageContext.getOut_0().print_1('Please login again.<p>')
                            if (($this.command.compareTo_1([GLOBALS2]::PROCESSBODYIFAUTHENTICATED) -eq 0)) {
                                return [TagSupport]::SKIP_BODY
                            } else {
                                return [TagSupport]::EVAL_BODY_INCLUDE
                            }
                        } else {
                            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                                $this.logUtil.putF_3('Preparing session for invalidation', $this, $this.tagStrings.DO_START_TAG)
                            }
                            if (($this.command.compareTo_1([GLOBALS2]::PROCESSBODYIFAUTHENTICATED) -eq 0)) {
                                return [TagSupport]::SKIP_BODY
                            } else {
                                return [TagSupport]::EVAL_BODY_INCLUDE
                            }
                        }
                    }
                    if ((((((([JR]::isNull($this.userName)) -or ($this.userName.compareTo_1($stringUtil.EMPTY_STRING) -eq 0))) -and ((([JR]::isNull($this.password)) -or ($this.password.compareTo_1($stringUtil.EMPTY_STRING) -eq 0)))) -and (-not [JR]::isNull($this.roles))) -and $this.isAuthenticationSessionValid_0())) {
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                            $this.logUtil.putF_3('Authenticated session is valid', $this, $this.tagStrings.DO_START_TAG)
                        }
                        if (($this.command.compareTo_1([GLOBALS2]::PROCESSBODYIFAUTHENTICATED) -eq 0)) {
                            return [TagSupport]::EVAL_BODY_INCLUDE
                        } else {
                            return [TagSupport]::SKIP_BODY
                        }
                    }
                    if ((((-not [JR]::isNull($this.userName)) -and (-not [JR]::isNull($this.password))) -and $this.processIfNewLogin_0())) {
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                            $this.logUtil.putF_3('Processing new login.', $this, $this.tagStrings.DO_START_TAG)
                        }
                        if ($this.isRoleValid_0()) {
                            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                                $this.logUtil.putF_3('Role is valid - Processing new login', $this, $this.tagStrings.DO_START_TAG)
                            }
                            $this.pageContext.getOut_0().print_1($this.validRole_0())
                            if (($this.command.compareTo_1([GLOBALS2]::PROCESSBODYIFAUTHENTICATED) -eq 0)) {
                                return [JR]::getStatic([FileAuthenticationTag], 'EVAL_BODY_INCLUDE')
                            } else {
                                return [JR]::getStatic([FileAuthenticationTag], 'SKIP_BODY')
                            }
                        } else {
                            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                                $this.logUtil.putF_3('Role is not valid - Processing new login', $this, $this.tagStrings.DO_START_TAG)
                            }
                            $this.pageContext.getOut_0().print_1($this.invalidRole_0())
                            if (($this.command.compareTo_1([GLOBALS2]::PROCESSBODYIFAUTHENTICATED) -eq 0)) {
                                return [JR]::getStatic([FileAuthenticationTag], 'SKIP_BODY')
                            } else {
                                return [JR]::getStatic([FileAuthenticationTag], 'EVAL_BODY_INCLUDE')
                            }
                        }
                    } else {
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                            $this.logUtil.putF_3('Invalid Login', $this, $this.tagStrings.DO_START_TAG)
                        }
                        if (((((-not [JR]::isNull($this.userName)) -and ($this.userName.compareTo_1([StringUtil]::getInstance_0().EMPTY_STRING) -ne 0)) -and (-not [JR]::isNull($this.password))) -and ($this.password.compareTo_1([StringUtil]::getInstance_0().EMPTY_STRING) -ne 0))) {
                            $this.pageContext.getOut_0().print_1('Sorry your username and/or password is invalid.<p>')
                        }
                    }
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                        $stringBuffer.append_1('Major authentication error - userName: ')
                        $stringBuffer.append_1($this.userName)
                        $stringBuffer.append_1(' Password: ')
                        $stringBuffer.append_1($this.password)
                        $stringBuffer.append_1(' Command: ')
                        $stringBuffer.append_1($this.command)
                        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.tagStrings.DO_START_TAG)
                    }
                    if (($this.command.compareTo_1([GLOBALS2]::PROCESSBODYIFAUTHENTICATED) -eq 0)) {
                        return [TagSupport]::SKIP_BODY
                    } else {
                        return [TagSupport]::EVAL_BODY_INCLUDE
                    }
                }
            }
            return [JR]::getStatic([FileAuthenticationTag], 'SKIP_BODY')
        } catch {
            $jcaughtN78030 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78030, [LicensingException])) {
                $e = $jcaughtN78030
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([FileAuthenticationTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN78030, [Exception])) {
                $e = $jcaughtN78030
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([FileAuthenticationTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN78030
            }
        }
        return $null
    }
}


