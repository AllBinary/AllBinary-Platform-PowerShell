# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.data

class TransformStoreDocument : TransformHttpRequestDocument {
    [object] $logUtil = $null

    [void] initFields_TransformStoreDocument() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformStoreDocument_2($pageContext, $weblisketSession) {
        $this.jinit_TransformHttpRequestDocument_2($pageContext, $weblisketSession)
        $this.initFields_TransformStoreDocument()
        try {
            $storeName = $weblisketSession.getStoreName_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Using Session StoreName: ' + $storeName), $this, $this.commonStrings.CONSTRUCTOR)
            }
            $this.getBaseNode_0().appendChild_1([StoreFrontViewFactory]::getInstance_1($storeName).toXmlNode_1($this.getDoc_0()))
            $this.getBaseNode_0().appendChild_1([RequestParams]::new().jinit_RequestParams_1($pageContext.getRequest_0()).toXmlNode_1($this.getDoc_0()))
        } catch {
            $jcaughtN70173 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70173, [Exception])) {
                $e = $jcaughtN70173
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70173
            }
        }
        return $this
    }
    [object] jinit_TransformStoreDocument_1($searchRequest) {
        $this.jinit_TransformHttpRequestDocument_1($searchRequest)
        $this.initFields_TransformStoreDocument()
        try {
            $this.getBaseNode_0().appendChild_1([StoreFrontViewFactory]::getInstance_1($searchRequest.getStoreFront_0().getName_0()).toXmlNode_1($this.getDoc_0()))
            $this.getBaseNode_0().appendChild_1($searchRequest.getParams_0().getParamsNode_1($this.getDoc_0()))
        } catch {
            $jcaughtN70798 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70798, [Exception])) {
                $e = $jcaughtN70798
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70798
            }
        }
        return $this
    }
}


