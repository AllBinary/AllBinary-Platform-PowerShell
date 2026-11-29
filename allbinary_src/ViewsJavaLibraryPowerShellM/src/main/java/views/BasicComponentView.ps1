# Generated Code Do Not Modify
# package views

class BasicComponentView : JObject {
    static [string] $jinterfaces = ' TransformInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $abeClientInformation = $null
    [object] $transformDocumentInterface = $null
    [object] $transformInfoInterface = $null
    [object] $NO_TYPE = 0

    [void] initFields_BasicComponentView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
        $this.NO_TYPE = 0
    }
    [object] jinit_BasicComponentView_1($transformInfoInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicComponentView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface_l.getName_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.setTransformInfoInterface_1($transformInfoInterface_l)
        $this.setTransformDocumentInterface_1([TransformDocumentFactory]::getInstance_0())
        return $this
    }
    [object] getTypeId_0() {
        return $this.NO_TYPE
        return $null
    }
    [object] getTransformDocumentInterface_0() {
        return $this.transformDocumentInterface
        return $null
    }
    [void] setTransformDocumentInterface_1($transformDocumentInterface_l) {
        $this.transformDocumentInterface = $transformDocumentInterface_l
    }
    [object] getTransformInfoInterface_0() {
        return $this.transformInfoInterface
        return $null
    }
    [void] setTransformInfoInterface_1($transformInfoInterface_l) {
        $this.transformInfoInterface = $transformInfoInterface_l
    }
    [object] toXmlDoc_0() {
        return $this.transformDocumentInterface.getDoc_0()
        return $null
    }
    [object] getDoc_0() {
        $document = $this.getTransformInfoInterface_0().getDataDocument_0()
        $dataNode = $this.getTransformDocumentInterface_0().getDoc_0().importNode_2($document.getFirstChild_0(), $true)
        if ((-not [JR]::isNull($dataNode))) {
            $this.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1($dataNode)
        }
        return $this.getTransformDocumentInterface_0().getDoc_0()
        return $null
    }
    [object] view_0() {
        try {
            $success = [XmlDocumentHelper]::toString_1($this.getDoc_0())
            $result = [BasicTransformer]::new().jinit_BasicTransformer_2($this.abeClientInformation, $this.getTransformInfoInterface_0()).translate_1($success)
            return $result
        } catch {
            $jcaughtN72036 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72036, [Exception])) {
                $e = $jcaughtN72036
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN72036
            }
        }
        return $null
    }
}


