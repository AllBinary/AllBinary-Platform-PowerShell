# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform

class AbTransformer : JObject {
    static [string] $jinterfaces = ' BasicTransformerInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $transformInfoInterface = $null
    [object] $inputStream = $null
    [object] $uriResolver = $null

    [void] initFields_AbTransformer() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_AbTransformer_1($transformInfoInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_AbTransformer()
        $this.transformInfoInterface = $transformInfoInterface_l
        return $this
    }
    [object] getTransformInfoInterface_0() {
        return $this.transformInfoInterface
        return $null
    }
    [void] setInputStream_1($inputStream_l) {
        $this.inputStream = $inputStream_l
    }
    [void] setURIResolver_1($uriResolver_l) {
        $this.uriResolver = $uriResolver_l
    }
    [object] getInputStream_0() {
        return $this.inputStream
        return $null
    }
    [object] getURIResolver_0() {
        return $this.uriResolver
        return $null
    }
    [object] getStreamSource_0() {
        return [StreamSource]::new().jinit_StreamSource_1($this.getInputStream_0())
        return $null
    }
    [object] translate_1($xmlDocumentStr) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XMLLOGGING)) {
                $this.logUtil.putF_3(("xml: `n" + $xmlDocumentStr), $this, 'translate(String xmlDocumentStr)')
            }
            if (([JR]::isNull($this.getURIResolver_0()))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('No URIResolver'))
            }
            $result = [XslHelper]::getInstance_0().translate_3($this.getURIResolver_0(), [StreamSource]::new().jinit_StreamSource_1($this.getInputStream_0()), [StreamSource]::new().jinit_StreamSource_1([StringBufferInputStream]::new().jinit_StringBufferInputStream_1($xmlDocumentStr)))
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGING)) {
                $this.logUtil.putF_3(('translated xml: ' + $result), $this, 'translate(String xmlDocumentStr)')
            }
            $transformInfoObjectConfigGeneratorInterface = [TransformInfoObjectConfigGeneratorFactory]::getInstance_0().getInstance_1($this.getTransformInfoInterface_0())
            return $transformInfoObjectConfigGeneratorInterface.process_1($result)
        } catch {
            $jcaughtN71215 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71215, [Exception])) {
                $e = $jcaughtN71215
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.transformInfoInterface.log_0(), $this, 'translate(document)', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71215
            }
        }
        return $null
    }
}


