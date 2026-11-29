# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.hedges.header

class TopBarView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $heading = $null

    [void] initFields_TopBarView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TopBarView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_TopBarView()
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this)
    }
    [object] toXmlNode_1($document) {
        try {
            return $this.heading.toXmlNode_1($document)
        } catch {
            $jcaughtN70540 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70540, [Exception])) {
                $e = $jcaughtN70540
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70540
            }
        }
        return $null
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN70811 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70811, [Exception])) {
                $e = $jcaughtN70811
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70811
            }
        }
        return $null
    }
}


