# Generated Code Do Not Modify
# package tags.admin

class DateRangeOrderHistoryTag : StoreValidationTransformTag {
    [object] $logUtil = $null
    [object] $status = $null

    [void] initFields_DateRangeOrderHistoryTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_DateRangeOrderHistoryTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_DateRangeOrderHistoryTag()
        return $this
    }
    [void] setStatus_1($value) {
        $this.status = $value
    }
    [object] doStartTag_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
                $this.logUtil.putF_3('Tag Start', $this, $this.tagStrings.DO_START_TAG)
            }
            $this.setName_1('Range Order History View')
            $this.setObjectFile_1('views.admin.orderhistory.DateRangeOrderHistoryView')
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN69290 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69290, [Exception])) {
                $e = $jcaughtN69290
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([DateRangeOrderHistoryTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN69290
            }
        }
        return $null
    }
}


