# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.tax.modules

class SimpleStateTaxModule : JObject {
    static [string] $jinterfaces = ' TaxModuleInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $streetAddress = $null
    [object] $storeFrontInterface = $null
    [object] $ALL = $null
    [object] $STATETAXPATH = $null
    [object] $STATETAXFILE = $null
    [object] $document = $null

    [void] initFields_SimpleStateTaxModule() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.ALL = [CommonPhoneStrings]::getInstance_0().STAR
        $this.STATETAXPATH = '/generic/taxes/'
        $this.STATETAXFILE = 'stateTaxation.xml'
    }
    [object] jinit_SimpleStateTaxModule_0() {
        $this.jinit_JObject_0()
        $this.initFields_SimpleStateTaxModule()
        return $this
    }
    [object] getTaxRate_2($streetAddress_l, $storeFrontInterface_l) {
        $this.streetAddress = $streetAddress_l
        $this.storeFrontInterface = $storeFrontInterface_l
        $fileAbPath = [AbPath]::new().jinit_AbPath_2(((([URLGLOBALS]::getMainPath_0() + [FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH) + $this.storeFrontInterface.getName_0()) + $this.STATETAXPATH), $this.STATETAXFILE)
        $data = [CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoObjectConfigData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoObjectConfigData]::getInstance_0().ENCRYPTED_EXTENSION).get_1($fileAbPath)
        $this.document = [DomDocumentHelper]::create_1($data)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAX)) {
            $this.logUtil.putF_3(('Tax Doc: ' + [XmlDocumentHelper]::toString_1($this.document)), $this, 'getTaxRate')
        }
        $state = $this.streetAddress.getState_0()
        $country = $this.streetAddress.getCountry_0()
        $state = $state.toUpperCase_0()
        $nodeList = $this.document.getElementsByTagName_1([TaxData]::NAME)
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $node = $nodeList.item_1($index)
            $taxNodeChildren = $node.getChildNodes_0()
            $streetAddressNode = [DomSearchHelper]::getNode_2([StreetAddressData]::NAME, $taxNodeChildren)
            $taxableStreetAddress = [StreetAddress]::new().jinit_StreetAddress_1($streetAddressNode)
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            if ((((-not $stringValidationUtil.isEmpty_1($country)) -and (-not $stringValidationUtil.isEmpty_1($taxableStreetAddress.getCountry_0()))) -and ($country.compareTo_1($taxableStreetAddress.getCountry_0()) -eq 0))) {
                if ((((-not [JR]::isNull($state)) -and (-not [JR]::isNull($taxableStreetAddress.getState_0()))) -and ($state.compareTo_1($taxableStreetAddress.getState_0()) -eq 0))) {
                    $rateNode = [DomSearchHelper]::getNode_2([TaxData]::RATE, $taxNodeChildren)
                    $taxRate = [DomNodeHelper]::getTextNodeValue_1($rateNode)
                    $taxRateFloat = [JR]::f32(([double]([JR]::f32($taxRate).floatValue_0()) * 0.01))
                    return $taxRateFloat
                }
            }
        }
        return [JR]::f32(0)
        return $null
    }
    [object] isValid_2($streetAddress_l, $storeFrontInterface_l) {
        try {
            $this.streetAddress = $streetAddress_l
            $this.storeFrontInterface = $storeFrontInterface_l
            $fileAbPath = [AbPath]::new().jinit_AbPath_2(((([URLGLOBALS]::getMainPath_0() + [FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH) + $this.storeFrontInterface.getName_0()) + $this.STATETAXPATH), $this.STATETAXFILE)
            $data = [CryptFileReader]::new().jinit_CryptFileReader_2([TransformInfoObjectConfigData]::getInstance_0().UNCRYPTED_EXTENSION, [TransformInfoObjectConfigData]::getInstance_0().ENCRYPTED_EXTENSION).get_1($fileAbPath)
            $this.document = [DomDocumentHelper]::create_1($data)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAX)) {
                $this.logUtil.putF_3(('Tax Doc: ' + [XmlDocumentHelper]::toString_1($this.document)), $this, $this.commonStrings.IS_VALID)
            }
            $country = $this.streetAddress.getCountry_0()
            $rootNode = $this.document.getElementsByTagName_1([TransformInfoObjectConfigData]::getInstance_0().NAME).item_1(0)
            $nodeList = $this.document.getElementsByTagName_1([TaxData]::NAME)
            $index = 0
            for (; ($index -lt $nodeList.getLength_0()); $index++) {
                $node = $nodeList.item_1($index)
                $taxNodeChildren = $node.getChildNodes_0()
                $streetAddressNode = [DomSearchHelper]::getNode_2([StreetAddressData]::NAME, $taxNodeChildren)
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAX)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('StreetAddress Node: ')
                    $stringBuffer.append_1($streetAddressNode.getNodeName_0())
                    $stringBuffer.append_1(' Value: ')
                    $stringBuffer.append_1($streetAddressNode.getNodeValue_0())
                    $stringBuffer.append_1(' Number Of Children: ')
                    $stringBuffer.appendint_1([JR]::d2i($streetAddressNode.getChildNodes_0().getLength_0()))
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
                }
                $taxableStreetAddress = [StreetAddress]::new().jinit_StreetAddress_1($streetAddressNode)
                $stringValidationUtil = [StringValidationUtil]::getInstance_0()
                if ((((-not $stringValidationUtil.isEmpty_1($country)) -and (-not $stringValidationUtil.isEmpty_1($taxableStreetAddress.getCountry_0()))) -and ($taxableStreetAddress.getCountry_0().compareTo_1($this.ALL) -eq 0))) {
                    return $true
                }
                if ((((-not $stringValidationUtil.isEmpty_1($country)) -and (-not $stringValidationUtil.isEmpty_1($taxableStreetAddress.getCountry_0()))) -and ($country.compareTo_1($taxableStreetAddress.getCountry_0()) -eq 0))) {
                    $state = $this.streetAddress.getState_0()
                    if ((-not [JR]::isNull($state))) {
                        return $true
                    }
                }
            }
            return $false
        } catch {
            $jcaughtN73815 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73815, [Exception])) {
                $e = $jcaughtN73815
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN73815
            }
        }
        return $null
    }
}


