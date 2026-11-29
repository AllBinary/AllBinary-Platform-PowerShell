# Generated Code Do Not Modify
# package tags

class ModifyTag : HelperTag {
    [object] $logUtil = $null

    [void] initFields_ModifyTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ModifyTag_1($tagHelperFactoryInterface_l) {
        $this.jinit_HelperTag_1($tagHelperFactoryInterface_l)
        $this.initFields_ModifyTag()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] insert_0() {
        try {
            $helperClass = [JR]::getClass($this.getHelper_0())
            $method = $helperClass.getMethod_2('insert', $null)
            $result = $method.invoke_2($this.getHelper_0(), $null)
            return $result
        } catch {
            $jcaughtN69698 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69698, [Exception])) {
                $e = $jcaughtN69698
            $error_ = 'Failed to insert'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'insert()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN69698
            }
        }
        return $null
    }
    [object] delete_0() {
        try {
            $helperClass = [JR]::getClass($this.getHelper_0())
            $method = $helperClass.getMethod_2($this.commonStrings.delete_0, $null)
            $result = $method.invoke_2($this.getHelper_0(), $null)
            return $result
        } catch {
            $jcaughtN70129 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70129, [Exception])) {
                $e = $jcaughtN70129
            $error_ = 'Failed to delete'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'delete()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70129
            }
        }
        return $null
    }
    [object] update_0() {
        try {
            $helperClass = [JR]::getClass($this.getHelper_0())
            $method = $helperClass.getMethod_2('update', $null)
            $result = $method.invoke_2($this.getHelper_0(), $null)
            return $result
        } catch {
            $jcaughtN70572 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70572, [Exception])) {
                $e = $jcaughtN70572
            $error_ = 'Failed to update'
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'update()', $e)
            }
            return $error_
            } else {
                throw $jcaughtN70572
            }
        }
        return $null
    }
    [object] doStartTag_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $request = $this.pageContext.getRequest_0()
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Command: ')
                $stringBuffer.append_1($this.getCommand_0())
                $stringBuffer.append_1(' Request URI: ')
                $stringBuffer.append_1($request.getRequestURI_0())
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.tagStrings.DO_START_TAG)
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            }
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                $this.setHelper_0()
                $commonStrings_l = [CommonStrings]::getInstance_0()
                if (($this.getCommand_0().compareTo_1($commonStrings_l.INSERT) -eq 0)) {
                    $output = $this.insert_0()
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                        $this.pageContext.getOut_0().print_1(($output + '<br />'))
                    }
                } elseif (($this.getCommand_0().compareTo_1($commonStrings_l.DELETE_6) -eq 0)) {
                    $output = $this.delete_0()
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                        $this.pageContext.getOut_0().print_1(($output + '<br />'))
                    }
                } elseif (($this.getCommand_0().compareTo_1($commonStrings_l.UPDATE) -eq 0)) {
                    $output = $this.update_0()
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAGEXTRAOUTPUT)) {
                        $this.pageContext.getOut_0().print_1(($output + '<br />'))
                    }
                }
            }
            return $this.EVAL_BODY_INCLUDE
        } catch {
            $jcaughtN71003 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71003, [LicensingException])) {
                $e = $jcaughtN71003
            [AbResponseHandler]::sendJspTagLicensingRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ModifyTag], 'SKIP_BODY')
            } elseif ([JR]::instanceOf($jcaughtN71003, [Exception])) {
                $e = $jcaughtN71003
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([ModifyTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71003
            }
        }
        return $null
    }
}


