# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.data

class TransformDocument : JObject {
    static [string] $jinterfaces = ' TransformDocumentInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $baseNode = $null
    [object] $document = $null

    [void] initFields_TransformDocument() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_TransformDocument_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformDocument()
        try {
            $this.document = [DomDocumentHelper]::create_0()
            $allbinaryNode = $this.document.createElement_1('allbinary')
            $this.baseNode = $allbinaryNode
            $this.document.appendChild_1($this.baseNode)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.putF_3($this.log_0(), $this, $this.commonStrings.CONSTRUCTOR)
            }
        } catch {
            $jcaughtN69243 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69243, [Exception])) {
                $e = $jcaughtN69243
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69243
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


