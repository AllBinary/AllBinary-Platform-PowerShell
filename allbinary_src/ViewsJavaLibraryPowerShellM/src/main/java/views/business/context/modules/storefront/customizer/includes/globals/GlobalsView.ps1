# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.globals

class GlobalsView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $globalsValidation = $null

    [void] initFields_GlobalsView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GlobalsView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_GlobalsView()
        $this.globalsValidation = [GlobalsValidation]::new().jinit_GlobalsValidation_1($this.getWeblisketSession_0().getStoreName_0())
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this.globalsValidation)
    }
    [object] toXmlNode_1($document) {
        try {
            return $this.globalsValidation.toXmlNode_1($document)
        } catch {
            $jcaughtN70777 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70777, [Exception])) {
                $e = $jcaughtN70777
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70777
            }
        }
        return $null
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN71048 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71048, [Exception])) {
                $e = $jcaughtN71048
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71048
            }
        }
        return $null
    }
}


