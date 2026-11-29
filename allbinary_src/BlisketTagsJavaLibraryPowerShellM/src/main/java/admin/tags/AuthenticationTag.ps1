# Generated Code Do Not Modify
# package admin.tags

class AuthenticationTag : CustomTagSupport {
    [object] $logUtil = $null
    [object] $command = $null
    [object] $userName = $null
    [object] $password = $null
    [object] $newPassword = $null
    [object] $roles = $null
    [object] $propertiesHashMap = $null

    [void] initFields_AuthenticationTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AuthenticationTag_0() {
        $this.jinit_CustomTagSupport_0()
        $this.initFields_AuthenticationTag()
        $stringUtil = [StringUtil]::getInstance_0()
        $this.userName = $stringUtil.EMPTY_STRING
        $this.password = $stringUtil.EMPTY_STRING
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
    [object] changePassword_0() {
        try {
            $anyType = [AuthenticationRequestHelperFactory]::new().jinit_AuthenticationRequestHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('changePassword', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result.booleanValue_0()
        } catch {
            $jcaughtN72226 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72226, [LicensingException])) {
                $e = $jcaughtN72226
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN72226, [Exception])) {
                $e = $jcaughtN72226
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'changePassword()', $e)
            }
            return $false
            } else {
                throw $jcaughtN72226
            }
        }
        return $null
    }
    [object] newPassword_0() {
        try {
            $anyType = [AuthenticationRequestHelperFactory]::new().jinit_AuthenticationRequestHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('newPassword', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result.booleanValue_0()
        } catch {
            $jcaughtN72732 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72732, [LicensingException])) {
                $e = $jcaughtN72732
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN72732, [Exception])) {
                $e = $jcaughtN72732
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'newPassword()', $e)
            }
            return $false
            } else {
                throw $jcaughtN72732
            }
        }
        return $null
    }
    [object] invalidateSession_0() {
        try {
            $anyType = [AuthenticationHelperFactory]::new().jinit_AuthenticationHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('invalidateSession', $null)
            $resultInteger = $method.invoke_2($anyType, $null)
            return $resultInteger.intValue_0()
        } catch {
            $jcaughtN73238 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73238, [LicensingException])) {
                $e = $jcaughtN73238
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN73238, [Exception])) {
                $e = $jcaughtN73238
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'invalidateSession()', $e)
            }
            return [TagSupport]::SKIP_BODY
            } else {
                throw $jcaughtN73238
            }
        }
        return $null
    }
    [object] isSessionOld_0() {
        try {
            $anyType = [AuthenticationHelperFactory]::new().jinit_AuthenticationHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $method = $helperClass.getMethod_2('isSessionOld', $null)
            $resultBoolean = $method.invoke_2($anyType, $null)
            return $resultBoolean.booleanValue_0()
        } catch {
            $jcaughtN73756 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73756, [LicensingException])) {
                $e = $jcaughtN73756
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN73756, [Exception])) {
                $e = $jcaughtN73756
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isSessionOld()', $e)
            }
            return $false
            } else {
                throw $jcaughtN73756
            }
        }
        return $null
    }
    [object] isRoleValid_0() {
        try {
            $anyType = [AuthenticationRequestHelperFactory]::new().jinit_AuthenticationRequestHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $methodParams = [object[]]@([JR]::getClass($this.userName), [JR]::getClass($this.password), [JR]::getClass($this.roles))
            $method = $addressHelperClass.getMethod_2('isRoleValid', $methodParams)
            $methodArgs = [object[]]@($this.userName, $this.password, $this.roles)
            $resultBoolean = $method.invoke_2($anyType, $methodArgs)
            return $resultBoolean.booleanValue_0()
        } catch {
            $jcaughtN74262 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74262, [LicensingException])) {
                $e = $jcaughtN74262
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN74262, [Exception])) {
                $e = $jcaughtN74262
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isRoleValid()', $e)
            }
            return $false
            } else {
                throw $jcaughtN74262
            }
        }
        return $null
    }
    [object] validRole_0() {
        try {
            $anyType = [AuthenticationHelperFactory]::new().jinit_AuthenticationHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('validRole', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN74946 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74946, [LicensingException])) {
                $e = $jcaughtN74946
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN74946, [Exception])) {
                $e = $jcaughtN74946
            $error_ = 'Failed to set valid role'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'validRole()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74946
            }
        }
        return $null
    }
    [object] invalidRole_0() {
        try {
            $anyType = [AuthenticationHelperFactory]::new().jinit_AuthenticationHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('invalidRole', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN75483 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75483, [LicensingException])) {
                $e = $jcaughtN75483
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN75483, [Exception])) {
                $e = $jcaughtN75483
            $error_ = 'Failed to set role invalid'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'invalidRole()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN75483
            }
        }
        return $null
    }
    [object] isAuthenticationSessionValid_0() {
        try {
            $anyType = [AuthenticationHelperFactory]::new().jinit_AuthenticationHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $methodParams = [object[]]@(,([JR]::getClass($this.roles)))
            $method = $addressHelperClass.getMethod_2('isAuthenticationSessionValid', $methodParams)
            $methodArgs = [object[]]@(,($this.roles))
            $resultBoolean = $method.invoke_2($anyType, $methodArgs)
            return $resultBoolean.booleanValue_0()
        } catch {
            $jcaughtN76020 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76020, [LicensingException])) {
                $e = $jcaughtN76020
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN76020, [Exception])) {
                $e = $jcaughtN76020
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isAuthenticationSessionValid()', $e)
            }
            return $false
            } else {
                throw $jcaughtN76020
            }
        }
        return $null
    }
    [object] processIfNewLogin_0() {
        try {
            $anyType = [AuthenticationHelperFactory]::new().jinit_AuthenticationHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $helperClass = [JR]::getClass($anyType)
            $methodParams = [object[]]@([JR]::getClass($this.userName), [JR]::getClass($this.password))
            $method = $helperClass.getMethod_2('processIfNewLogin', $methodParams)
            $methodArgs = [object[]]@($this.userName, $this.password)
            $resultBoolean = $method.invoke_2($anyType, $methodArgs)
            return $resultBoolean.booleanValue_0()
        } catch {
            $jcaughtN76644 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76644, [LicensingException])) {
                $e = $jcaughtN76644
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN76644, [Exception])) {
                $e = $jcaughtN76644
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'processIfNewLogin()', $e)
            }
            return $false
            } else {
                throw $jcaughtN76644
            }
        }
        return $null
    }
    [object] processInvalidation_0() {
        try {
            $anyType = [AuthenticationHelperFactory]::new().jinit_AuthenticationHelperFactory_0().getInstance_2($this.propertiesHashMap, $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('processInvalidation', $null)
            $resultBoolean = $method.invoke_2($anyType, $null)
            return $resultBoolean.booleanValue_0()
        } catch {
            $jcaughtN77298 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77298, [LicensingException])) {
                $e = $jcaughtN77298
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN77298, [Exception])) {
                $e = $jcaughtN77298
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'isSetToInvalidate()', $e)
            }
            return $false
            } else {
                throw $jcaughtN77298
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            $stringUtil = [StringUtil]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $request = $this.pageContext.getRequest_0()
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1(' Request URI: ')
                $stringBuffer.append_1($request.getRequestURI_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.tagStrings.DO_START_TAG)
            }
            if ((-not [JR]::isNull($this.command))) {
                $this.propertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
                if (($this.command.compareTo_1([GLOBALS2]::NEWPASSWORD) -eq 0)) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                        $this.logUtil.putF_3('New Password', $this, $this.tagStrings.DO_START_TAG)
                    }
                    if ((-not $this.newPassword_0())) {
                        $this.pageContext.getOut_0().print_1('New Password Request Failed.<p/>')
                        return [JR]::getStatic([AuthenticationTag], 'EVAL_BODY_INCLUDE')
                    } else {
                        $this.pageContext.getOut_0().print_1('New Password Was Sent.<p/>')
                        return [JR]::getStatic([AuthenticationTag], 'SKIP_BODY')
                    }
                } elseif (($this.command.compareTo_1([GLOBALS2]::CHANGEPASSWORD) -eq 0)) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                        $this.logUtil.putF_3('Change Password', $this, $this.tagStrings.DO_START_TAG)
                    }
                    if ((-not $this.changePassword_0())) {
                        $this.pageContext.getOut_0().print_1('Password Change Attempt Failed.<p/>')
                        return [JR]::getStatic([AuthenticationTag], 'EVAL_BODY_INCLUDE')
                    } else {
                        $this.pageContext.getOut_0().print_1('Password Changed Successfully.<p/>')
                        return [JR]::getStatic([AuthenticationTag], 'SKIP_BODY')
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
                                return [JR]::getStatic([AuthenticationTag], 'EVAL_BODY_INCLUDE')
                            } else {
                                return [JR]::getStatic([AuthenticationTag], 'SKIP_BODY')
                            }
                        } else {
                            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                                $this.logUtil.putF_3('Role is not valid - Processing new login', $this, $this.tagStrings.DO_START_TAG)
                            }
                            $this.pageContext.getOut_0().print_1($this.invalidRole_0())
                            if (($this.command.compareTo_1([GLOBALS2]::PROCESSBODYIFAUTHENTICATED) -eq 0)) {
                                return [JR]::getStatic([AuthenticationTag], 'SKIP_BODY')
                            } else {
                                return [JR]::getStatic([AuthenticationTag], 'EVAL_BODY_INCLUDE')
                            }
                        }
                    } else {
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                            $this.logUtil.putF_3('Invalid Login', $this, $this.tagStrings.DO_START_TAG)
                        }
                        if (((((-not [JR]::isNull($this.userName)) -and ($this.userName.compareTo_1($stringUtil.EMPTY_STRING) -ne 0)) -and (-not [JR]::isNull($this.password))) -and ($this.password.compareTo_1($stringUtil.EMPTY_STRING) -ne 0))) {
                            $this.pageContext.getOut_0().print_1('Sorry your username and/or password is invalid.<p/>')
                        }
                    }
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Major authentication error - userName: ').append_1($this.userName).append_1(' Password: ').append_1($this.password).append_1(' Command: ').append_1($this.command).toString_0(), $this, $this.tagStrings.DO_START_TAG)
                    }
                    if (($this.command.compareTo_1([GLOBALS2]::PROCESSBODYIFAUTHENTICATED) -eq 0)) {
                        return [TagSupport]::SKIP_BODY
                    } else {
                        return [TagSupport]::EVAL_BODY_INCLUDE
                    }
                }
            }
            return [JR]::getStatic([AuthenticationTag], 'SKIP_BODY')
        } catch {
            $jcaughtN77804 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77804, [LicensingException])) {
                $e = $jcaughtN77804
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([AuthenticationTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN77804, [Exception])) {
                $e = $jcaughtN77804
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([AuthenticationTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN77804
            }
        }
        return $null
    }
}


