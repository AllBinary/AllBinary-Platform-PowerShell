# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class AbXslHelper : JObject {
    static [object] $instance = $null

    static AbXslHelper() {
        [AbXslHelper]::instance = [AbXslHelper]::new().jinit_AbXslHelper_0()
    }

    [void] initFields_AbXslHelper() {
    }

    [object] jinit_AbXslHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbXslHelper()
        return $this
    }
    static [object] getInstance_0() {
        return [AbXslHelper]::instance
        return $null
    }
    [object] translate_2([object]$xslFile, [object]$xmlFile) {
        return $this.translate_2($xslFile.getAbsolutePath_0(), $xmlFile.getAbsolutePath_0())
        return $null
    }
    [object] translate_2([object]$xslPath, [object]$xmlPath) {
        return $this.translate_2($xslPath.getPath_0(), $xmlPath.getPath_0())
        return $null
    }
    [object] translate_2([string]$xsltFilePath, [string]$xmlFilePath) {
        try {
            $outputStream = [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0()
            return [XslHelper]::getInstance_0().translate_3([StreamSource]::new().jinit_StreamSource_1($xsltFilePath), [StreamSource]::new().jinit_StreamSource_1($xmlFilePath), [StreamResult]::new().jinit_StreamResult_1($outputStream)).toString_0()
        } catch {
            $jcaughtN68361 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68361, [Exception])) {
                $e = $jcaughtN68361
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN68361
            }
        }
        return $null
    }
}


