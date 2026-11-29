# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow.request

class BasicWorkFlow : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $workFlowDoc = $null
    [object] $workFlowName = $null
    [object] $storeName = $null

    [void] initFields_BasicWorkFlow() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_BasicWorkFlow_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicWorkFlow()
        $this.workFlowName = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.workFlowDoc = [DomDocumentHelper]::create_0()
        $workFlowNode = $this.workFlowDoc.createElement_1([WorkFlowData]::getInstance_0().WORKFLOW)
        $this.workFlowDoc.appendChild_1($workFlowNode)
        return $this
    }
    [object] jinit_BasicWorkFlow_2($hashMap, $pageContext) {
        $this.jinit_JObject_0()
        $this.initFields_BasicWorkFlow()
        $weblisketSession = [WeblisketSession]::new().jinit_WeblisketSession_2($hashMap, $pageContext)
        $this.storeName = $weblisketSession.getStoreName_0()
        $requestHashMap = [RequestParams]::new().jinit_RequestParams_1($pageContext).toHashMap_0()
        $this.workFlowName = $requestHashMap.get_1([WorkFlowData]::getInstance_0().NAME)
        $this.workFlowDoc = [DomDocumentHelper]::create_1($requestHashMap.get_1([WorkFlowData]::getInstance_0().DATA))
        return $this
    }
    [object] jinit_BasicWorkFlow_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_BasicWorkFlow()
        $this.workFlowName = $hashMap.get_1([WorkFlowData]::getInstance_0().NAME)
        $this.storeName = $hashMap.get_1([StoreFrontData]::getInstance_0().NAME)
        $this.workFlowDoc = [DomDocumentHelper]::create_1($hashMap.get_1([WorkFlowData]::getInstance_0().DATA))
        return $this
    }
    [object] getName_0() {
        return $this.workFlowName
        return $null
    }
    [object] getStoreName_0() {
        return $this.storeName
        return $null
    }
    [object] getKey_0() {
        return $this.getName_0()
        return $null
    }
    [object] toVector_0() {
        $values = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $values.add_1($this.workFlowName)
        $values.add_1($this.storeName)
        $values.add_1([XmlDocumentHelper]::toString_1($this.workFlowDoc))
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $values.add_1($time)
        $values.add_1($time)
        return $values
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([WorkFlowData]::getInstance_0().NAME, $this.workFlowName)
        $hashMap.put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
        $hashMap.put_2([WorkFlowData]::getInstance_0().DATA, [XmlDocumentHelper]::toString_1($this.workFlowDoc))
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $hashMap.put_2([EntryData]::getInstance_0().LASTMODIFIED, $time)
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        try {
            $hashMap = $this.toHashMap_0()
            $keySet = $hashMap.keySet_0()
            $node = $document.createElement_1([WorkFlowData]::getInstance_0().WORKFLOW)
            $nameArray = $keySet.toArray_0()
            $size = $nameArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $name = $nameArray[$index]
                $value = $hashMap.get_1($name)
                $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, $name, $value))
            }
            return $node
        } catch {
            $jcaughtN74535 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74535, [Exception])) {
                $e = $jcaughtN74535
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toXmlNode()', $e)
            }
            return $null
            } else {
                throw $jcaughtN74535
            }
        }
        return $null
    }
    [object] toXmlDoc_0() {
        try {
            return $this.workFlowDoc
        } catch {
            $jcaughtN75302 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75302, [Exception])) {
                $e = $jcaughtN75302
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toXmlDoc()', $e)
            }
            return $null
            } else {
                throw $jcaughtN75302
            }
        }
        return $null
    }
    [object] isValid_0() {
        try {
            $returnBoolean = $true
            if (([JR]::isNull($this.workFlowName))) {
                $returnBoolean = $false
            }
            return $returnBoolean
        } catch {
            $jcaughtN75518 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75518, [Exception])) {
                $e = $jcaughtN75518
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN75518
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (([JR]::isNull($this.workFlowName))) {
                $stringBuffer.append_1('No WorkFlow name specified.')
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN75854 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75854, [Exception])) {
                $e = $jcaughtN75854
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN75854
            }
        }
        return $null
    }
    [object] toValidationInfoDoc_0() {
        return $null
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        return $null
        return $null
    }
}


