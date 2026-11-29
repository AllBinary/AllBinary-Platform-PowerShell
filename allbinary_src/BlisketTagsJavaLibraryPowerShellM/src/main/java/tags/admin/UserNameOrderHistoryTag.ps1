# Generated Code Do Not Modify
# package tags.admin

class UserNameOrderHistoryTag : StoreValidationTransformTag {
    [object] $status = $null

    [void] initFields_UserNameOrderHistoryTag() {
    }
    [object] jinit_UserNameOrderHistoryTag_0() {
        $this.jinit_StoreValidationTransformTag_0()
        $this.initFields_UserNameOrderHistoryTag()
        return $this
    }
    [void] setStatus_1($value) {
        $this.status = $value
    }
    [object] doStartTag_0() {
        try {
            $this.setName_1('Range Order History View')
            $this.setObjectFile_1('views.admin.orderhistory.UserNameOrderHistoryView')
            if ((-not [JR]::isNull($this.getCommand_0()))) {
                if (($this.getCommand_0().compareTo_1([GLOBALS2]::VIEW) -eq 0)) {
                } else {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No Such View Command: ' + [JR]::str($this.getCommand_0()))))
                }
                return ([StoreValidationTransformTag]$this).doStartTag_0()
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Command Null'))
        } catch {
            $jcaughtN67506 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67506, [Exception])) {
                $e = $jcaughtN67506
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([UserNameOrderHistoryTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN67506
            }
        }
        return $null
    }
}


