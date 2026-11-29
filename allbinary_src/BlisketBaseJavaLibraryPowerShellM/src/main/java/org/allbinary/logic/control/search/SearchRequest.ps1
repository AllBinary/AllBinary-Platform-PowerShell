# Generated Code Do Not Modify
# package org.allbinary.logic.control.search

class SearchRequest : AbContext {
    [object] $xslFile = $null
    [object] $pageName = $null
    [object] $contentType = $null
    [object] $searchParams = $null
    [object] $storeFront = $null

    [void] initFields_SearchRequest() {
    }
    [object] jinit_SearchRequest_6($storeFront_l, $searchParams_l, $xslFile_l, $contentType_l, $propertiesHashMap_l, $pageContext_l) {
        $this.jinit_AbContext_2($propertiesHashMap_l, $pageContext_l)
        $this.initFields_SearchRequest()
        $this.storeFront = $storeFront_l
        $this.searchParams = $searchParams_l
        $this.xslFile = $xslFile_l
        $this.pageName = $this.pageName
        $this.contentType = $contentType_l
        return $this
    }
    [void] setStoreFront_1($storeFront_l) {
        $this.storeFront = $storeFront_l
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
    [object] getStoreFront_0() {
        return $this.storeFront
        return $null
    }
    [object] getParams_0() {
        return $this.searchParams
        return $null
    }
    [object] getXslFile_0() {
        return $this.xslFile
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


