# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.bodies

class GenericBodyValidation : Validation {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $body = $null

    [void] initFields_GenericBodyValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GenericBodyValidation_0() {
        $this.jinit_Validation_0()
        $this.initFields_GenericBodyValidation()
        $this.body = [StringUtil]::getInstance_0().EMPTY_STRING
        return $this
    }
    [object] jinit_GenericBodyValidation_1([object]$document) {
        $this.jinit_Validation_0()
        $this.initFields_GenericBodyValidation()
        $nodeList = $document.getElementsByTagName_1([BodyData]::getInstance_0().NAME)
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $aBodyNode = $nodeList.item_1($index)
            $aBodyValueNode = [DomSearchHelper]::getNode_2([DomData]::VALUE, $aBodyNode.getChildNodes_0())
            $this.body = [DomNodeHelper]::getTextNodeValue_1($aBodyValueNode)
        }
        return $this
    }
    [object] jinit_GenericBodyValidation_1([object]$hashMap) {
        $this.jinit_Validation_0()
        $this.initFields_GenericBodyValidation()
        $this.getFormData_1($hashMap)
        return $this
    }
    [void] getFormData_1($hashMap) {
        $this.body = $hashMap.get_1([BodyData]::getInstance_0().NAME)
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.IS_VALID)
            }
            if ((-not [StringValidationUtil]::getInstance_0().isValidNotRequired_3($this.body, [BodyData]::getInstance_0().MIN, [AbSqlData]::MAXBLOB))) {
                $isValid = $false
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('BodyValidation: ' + [JR]::str($isValid)), $this, $this.commonStrings.IS_VALID)
            }
            return $isValid
        } catch {
            $jcaughtN70648 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70648, [Exception])) {
                $e = $jcaughtN70648
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN70648
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if ($true) {
                $stringBuffer.append_1('Error: Data submitted is < ')
                $stringBuffer.appendint_1([BodyData]::getInstance_0().MIN)
                $stringBuffer.append_1(' or > ')
                $stringBuffer.appendint_1([AbSqlData]::MAXBLOB)
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN71300 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71300, [Exception])) {
                $e = $jcaughtN71300
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN71300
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
        $node = [ModDomHelper]::createNameValueNodes_3($document, [BodyData]::getInstance_0().NAME, $this.body)
        return $node
        return $null
    }
}


