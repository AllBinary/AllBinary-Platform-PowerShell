# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class CustomUriResolver : JObject {
    static [string] $jinterfaces = ' URIResolver '
    [object] $logUtil = $null
    [object] $uriResolverStrings = $null
    [object] $path = $null
    [object] $basicURIResolver = $null

    [void] initFields_CustomUriResolver() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.uriResolverStrings = [URIResolverStrings]::getInstance_0()
    }
    [object] jinit_CustomUriResolver_2($path_l, $basicURIResolver_l) {
        $this.jinit_JObject_0()
        $this.initFields_CustomUriResolver()
        $this.path = $path_l
        $this.basicURIResolver = $basicURIResolver_l
        return $this
    }
    [object] resolve_2($href, $base) {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.path)
            $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
            $stringBuffer.append_1($href)
            $fileAbPath = [AbFilePath]::new().jinit_AbFilePath_1($stringBuffer.toString_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XMLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1($this.uriResolverStrings.ATTEMPT)
                $stringBuffer.append_1($href)
                $stringBuffer.append_1($this.uriResolverStrings.BASE)
                $stringBuffer.append_1($base)
                $stringBuffer.append_1($this.uriResolverStrings.NEW_PATH)
                $stringBuffer.append_1($fileAbPath.toString_0())
                $stringBuffer.append_1($this.uriResolverStrings.NOTE)
                $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
                $stringBuffer.append_1($this.uriResolverStrings.URL_GLOBAL)
                $stringBuffer.append_1($this.uriResolverStrings.REQUIRED_EXTENSION)
                $stringBuffer.append_1($this.basicURIResolver.getExtension_0())
            }
            return [StreamSource]::new().jinit_StreamSource_1([CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoTemplateData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoTemplateData]::getInstance_0().ENCRYPTED_EXTENSION).getInputStream_1($fileAbPath))
        } catch {
            $jcaughtN69777 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69777, [TransformerException])) {
                $e = $jcaughtN69777
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN69777, [Exception])) {
                $e = $jcaughtN69777
            throw [JR]::throwable([TransformerException]::new().jinit_TransformerException_1($e))
            } else {
                throw $jcaughtN69777
            }
        }
        return $null
    }
    [object] toString_0() {
        return $this.path
        return $null
    }
}


