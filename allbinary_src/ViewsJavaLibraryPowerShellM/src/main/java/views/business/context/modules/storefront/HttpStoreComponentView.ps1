# Generated Code Do Not Modify
# package views.business.context.modules.storefront

class HttpStoreComponentView : HttpComponentView {
    [object] $logUtil = $null
    [object] $commonStrings = $null

    [void] initFields_HttpStoreComponentView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_HttpStoreComponentView_1($transformInfoInterface_l) {
        $this.jinit_HttpComponentView_1($transformInfoInterface_l)
        $this.initFields_HttpStoreComponentView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface_l.getName_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.setTransformDocumentInterface_1([TransformStoreDocumentFactory]::getInstance_2($this.getPageContext_0(), $this.getWeblisketSession_0()))
        return $this
    }
    [object] view_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, 'view')
            }
            $this.toXmlDoc_0()
            $success = [XmlDocumentHelper]::toString_1($this.getDoc_0())
            $result = [StoreTransformer]::new().jinit_StoreTransformer_2($this.abeClientInformation, $this.getTransformInfoInterface_0()).translate_1($success)
            return $result
        } catch {
            $jcaughtN70472 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70472, [Exception])) {
                $e = $jcaughtN70472
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70472
            }
        }
        return $null
    }
}


