# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document

class DomDocumentHelper : JObject {

    [void] initFields_DomDocumentHelper() {
    }
    [object] jinit_DomDocumentHelper_0() {
        $this.jinit_JObject_0()
        $this.initFields_DomDocumentHelper()
        return $this
    }
    static [void] init_0() {
        $commonPhoneStrings = [CommonPhoneStrings]::getInstance_0()
        [JSystem]::setProperty_2('jdk.xml.maxElementDepth', $commonPhoneStrings.ZERO)
        [JSystem]::setProperty_2('jdk.xml.xpathExprOpLimit', $commonPhoneStrings.ZERO)
        [JSystem]::setProperty_2('jdk.xml.xpathTotalOpLimit', $commonPhoneStrings.ZERO)
        $LIMIT = '500000'
        [JSystem]::setProperty_2('jdk.xml.maxGeneralEntitySizeLimit', $LIMIT)
        [JSystem]::setProperty_2('jdk.xml.totalEntitySizeLimit', $LIMIT)
    }
    static [object] create_0() {
        try {
            $factory = [DocumentBuilderFactory]::newInstance_0()
            $builder = $factory.newDocumentBuilder_0()
            $document = $builder.newDocument_0()
            return $document
        } catch {
            $jcaughtN68834 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68834, [Exception])) {
                $e = $jcaughtN68834
            return $null
            } else {
                throw $jcaughtN68834
            }
        }
        return $null
    }
    static [object] create_1([object]$inputStream) {
        try {
            $factory = [DocumentBuilderFactory]::newInstance_0()
            $builder = $factory.newDocumentBuilder_0()
            $document = $builder.parse_1($inputStream)
            return $document
        } catch {
            $jcaughtN69058 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69058, [Exception])) {
                $e = $jcaughtN69058
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69058
            }
        }
        return $null
    }
    static [object] create_1([string]$xmlString) {
        try {
            $factory = [DocumentBuilderFactory]::newInstance_0()
            $builder = $factory.newDocumentBuilder_0()
            $document = $builder.parse_1([StringBufferInputStream]::new().jinit_StringBufferInputStream_1($xmlString))
            return $document
        } catch {
            $jcaughtN69333 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69333, [Exception])) {
                $e = $jcaughtN69333
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN69333
            }
        }
        return $null
    }
}


