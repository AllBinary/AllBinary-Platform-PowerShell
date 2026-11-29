# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class XslHelper : JObject {
    static [object] $instance = $null

    static XslHelper() {
        [XslHelper]::instance = [XslHelper]::new().jinit_XslHelper_0()
    }

    [void] initFields_XslHelper() {
    }
    static [object] getInstance_0() {
        return [XslHelper]::instance
        return $null
    }
    [object] jinit_XslHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_XslHelper()
        return $this
    }
    [object] translate_3([object]$xsltStreamSource, [object]$xmlStreamSource, [object]$streamResult) {
        try {
            $transformerFactory = [TransformerFactory]::newInstance_0()
            $transformer = $transformerFactory.newTransformer_1($xsltStreamSource)
            $transformer.transform_2($xmlStreamSource, $streamResult)
            return $streamResult.getOutputStream_0()
        } catch {
            $jcaughtN67900 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67900, [Exception])) {
                $e = $jcaughtN67900
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN67900
            }
        }
        return $null
    }
    [object] translate_4($resolver, $xsltStreamSource, $xmlStreamSource, $streamResult) {
        try {
            $tFactory = [TransformerFactory]::newInstance_0()
            $tFactory.setURIResolver_1($resolver)
            $transformer = $tFactory.newTransformer_1($xsltStreamSource)
            $transformer.transform_2($xmlStreamSource, $streamResult)
            return $streamResult.getOutputStream_0()
        } catch {
            $jcaughtN68253 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68253, [Exception])) {
                $e = $jcaughtN68253
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN68253
            }
        }
        return $null
    }
    [object] translateTemplate_2($templates, $xmlStreamSource) {
        try {
            $outputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            $streamResult = [StreamResult]::new().jinit_StreamResult_1($outputStream)
            $templates.newTransformer_0().transform_2($xmlStreamSource, $streamResult)
            return $streamResult.getOutputStream_0().toString_0()
        } catch {
            $jcaughtN68665 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68665, [Exception])) {
                $e = $jcaughtN68665
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN68665
            }
        }
        return $null
    }
    [object] translate_2([object]$xsltStreamSource, [object]$xmlDocument) {
        try {
            $outputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            return $this.translate_3($xsltStreamSource, [StreamSource]::new().jinit_StreamSource_1([StringBufferInputStream]::new().jinit_StringBufferInputStream_1([XmlDocumentHelper]::toString_1($xmlDocument))), [StreamResult]::new().jinit_StreamResult_1($outputStream)).toString_0()
        } catch {
            $jcaughtN68989 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68989, [Exception])) {
                $e = $jcaughtN68989
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN68989
            }
        }
        return $null
    }
    [object] translate_2([object]$xsltStreamSource, [object]$xmlStreamSource) {
        try {
            $outputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            return $this.translate_3($xsltStreamSource, $xmlStreamSource, [StreamResult]::new().jinit_StreamResult_1($outputStream)).toString_0()
        } catch {
            $jcaughtN69295 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69295, [Exception])) {
                $e = $jcaughtN69295
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69295
            }
        }
        return $null
    }
    [object] translate_3([object]$resolver, [object]$xsltStreamSource, [object]$xmlStreamSource) {
        try {
            $outputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            return $this.translate_4($resolver, $xsltStreamSource, $xmlStreamSource, [StreamResult]::new().jinit_StreamResult_1($outputStream)).toString_0()
        } catch {
            $jcaughtN69552 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69552, [Exception])) {
                $e = $jcaughtN69552
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69552
            }
        }
        return $null
    }
    [void] export_3($outputFile, $xsltFilePath, $xmlDocument) {
        try {
            $outputFile.createNewFile_0()
            $this.translate_3([StreamSource]::new().jinit_StreamSource_1($xsltFilePath), [StreamSource]::new().jinit_StreamSource_1([StringBufferInputStream]::new().jinit_StringBufferInputStream_1([XmlDocumentHelper]::toString_1($xmlDocument))), [StreamResult]::new().jinit_StreamResult_1($outputFile))
        } catch {
            $jcaughtN69841 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69841, [Exception])) {
                $e = $jcaughtN69841
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69841
            }
        }
    }
}


