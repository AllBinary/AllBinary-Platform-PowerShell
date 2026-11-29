# Generated Code Do Not Modify
# package views

class HttpComponentView : TransformInfoHttpComposite {
    static [string] $jinterfaces = ' TransformInterface '
    [object] $logUtil = $null
    [object] $abeClientInformation = $null
    [object] $domNodeInterfaceVector = $null
    [object] $transformDocumentInterface = $null
    [object] $NO_TYPE = 0

    [void] initFields_HttpComponentView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.abeClientInformation = [ServiceClientInformationInterfaceFactory]::getInstance_0()
        $this.NO_TYPE = 0
    }
    [object] jinit_HttpComponentView_1($transformInfoInterface_l) {
        $this.jinit_TransformInfoHttpComposite_1($transformInfoInterface_l)
        $this.initFields_HttpComponentView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface_l.getName_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $this.domNodeInterfaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.setTransformDocumentInterface_1([TransformHttpRequestDocumentFactory]::getInstance_2($this.getPageContext_0(), $this.getWeblisketSession_0()))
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
    [void] addDomNodeInterface_1($domNodeInterface) {
        $this.domNodeInterfaceVector.add_1($domNodeInterface)
    }
    [object] toXmlDoc_0() {
        try {
            $size = $this.domNodeInterfaceVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $domNodeInterface = $this.domNodeInterfaceVector.get_1($index)
                $this.transformDocumentInterface.getBaseNode_0().appendChild_1($domNodeInterface.toXmlNode_1($this.transformDocumentInterface.getDoc_0()))
            }
            return $this.getTransformDocumentInterface_0().getDoc_0()
        } catch {
            $jcaughtN72384 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72384, [Exception])) {
                $e = $jcaughtN72384
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toXmlDoc()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN72384
            }
        }
        return $null
    }
    [object] getDoc_0() {
        $document = $this.getTransformInfoInterface_0().getDataDocument_0()
        $node = [DomNodeHelper]::getFirstChildElement_1($document)
        if ((-not [JR]::isNull($node))) {
            $dataNode = $this.getTransformDocumentInterface_0().getDoc_0().importNode_2($node, $true)
            if ((-not [JR]::isNull($dataNode))) {
                $this.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1($dataNode)
            }
        }
        return $this.getTransformDocumentInterface_0().getDoc_0()
        return $null
    }
    [object] view_0() {
        try {
            $this.toXmlDoc_0()
            $success = [XmlDocumentHelper]::toString_1($this.getDoc_0())
            $result = [BasicTransformer]::new().jinit_BasicTransformer_2($this.abeClientInformation, $this.getTransformInfoInterface_0()).translate_1($success)
            return $result
        } catch {
            $jcaughtN73217 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73217, [Exception])) {
                $e = $jcaughtN73217
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN73217
            }
        }
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([TransformInfoHttpComposite]$this).getTransformInfoInterface_0()
        return $null
    }
}


