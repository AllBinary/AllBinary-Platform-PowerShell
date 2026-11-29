# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.meta

class MetaView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $metasValidation = $null

    [void] initFields_MetaView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_MetaView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_MetaView()
        $this.metasValidation = [MetasValidation]::new().jinit_MetasValidation_1($this.getWeblisketSession_0().getStoreName_0())
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this.metasValidation)
    }
    [object] toXmlNode_1($document) {
        try {
            return $this.metasValidation.toXmlNode_1($document)
        } catch {
            $jcaughtN70782 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70782, [Exception])) {
                $e = $jcaughtN70782
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70782
            }
        }
        return $null
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN71053 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71053, [Exception])) {
                $e = $jcaughtN71053
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71053
            }
        }
        return $null
    }
}


