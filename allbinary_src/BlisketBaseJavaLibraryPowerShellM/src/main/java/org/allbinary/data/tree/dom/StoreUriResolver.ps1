# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom

class StoreUriResolver : JObject {
    static [string] $jinterfaces = ' URIResolver '
    [object] $logUtil = $null
    [object] $uriResolverStrings = $null
    [object] $basicURIResolver = $null
    [object] $parentTransformInfoInterface = $null

    [void] initFields_StoreUriResolver() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.uriResolverStrings = [URIResolverStrings]::getInstance_0()
    }
    [object] jinit_StoreUriResolver_2($parentTransformInfoInterface_l, $basicURIResolver_l) {
        $this.jinit_JObject_0()
        $this.initFields_StoreUriResolver()
        $this.parentTransformInfoInterface = $parentTransformInfoInterface_l
        $this.basicURIResolver = $basicURIResolver_l
        return $this
    }
    [object] resolve_2($href, $base) {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $transformInfoHttpStoreInterface = $this.parentTransformInfoInterface
            $stringBuffer.append_1([URLGLOBALS]::getMainPath_0()).append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH).append_1($transformInfoHttpStoreInterface.getStoreName_0()).append_1([AbPathData]::getInstance_0().SEPARATOR).append_1($href)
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
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.uriResolverStrings.RESOLVE)
            }
            return [StreamSource]::new().jinit_StreamSource_1([CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoTemplateData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoTemplateData]::getInstance_0().ENCRYPTED_EXTENSION).getInputStream_1($fileAbPath))
        } catch {
            $jcaughtN70590 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70590, [TransformerException])) {
                $e = $jcaughtN70590
            throw [JR]::throwable($e)
            } elseif ([JR]::instanceOf($jcaughtN70590, [Exception])) {
                $e = $jcaughtN70590
            throw [JR]::throwable([TransformerException]::new().jinit_TransformerException_1($e))
            } else {
                throw $jcaughtN70590
            }
        }
        return $null
    }
    [object] toString_0() {
        try {
            return (([URLGLOBALS]::getMainPath_0() + [FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH) + '{Store Name if Any}/{import url}')
        } catch {
            $jcaughtN71824 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71824, [Exception])) {
                $e = $jcaughtN71824
            return 'StoreUriResolver - Does not work without webapp path should be changed'
            } else {
                throw $jcaughtN71824
            }
        }
        return $null
    }
}


