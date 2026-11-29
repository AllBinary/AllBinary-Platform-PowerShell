# Generated Code Do Not Modify
# package views.admin.workflow

class WorkFlowsView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $workFlowsVector = $null

    [void] initFields_WorkFlowsView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_WorkFlowsView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_WorkFlowsView()
        $this.workFlowsVector = [WorkFlowEntityFactory]::getInstance_0().create2_0().get_1($this.getWeblisketSession_0().getStoreName_0())
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN71377 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71377, [Exception])) {
                $e = $jcaughtN71377
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71377
            }
        }
        return $null
    }
    [object] toXmlNode_1($document) {
        try {
            $node = $document.createElement_1([WorkFlowData]::getInstance_0().WORKFLOWS)
            $size = $this.workFlowsVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $workFlowInterface = $this.workFlowsVector.get_1($index)
            }
            return $node
        } catch {
            $jcaughtN71624 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71624, [Exception])) {
                $e = $jcaughtN71624
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toXmlNode()', $e)
            }
            return $null
            } else {
                throw $jcaughtN71624
            }
        }
        return $null
    }
}


