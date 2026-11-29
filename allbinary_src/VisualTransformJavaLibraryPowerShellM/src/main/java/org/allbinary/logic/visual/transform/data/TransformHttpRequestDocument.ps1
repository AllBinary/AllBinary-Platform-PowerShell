# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.data

class TransformHttpRequestDocument : JObject {
    static [string] $jinterfaces = ' TransformDocumentInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $baseNode = $null
    [object] $document = $null
    static [object] $language = 'en'
    static [object] $local = 'US'

    [void] initFields_TransformHttpRequestDocument() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_TransformHttpRequestDocument_2($pageContext, $weblisketSession) {
        $this.jinit_JObject_0()
        $this.initFields_TransformHttpRequestDocument()
        try {
            $contentType = [AcceptableResponseGenerator]::getInstance_0().get_1($pageContext.getRequest_0())
            $this.document = [DomDocumentHelper]::create_0()
            $contentTypeNode = $this.document.createElement_1($contentType)
            $languageTypeNode = $this.document.createElement_1([TransformHttpRequestDocument]::language)
            $localTypeNode = $this.document.createElement_1([TransformHttpRequestDocument]::local)
            $this.baseNode = $localTypeNode
            $languageTypeNode.appendChild_1($localTypeNode)
            $contentTypeNode.appendChild_1($languageTypeNode)
            $this.document.appendChild_1($contentTypeNode)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.putF_3($this.log_0(), $this, $this.commonStrings.CONSTRUCTOR)
            }
        } catch {
            $jcaughtN70885 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70885, [Exception])) {
                $e = $jcaughtN70885
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70885
            }
        }
        return $this
    }
    [object] jinit_TransformHttpRequestDocument_1($searchRequest) {
        $this.jinit_JObject_0()
        $this.initFields_TransformHttpRequestDocument()
        try {
            $contentType = $searchRequest.getContentType_0()
            $this.document = [DomDocumentHelper]::create_0()
            $contentTypeNode = $this.document.createElement_1($contentType)
            $languageTypeNode = $this.document.createElement_1([TransformHttpRequestDocument]::language)
            $localTypeNode = $this.document.createElement_1([TransformHttpRequestDocument]::local)
            $this.baseNode = $localTypeNode
            $languageTypeNode.appendChild_1($localTypeNode)
            $contentTypeNode.appendChild_1($languageTypeNode)
            $this.document.appendChild_1($contentTypeNode)
        } catch {
            $jcaughtN71680 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71680, [Exception])) {
                $e = $jcaughtN71680
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71680
            }
        }
        return $this
    }
    [object] getBaseNode_0() {
        return $this.baseNode
        return $null
    }
    [object] getDoc_0() {
        return $this.document
        return $null
    }
    [object] log_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        if ((-not [JR]::isNull($this.baseNode))) {
            $stringBuffer.append_1('BaseNode: ')
            $stringBuffer.append_1($this.baseNode.getNodeName_0())
        } else {
            $stringBuffer.append_1('Log-Error: BaseNode is Null')
        }
        $stringBuffer.append_1("`nDocument: ")
        $stringBuffer.append_1([XmlDocumentHelper]::toString_1($this.document))
        return $stringBuffer.toString_0()
        return $null
    }
}


