# Generated Code Do Not Modify
# package org.allbinary.logic.control.search

class TableSearchRequest : JObject {
    [object] $xslFile = $null
    [object] $pageName = $null
    [object] $contentType = $null
    [object] $keywords = $null
    [object] $searchParams = $null

    [void] initFields_TableSearchRequest() {
    }
    [object] jinit_TableSearchRequest_4($keywords_l, $searchParams_l, $xslFile_l, $contentType_l) {
        $this.jinit_JObject_0()
        $this.initFields_TableSearchRequest()
        $this.keywords = $keywords_l
        $this.searchParams = $searchParams_l
        $this.xslFile = $xslFile_l
        $this.pageName = $this.pageName
        $this.contentType = $contentType_l
        return $this
    }
    [void] setKeywords_1($value) {
        $this.keywords = $value
    }
    [void] setParams_1($searchParams_l) {
        $this.searchParams = $searchParams_l
    }
    [void] setXslFile_1($value) {
        $this.xslFile = $value
    }
    [void] setFileBaseName_1($value) {
        $this.pageName = $value
    }
    [void] setContentType_1($value) {
        $this.contentType = $value
    }
    [object] getKeywords_0() {
        return $this.keywords
        return $null
    }
    [object] getParams_0() {
        return $this.searchParams
        return $null
    }
    [object] getXslFile_0() {
        $path = (([URLGLOBALS]::getMainPath_0() + [FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH) + $this.xslFile)
        return $path
        return $null
    }
    [object] getFileBaseName_0() {
        return $this.pageName
        return $null
    }
    [object] getContentType_0() {
        return $this.contentType
        return $null
    }
    [object] getFileBaseNameNode_1($document) {
        return [ModDomHelper]::createNameValueNodes_3($document, [SearchData]::FILENAME, $this.getFileBaseName_0())
        return $null
    }
}


