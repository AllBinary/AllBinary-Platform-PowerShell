# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

class LogoValidation : Validation {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $logoFileItem = $null
    [object] $logoAbPath = $null
    [object] $logoFile = $null
    [object] $isFile = $false

    [void] initFields_LogoValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_LogoValidation_0() {
        $this.jinit_Validation_0()
        $this.initFields_LogoValidation()
        $this.isFile = $false
        $this.logoAbPath = $null
        $this.logoFile = $null
        return $this
    }
    [object] jinit_LogoValidation_1([object]$node) {
        $this.jinit_Validation_0()
        $this.initFields_LogoValidation()
        $this.isFile = $false
        $this.logoAbPath = [AbPath]::new().jinit_AbPath_2([DomSearchHelper]::getNode_2([LogoData]::getInstance_0().IMAGEPATH, $node.getChildNodes_0()).getNodeValue_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.logoFile = [DomSearchHelper]::getNode_2([LogoData]::getInstance_0().IMAGEFILENAME, $node.getChildNodes_0()).getNodeValue_0()
        return $this
    }
    [object] jinit_LogoValidation_1([object]$hashMap) {
        $this.jinit_Validation_0()
        $this.initFields_LogoValidation()
        $this.isFile = $true
        $this.getFormData_1($hashMap)
        return $this
    }
    [void] getFormData_1($hashMap) {
        $this.logoFileItem = $hashMap.get_1([LogoData]::getInstance_0().IMAGE)
        $this.logoAbPath = [AbPath]::new().jinit_AbPath_2($hashMap.get_1([LogoData]::getInstance_0().IMAGEPATH), [StringUtil]::getInstance_0().EMPTY_STRING)
        if ((-not [JR]::isNull($this.logoFileItem))) {
            $this.logoFile = [HttpRequestUtil]::getInstance_0().generateFileName_1($this.logoFileItem.getName_0())
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('HashMap: ')
            $stringBuffer.append_1($hashMap.toString_0())
            $stringBuffer.append_1("`nLogoFileName: ")
            $stringBuffer.append_1($this.logoFile)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'getFormData()')
        }
    }
    [object] isValid_0() {
        try {
            $valid = $true
            $fileData = [FileData]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('LogoValidation', $this, $this.commonStrings.IS_VALID)
            }
            if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($this.logoAbPath.toString_0(), 0, 512))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3(('logoPath is invalid: ' + $this.logoAbPath.toString_0()), $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($this.logoFile, $fileData.MINLEN, $fileData.MAXLEN))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3(('logoFile is invalid: ' + $this.logoFile), $this, $this.commonStrings.IS_VALID)
                }
                return $false
            }
            if ($this.isFile) {
                if (([JR]::isNull($this.logoFileItem))) {
                    return $false
                }
                if ((($this.logoFileItem.getSize_0() -gt $fileData.MAXIMAGEFILESIZE) -or ($this.logoFileItem.getSize_0() -lt $fileData.MINIMAGEFILESIZE))) {
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                        $this.logUtil.putF_3(((('Image File Is Not The Right Size. ' + [JR]::str($fileData.MINIMAGEFILESIZE)) + '< > ') + [JR]::str($fileData.MAXIMAGEFILESIZE)), $this, $this.commonStrings.IS_VALID)
                    }
                    return $false
                }
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Logo Validation: ' + [JR]::str($valid)), $this, $this.commonStrings.IS_VALID)
            }
            return $valid
        } catch {
            $jcaughtN72456 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72456, [Exception])) {
                $e = $jcaughtN72456
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN72456
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Logo is not valid.')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN73830 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73830, [Exception])) {
                $e = $jcaughtN73830
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN73830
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
        $stringUtil = [StringUtil]::getInstance_0()
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([LogoData]::getInstance_0().IMAGE, $stringUtil.EMPTY_STRING)
        if ((-not [JR]::isNull($this.logoFile))) {
            $hashMap.put_2([LogoData]::getInstance_0().IMAGEPATH, $this.logoAbPath.toString_0())
            $hashMap.put_2([LogoData]::getInstance_0().IMAGEFILENAME, $this.logoFile)
        } else {
            $hashMap.put_2([LogoData]::getInstance_0().IMAGEPATH, $null)
            $hashMap.put_2([LogoData]::getInstance_0().IMAGEFILENAME, $this.logoFile)
        }
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $hashMap = $this.toHashMap_0()
        return [ModDomHelper]::createNameValueNodes_3($document, [LogoData]::getInstance_0().NAME, $hashMap)
        return $null
    }
    [void] processLogoFile_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Processing logoFile: ')
            $stringBuffer.append_1($this.logoAbPath.toString_0())
            $stringBuffer.append_1($this.logoFile)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'processLogoFile()')
        }
        [LogoImageFileUtil]::new().jinit_LogoImageFileUtil_2($this.logoAbPath, $this.logoFile).saveFiles_1($this.logoFileItem)
    }
}


