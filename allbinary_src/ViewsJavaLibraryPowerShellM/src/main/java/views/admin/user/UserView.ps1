# Generated Code Do Not Modify
# package views.admin.user

class UserView : HttpContextView {
    [object] $logUtil = $null
    [object] $user = $null

    [void] initFields_UserView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UserView_1($transformInfoInterface_l) {
        $this.jinit_HttpContextView_1($transformInfoInterface_l)
        $this.initFields_UserView()
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1([UserDomNode]::new().jinit_UserDomNode_1($this.user))
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpContextView]$this).view_0()
        } catch {
            $jcaughtN70224 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70224, [Exception])) {
                $e = $jcaughtN70224
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70224
            }
        }
        return $null
    }
}


