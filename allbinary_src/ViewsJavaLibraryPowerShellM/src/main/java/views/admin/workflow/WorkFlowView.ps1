# Generated Code Do Not Modify
# package views.admin.workflow

class WorkFlowView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $workFlowInterface = $null

    [void] initFields_WorkFlowView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_WorkFlowView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_WorkFlowView()
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            return $null
        } catch {
            $jcaughtN70207 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70207, [Exception])) {
                $e = $jcaughtN70207
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toXmlNode()', $e)
            }
            return $null
            } else {
                throw $jcaughtN70207
            }
        }
        return $null
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN70497 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70497, [Exception])) {
                $e = $jcaughtN70497
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70497
            }
        }
        return $null
    }
}


