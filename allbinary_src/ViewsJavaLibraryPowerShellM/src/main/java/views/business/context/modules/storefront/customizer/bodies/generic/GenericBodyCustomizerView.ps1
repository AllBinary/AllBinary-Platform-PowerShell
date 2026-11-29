# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic

class GenericBodyCustomizerView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $body = $null
    static [object] $NAME = 'None'

    [void] initFields_GenericBodyCustomizerView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GenericBodyCustomizerView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_GenericBodyCustomizerView()
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this.body)
        $this.addDomNodeInterface_1($this)
    }
    [object] toXmlNode_1($document) {
        $pageName = [TransformTemplateCustomizerUtil]::getInstance_0().getPageNameHack_2($this.getTransformInfoInterface_0().getName_0(), $this.getWeblisketSession_0().getStoreName_0())
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($pageName)) {
            $pageName = [GenericBodyCustomizerView]::NAME
        }
        return [ModDomHelper]::createNameValueNodes_3($document, [PageData]::getInstance_0().NAME, $pageName)
        return $null
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            $success = [XmlDocumentHelper]::toString_1($this.getDoc_0())
            $result = [StoreTransformer]::new().jinit_StoreTransformer_2($this.abeClientInformation, $this.getTransformInfoInterface_0()).translate_1($success)
            return [StringEscapeUtils]::unescapeHtml3_1($result)
        } catch {
            $jcaughtN72048 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72048, [Exception])) {
                $e = $jcaughtN72048
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN72048
            }
        }
        return $null
    }
}


