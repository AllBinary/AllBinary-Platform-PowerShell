# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document

class XmlDocumentHelper : JObject {
    [object] $logUtil = $null
    [object] $INDENT_NUMBER = $null
    [object] $indent = 0
    [object] $ignoreDeclaration = $false
    static [object] $instance = $null

    static XmlDocumentHelper() {
        [XmlDocumentHelper]::instance = [XmlDocumentHelper]::new().jinit_XmlDocumentHelper_0()
    }

    [void] initFields_XmlDocumentHelper() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.INDENT_NUMBER = 'indent-number'
    }
    static [object] getInstance_0() {
        return [XmlDocumentHelper]::instance
        return $null
    }
    [object] jinit_XmlDocumentHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_XmlDocumentHelper()
        $this.init_2(4, $true)
        return $this
    }
    [void] init_2($indent_l, $ignoreDeclaration_l) {
        $this.indent = $indent_l
        $this.ignoreDeclaration = $ignoreDeclaration_l
    }
    [object] createTransformer_2($indent_l, $ignoreDeclaration_l) {
        $booleanFactory = [BooleanFactory]::getInstance_0()
        $transformerFactory = [TransformerFactory]::newInstance_0()
        $transformerFactory.setAttribute_2($this.INDENT_NUMBER, $indent_l)
        $transformer = $transformerFactory.newTransformer_0()
        $transformer.setOutputProperty_2([OutputKeys]::ENCODING, [CharacterSetData]::getInstance_0().UTF_8)
        $transformer.setOutputProperty_2([OutputKeys]::OMIT_XML_DECLARATION, $(if ($ignoreDeclaration_l) { ,($booleanFactory.YES) } else { ,($booleanFactory.NO) }))
        $transformer.setOutputProperty_2([OutputKeys]::INDENT, $booleanFactory.YES)
        return $transformer
        return $null
    }
    [object] createTransformer_0() {
        $currentIndent = 0
        $currentIgnoreDeclaration = $false
        if ($true) {
            $currentIndent = $this.indent
            $currentIgnoreDeclaration = $this.ignoreDeclaration
        }
        return $this.createTransformer_2($currentIndent, $currentIgnoreDeclaration)
        return $null
    }
    [object] format_1($xmlString) {
        return $this.formatWithTransformer_2($xmlString, $this.createTransformer_0())
        return $null
    }
    [object] formatWithTransformer_2($xmlString, $transformer) {
        $src = [InputSource]::new().jinit_InputSource_1([StringReader]::new().jinit_StringReader_1($xmlString))
        $document = [DocumentBuilderFactory]::newInstance_0().newDocumentBuilder_0().parse_1($src)
        $out = [StringWriter]::new().jinit_StringWriter_0()
        $transformer.transform_2([DOMSource]::new().jinit_DOMSource_1($document), [StreamResult]::new().jinit_StreamResult_1($out))
        return $out.toString_0()
        return $null
    }
    static [object] toString_1($document) {
        try {
            $domSource = [DOMSource]::new().jinit_DOMSource_1($document)
            $byteArrayOutputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            $streamResult = [StreamResult]::new().jinit_StreamResult_1($byteArrayOutputStream)
            $copyTransformerFactory = [TransformerFactory]::newInstance_0()
            $copyTransformer = $copyTransformerFactory.newTransformer_0()
            $copyTransformer.transform_2($domSource, $streamResult)
            return $byteArrayOutputStream.toString_0()
        } catch {
            $jcaughtN70075 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70075, [Exception])) {
                $e = $jcaughtN70075
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70075
            }
        }
        return $null
    }
}


