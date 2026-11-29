# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class BasicUriResolver : JObject {
    static [string] $jinterfaces = ' URIResolver '
    [object] $logUtil = $null
    [object] $uriResolverStrings = $null
    [object] $extension = $null

    [void] initFields_BasicUriResolver() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.uriResolverStrings = [URIResolverStrings]::getInstance_0()
    }
    [object] jinit_BasicUriResolver_1($extension_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicUriResolver()
        $this.extension = $extension_l
        return $this
    }
    [object] getExtension_0() {
        return $this.extension
        return $null
    }
    [object] resolve_2($href, $base) {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
            $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
            $stringBuffer.append_1($href)
            $abPath = [AbFilePath]::new().jinit_AbFilePath_1($stringBuffer.toString_0())
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XMLLOGGING)) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1($this.uriResolverStrings.ATTEMPT)
                $stringBuffer.append_1($href)
                $stringBuffer.append_1($this.uriResolverStrings.BASE)
                $stringBuffer.append_1($base)
                $stringBuffer.append_1($this.uriResolverStrings.NEW_PATH)
                $stringBuffer.append_1($abPath.toString_0())
                $stringBuffer.append_1($this.uriResolverStrings.NOTE)
                $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
                $stringBuffer.append_1($this.uriResolverStrings.URL_GLOBAL)
                $stringBuffer.append_1($this.uriResolverStrings.REQUIRED_EXTENSION)
                $stringBuffer.append_1($this.extension)
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.uriResolverStrings.RESOLVE)
            }
            return [StreamSource]::new().jinit_StreamSource_1([CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoTemplateData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoTemplateData]::getInstance_0().ENCRYPTED_EXTENSION).getInputStream_1($abPath))
        } catch {
            $jcaughtN69677 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69677, [TransformerException])) {
                $e = $jcaughtN69677
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN69677, [Exception])) {
                $e = $jcaughtN69677
            throw [JR]::throwable([TransformerException]::new().jinit_TransformerException_1($e))
            } else {
                throw $jcaughtN69677
            }
        }
        return $null
    }
    [object] toString_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
            $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
            $stringBuffer.append_1($this.uriResolverStrings.IMPORT_URL)
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN70808 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70808, [Exception])) {
                $e = $jcaughtN70808
            return 'BasicUriResolver - Does not work without webapp path should be changed'
            } else {
                throw $jcaughtN70808
            }
        }
        return $null
    }
}


