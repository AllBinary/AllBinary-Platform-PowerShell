# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.bodies.generic.title

class TitleBodyCustomizerView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $titleBody = $null
    static [object] $NAME = 'None'

    [void] initFields_TitleBodyCustomizerView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TitleBodyCustomizerView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_TitleBodyCustomizerView()
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this.titleBody)
        $this.addDomNodeInterface_1($this)
    }
    [object] toXmlNode_1($document) {
        $pageName = [TransformTemplateCustomizerUtil]::getInstance_0().getPageNameHack_2($this.getTransformInfoInterface_0().getName_0(), $this.getWeblisketSession_0().getStoreName_0())
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($pageName)) {
            $pageName = [TitleBodyCustomizerView]::NAME
        }
        return [ModDomHelper]::createNameValueNodes_3($document, [PageData]::getInstance_0().NAME, $pageName)
        return $null
    }
    [object] view_0() {
        try {
            $success = [XmlDocumentHelper]::toString_1($this.getDoc_0())
            $result = [StoreTransformer]::new().jinit_StoreTransformer_2($this.abeClientInformation, $this.getTransformInfoInterface_0()).translate_1($success)
            return [StringEscapeUtils]::unescapeHtml3_1($result)
        } catch {
            $jcaughtN72170 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72170, [Exception])) {
                $e = $jcaughtN72170
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN72170
            }
        }
        return $null
    }
}


