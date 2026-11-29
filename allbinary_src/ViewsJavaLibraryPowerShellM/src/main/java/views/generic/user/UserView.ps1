# Generated Code Do Not Modify
# package views.generic.user

class UserView : HttpStoreComponentView {
    [object] $logUtil = $null
    [object] $user = $null

    [void] initFields_UserView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_UserView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_UserView()
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1([UserDomNode]::new().jinit_UserDomNode_1($this.user))
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN70261 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70261, [Exception])) {
                $e = $jcaughtN70261
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70261
            }
        }
        return $null
    }
}


