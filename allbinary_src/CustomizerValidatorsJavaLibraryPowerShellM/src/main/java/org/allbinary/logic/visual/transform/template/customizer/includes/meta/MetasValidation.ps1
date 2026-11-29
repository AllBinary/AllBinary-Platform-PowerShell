# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.includes.meta

class MetasValidation : Validation {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $storeFrontInterface = $null
    [object] $metaValidationVector = $null

    [void] initFields_MetasValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_MetasValidation_1([string]$storeName) {
        $this.jinit_Validation_0()
        $this.initFields_MetasValidation()
        $this.storeFrontInterface = [StoreFrontFactory]::getInstance_1($storeName)
        $this.metaValidationVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $contentValue = ($this.storeFrontInterface.getName_0() + ' E-Commerce Site')
        $keywordsMetaValidation = [MetaValidation]::new().jinit_MetaValidation_4([HtmlMetaAttributeDataFactory]::getInstance_0().NAME, 'Keywords', [HtmlMetaAttributeValuesData]::getInstance_0().KEYWORDS, $contentValue)
        $abstractMetaValidation = [MetaValidation]::new().jinit_MetaValidation_4([HtmlMetaAttributeDataFactory]::getInstance_0().NAME, 'Abstract', [HtmlMetaAttributeValuesData]::getInstance_0().ABSTRACT, $contentValue)
        $descriptionMetaValidation = [MetaValidation]::new().jinit_MetaValidation_4([HtmlMetaAttributeDataFactory]::getInstance_0().NAME, 'Description', [HtmlMetaAttributeValuesData]::getInstance_0().DESCRIPTION, $contentValue)
        $this.metaValidationVector.add_1($keywordsMetaValidation)
        $this.metaValidationVector.add_1($abstractMetaValidation)
        $this.metaValidationVector.add_1($descriptionMetaValidation)
        return $this
    }
    [object] jinit_MetasValidation_1([object]$document) {
        $this.jinit_Validation_0()
        $this.initFields_MetasValidation()
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([CommonStrings]::getInstance_0().NOT_IMPLEMENTED))
        return $this
    }
    [object] isValid_0() {
        try {
            $valid = $true
            return $valid
        } catch {
            $jcaughtN72446 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72446, [Exception])) {
                $e = $jcaughtN72446
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN72446
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN72723 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72723, [Exception])) {
                $e = $jcaughtN72723
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN72723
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
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([HtmlMetasData]::getInstance_0().NAME)
        $metaArray = $this.metaValidationVector.toArrayType_1([object[]]::new($this.metaValidationVector.size_0()))
        $size = $metaArray.Length
        $i = 0
        for (; ($i -lt $size); $i++) {
            $metaValidation = $metaArray[$i]
            $node.appendChild_1($metaValidation.toXmlNode_1($document))
        }
        return $node
        return $null
    }
}


