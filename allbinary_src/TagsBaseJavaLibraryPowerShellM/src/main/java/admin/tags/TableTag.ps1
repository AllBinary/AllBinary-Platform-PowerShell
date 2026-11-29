# Generated Code Do Not Modify
# package admin.tags

class TableTag : PropertiesTag {
    [object] $logUtil = $null
    [object] $enabled = $null
    [object] $tagHelperFactoryInterface = $null
    [object] $tagRequestHelperFactoryInterface = $null
    [object] $requestObject = $null
    [object] $current = $null
    [object] $total = $null

    [void] initFields_TableTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TableTag_0() {
        $this.jinit_PropertiesTag_0()
        $this.initFields_TableTag()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [void] setIsSelected_1($enabled_l) {
        $this.enabled = $enabled_l
    }
    [object] isEnabled_0() {
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($this.enabled))) {
            if (([BooleanUtil]::getInstance_0().getFromString_1($this.enabled) -or ($this.enabled.compareTo_1('on') -eq 0))) {
                return $true
            }
        }
        return $false
        return $null
    }
    [void] setTagHelperFactory_1($tagHelperFactoryInterface_l) {
        $this.tagHelperFactoryInterface = $tagHelperFactoryInterface_l
    }
    [object] getTagHelperFactoryInterface_0() {
        return $this.tagHelperFactoryInterface
        return $null
    }
    [void] setTagRequestHelperFactory_1($tagHelperFactoryInterface_l) {
        $this.tagRequestHelperFactoryInterface = $tagHelperFactoryInterface_l
    }
    [object] getTagRequestHelperFactoryInterface_0() {
        return $this.tagRequestHelperFactoryInterface
        return $null
    }
    [void] setCurrent_1($current_l) {
        $this.current = $current_l
    }
    [object] getCurrent_0() {
        return $this.current
        return $null
    }
    [void] setTotal_1($total_l) {
        $this.total = $total_l
    }
    [object] getTotal_0() {
        return $this.total
        return $null
    }
    [object] drop_0() {
        try {
            $anyType = $this.getTagHelperFactoryInterface_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('drop', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN71753 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71753, [Exception])) {
                $e = $jcaughtN71753
            $error_ = 'Failed to drop table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.DROP, $e)
            }
            return $error_
            } else {
                throw $jcaughtN71753
            }
        }
        return $null
    }
    [object] create_0() {
        try {
            $anyType = $this.getTagHelperFactoryInterface_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('create', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN72268 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72268, [Exception])) {
                $e = $jcaughtN72268
            $error_ = 'Failed to create table'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'create()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72268
            }
        }
        return $null
    }
    [object] restore_0() {
        try {
            $anyType = $this.getTagHelperFactoryInterface_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('restore', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN72768 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72768, [Exception])) {
                $e = $jcaughtN72768
            $error_ = 'Failed to restore backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'restore()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN72768
            }
        }
        return $null
    }
    [object] backup_0() {
        try {
            $anyType = $this.getTagHelperFactoryInterface_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
            $addressHelperClass = [JR]::getClass($anyType)
            $method = $addressHelperClass.getMethod_2('backup', $null)
            $result = $method.invoke_2($anyType, $null)
            return $result
        } catch {
            $jcaughtN73268 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73268, [Exception])) {
                $e = $jcaughtN73268
            $error_ = 'Failed to make backup'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'backup()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73268
            }
        }
        return $null
    }
    [object] insert_0() {
        try {
            $helperClass = [JR]::getClass($this.requestObject)
            $method = $helperClass.getMethod_2('insert', $null)
            $result = $method.invoke_2($this.requestObject, $null)
            return $result
        } catch {
            $jcaughtN73768 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73768, [Exception])) {
                $e = $jcaughtN73768
            $error_ = 'Failed to insert'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'insert()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN73768
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            $helperClass = [JR]::getClass($this.requestObject)
            $method = $helperClass.getMethod_2($this.commonStrings.delete, $null)
            $result = $method.invoke_2($this.requestObject, $null)
            return $result
        } catch {
            $jcaughtN74199 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74199, [Exception])) {
                $e = $jcaughtN74199
            $error_ = 'Failed to delete'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74199
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $helperClass = [JR]::getClass($this.requestObject)
            $method = $helperClass.getMethod_2('update', $null)
            $result = $method.invoke_2($this.requestObject, $null)
            return $result
        } catch {
            $jcaughtN74642 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74642, [Exception])) {
                $e = $jcaughtN74642
            $error_ = 'Failed to update'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN74642
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $request = $this.pageContext.getRequest_0()
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('TableTag Helper: ')
                $stringBuffer.append_1([JR]::getClass($this.getTagHelperFactoryInterface_0()).getName_0())
                $stringBuffer.append_1(' Request URI: ')
                $stringBuffer.append_1($request.getRequestURI_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.tagStrings.DO_START_TAG)
            }
            if ((-not [JR]::isNull($this.getTagRequestHelperFactoryInterface_0()))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                    $this.logUtil.putF_3(('TableTag RequestHelper: ' + [JR]::getClass($this.getTagRequestHelperFactoryInterface_0()).getName_0()), $this, $this.tagStrings.DO_START_TAG)
                }
            } else {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                    $this.logUtil.putF_3('TableTag RequestHelper: null', $this, $this.tagStrings.DO_START_TAG)
                }
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3(('TableTag this.getCommand(): ' + [JR]::str($this.getCommand_0())), $this, $this.tagStrings.DO_START_TAG)
            }
            if ($this.isEnabled_0()) {
                if ((-not [JR]::isNull($this.getCommand_0()))) {
                    if (((((($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0) -or ($this.getCommand_0().compareTo_1([SqlStrings]::getInstance_0().INSERT_INTO) -eq 0)) -or ($this.getCommand_0().compareTo_1($this.commonStrings.DELETE) -eq 0)) -or ($this.getCommand_0().compareTo_1($this.commonStrings.UPDATE) -eq 0)) -or ($this.getCommand_0().compareTo_1([SqlStrings]::getInstance_0().UPDATE) -eq 0))) {
                        $this.requestObject = $this.getTagRequestHelperFactoryInterface_0().getInstance_2($this.getPropertiesHashMap_0(), $this.pageContext)
                    }
                    if ((($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0) -or ($this.getCommand_0().compareTo_1([SqlStrings]::getInstance_0().INSERT_INTO) -eq 0))) {
                        $this.insert_0()
                    } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DELETE) -eq 0)) {
                        $this.delete_0()
                    } elseif ((($this.getCommand_0().compareTo_1($this.commonStrings.UPDATE) -eq 0) -or ($this.getCommand_0().compareTo_1([SqlStrings]::getInstance_0().UPDATE) -eq 0))) {
                        $this.update_0()
                    }
                    if (($this.getCommand_0().compareTo_1([GLOBALS2]::BACKUP) -eq 0)) {
                        $output = $this.backup_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1(($output + '<br />'))
                        }
                        return [JR]::getStatic([TableTag], 'SKIP_BODY')
                    } elseif (($this.getCommand_0().compareTo_1([GLOBALS2]::RESTORE) -eq 0)) {
                        $this.getPropertiesHashMap_0().put_2('current', $this.getCurrent_0())
                        $this.getPropertiesHashMap_0().put_2('total', $this.getTotal_0())
                        $output = $this.restore_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1(($output + '<br />'))
                        }
                        return [JR]::getStatic([TableTag], 'SKIP_BODY')
                    } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DROP) -eq 0)) {
                        $output = $this.drop_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1(($output + '<br />'))
                        }
                        return [JR]::getStatic([TableTag], 'SKIP_BODY')
                    } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.CREATE) -eq 0)) {
                        $output = $this.create_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1(($output + '<br />'))
                        }
                        return [JR]::getStatic([TableTag], 'SKIP_BODY')
                    } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.INSERT) -eq 0)) {
                        $output = $this.insert_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1(($output + '<br />'))
                        }
                    } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.DELETE) -eq 0)) {
                        $output = $this.delete_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1(($output + '<br />'))
                        }
                    } elseif (($this.getCommand_0().compareTo_1($this.commonStrings.UPDATE) -eq 0)) {
                        $output = $this.update_0()
                        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                            $this.pageContext.getOut_0().print_1(($output + '<br />'))
                        }
                    }
                }
            }
            return [JR]::getStatic([TableTag], 'EVAL_BODY_INCLUDE')
        } catch {
            $jcaughtN75077 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75077, [LicensingException])) {
                $e = $jcaughtN75077
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([TableTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN75077, [Exception])) {
                $e = $jcaughtN75077
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([TableTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN75077
            }
        }
        return $null
    }
}


