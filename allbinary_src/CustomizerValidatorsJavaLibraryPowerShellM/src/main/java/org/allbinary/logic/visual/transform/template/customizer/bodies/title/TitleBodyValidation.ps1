# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.bodies.title

class TitleBodyValidation : Validation {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $body = $null
    [object] $titleValidation = $null

    [void] initFields_TitleBodyValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TitleBodyValidation_0() {
        $this.jinit_Validation_0()
        $this.initFields_TitleBodyValidation()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        }
        $stringUtil = [StringUtil]::getInstance_0()
        $this.body = $stringUtil.EMPTY_STRING
        $this.titleValidation = [TitleNotRequiredValidation]::new().jinit_TitleNotRequiredValidation_0()
        return $this
    }
    [object] jinit_TitleBodyValidation_1([object]$document) {
        $this.jinit_Validation_0()
        $this.initFields_TitleBodyValidation()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, 'Constructor(document)')
        }
        $nodeList = $document.getElementsByTagName_1([BodyData]::getInstance_0().NAME)
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $aBodyNode = $nodeList.item_1($index)
            $aBodyValueNode = [DomSearchHelper]::getNode_2([DomData]::VALUE, $aBodyNode.getChildNodes_0())
            $this.body = [DomNodeHelper]::getTextNodeValue_1($aBodyValueNode)
            $titleNode = [DomSearchHelper]::getNode_2([TitleData]::getInstance_0().NAME, $aBodyNode.getChildNodes_0())
            $this.titleValidation = [TitleNotRequiredValidation]::new().jinit_TitleNotRequiredValidation_1($titleNode)
            if (($index -gt 1)) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('To Many Body Nodes', $this, $this.commonStrings.CONSTRUCTOR)
                }
            }
        }
        return $this
    }
    [object] jinit_TitleBodyValidation_1([object]$hashMap) {
        $this.jinit_Validation_0()
        $this.initFields_TitleBodyValidation()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'Constructor(hashmap)')
        }
        $this.getFormData_1($hashMap)
        return $this
    }
    [void] getFormData_1($hashMap) {
        $this.body = $hashMap.get_1([BodyData]::getInstance_0().NAME)
        $this.titleValidation = [TitleNotRequiredValidation]::new().jinit_TitleNotRequiredValidation_1($hashMap)
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('TitleBodyValidation', $this, $this.commonStrings.IS_VALID)
            }
            if ((-not [StringValidationUtil]::getInstance_0().isValidNotRequired_3($this.body, [BodyData]::getInstance_0().MIN, [AbSqlData]::MAXBLOB))) {
                $isValid = $false
            }
            if ((-not $this.titleValidation.isValid_0().booleanValue_0())) {
                $isValid = $false
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('TitleBodyValidation: ' + [JR]::str($isValid)), $this, $this.commonStrings.IS_VALID)
            }
            return $isValid
        } catch {
            $jcaughtN71742 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71742, [Exception])) {
                $e = $jcaughtN71742
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71742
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
            $jcaughtN72455 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72455, [Exception])) {
                $e = $jcaughtN72455
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN72455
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
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Title Body: ' + $this.body), $this, 'toXmlNode(document)')
        }
        $node = [ModDomHelper]::createNameValueNodes_3($document, [BodyData]::getInstance_0().NAME, $this.body)
        $node.appendChild_1($this.titleValidation.toXmlNode_1($document))
        return $node
        return $null
    }
}


