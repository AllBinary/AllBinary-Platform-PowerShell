# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta

class MetaValidation : Validation {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $label = $null
    [object] $name = $null
    [object] $httpEquiv = $null
    [object] $content = $null

    [void] initFields_MetaValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_MetaValidation_4($htmlMetaAttributeData, $label_l, $attributeValue, $contentValue) {
        $this.jinit_Validation_0()
        $this.initFields_MetaValidation()
        $this.label = $label_l
        if ($htmlMetaAttributeData.equals_1([HtmlMetaAttributeDataFactory]::getInstance_0().HTTP_EQUIV)) {
            $this.httpEquiv = $attributeValue
        } elseif ($htmlMetaAttributeData.equals_1([HtmlMetaAttributeDataFactory]::getInstance_0().NAME)) {
            $this.name = $attributeValue
        }
        $this.content = $contentValue
        return $this
    }
    [object] jinit_MetaValidation_1($document) {
        $this.jinit_Validation_0()
        $this.initFields_MetaValidation()
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([CommonStrings]::getInstance_0().NOT_IMPLEMENTED))
        return $this
    }
    [object] isValid_0() {
        try {
            $valid = $true
            return $valid
        } catch {
            $jcaughtN70892 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70892, [Exception])) {
                $e = $jcaughtN70892
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70892
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN71169 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71169, [Exception])) {
                $e = $jcaughtN71169
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN71169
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
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $htmlMetaAttributeDataFactory = [HtmlMetaAttributeDataFactory]::getInstance_0()
        $hashMap.put_2([HtmlMetaData]::getInstance_0().LABEL.toString_0(), $this.label)
        $hashMap.put_2($htmlMetaAttributeDataFactory.NAME.toString_0(), $this.name)
        $hashMap.put_2($htmlMetaAttributeDataFactory.HTTP_EQUIV.toString_0(), $this.httpEquiv)
        $hashMap.put_2($htmlMetaAttributeDataFactory.CONTENT.toString_0(), $this.content)
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = [ModDomHelper]::createNameValueNodes_3($document, [HtmlMetaData]::getInstance_0().NAME.toString_0(), $this.toHashMap_0())
        return $node
        return $null
    }
}


