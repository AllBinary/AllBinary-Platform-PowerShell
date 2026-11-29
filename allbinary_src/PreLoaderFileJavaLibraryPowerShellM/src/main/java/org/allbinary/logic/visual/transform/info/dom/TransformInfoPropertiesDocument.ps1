# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.dom

class TransformInfoPropertiesDocument : JObject {
    [object] $logUtil = $null
    [object] $document = $null

    [void] initFields_TransformInfoPropertiesDocument() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformInfoPropertiesDocument_1($filePath) {
        $this.jinit_JObject_0()
        $this.initFields_TransformInfoPropertiesDocument()
        $xmlFile = [AbFile]::createAbFile_1($filePath)
        $this.document = [DomDocumentFileHelper]::createDocument_1($xmlFile)
        return $this
    }
    [object] toTransformInfoPropertiesHashMap_0() {
        try {
            $transformInfoPropertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
            $transformInfosNode = $this.document.getElementsByTagName_1([TransformInfosData]::getInstance_0().NAME).item_1(0)
            $transformInfosChildNodeList = $transformInfosNode.getChildNodes_0()
            $transformInfoNodeVector = [DomSearchHelper]::getAllNodes_2([TransformInfoData]::getInstance_0().NAME, $transformInfosChildNodeList)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Size: ' + [JR]::str($transformInfoNodeVector.size_0())), $this, 'toTransformInfoPropertiesHashMap()')
            }
            $size = $transformInfoNodeVector.size_0()
            $node = $null
            $transformInfoProperties = $null
            $index = 0
            for (; ($index -lt $size); $index++) {
                $node = $transformInfoNodeVector.get_1($index)
                $transformInfoProperties = [TransformInfoPropertiesFactory]::getInstance_0().getInstance_1($node)
                $transformInfoPropertiesHashMap.put_2($transformInfoProperties.getName_0(), $transformInfoProperties)
            }
            return $transformInfoPropertiesHashMap
        } catch {
            $jcaughtN71325 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71325, [Exception])) {
                $e = $jcaughtN71325
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'toTransformInfoPropertiesHashMap()', $e)
            }
            return $null
            } else {
                throw $jcaughtN71325
            }
        }
        return $null
    }
}


