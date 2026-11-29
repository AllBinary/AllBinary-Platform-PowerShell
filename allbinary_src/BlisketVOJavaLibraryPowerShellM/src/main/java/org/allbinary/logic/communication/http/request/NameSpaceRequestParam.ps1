# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request

class NameSpaceRequestParam : JObject {
    [object] $logUtil = $null
    [object] $nameSpaceVector = $null
    [object] $nameSpacePropertiesHashMap = $null
    [object] $value = $null

    [void] initFields_NameSpaceRequestParam() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NameSpaceRequestParam_2($nameSpace, $value_l) {
        $this.jinit_JObject_0()
        $this.initFields_NameSpaceRequestParam()
        $this.nameSpaceVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.nameSpacePropertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $this.value = $value_l
        $beginIndex = $nameSpace.indexOf_1([NameSpaceRequestParamData]::NAME)
        if (($beginIndex -lt 0)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Not a NameSpaceRequest'))
        }
        $packages = $nameSpace.substring_1([JR]::i32([JR]::i32($beginIndex + [NameSpaceRequestParamData]::NAME.length_0()) + [NameSpaceRequestParamData]::SEP.length_0()))
        $sepTokenizer = [Tokenizer]::new().jinit_Tokenizer_1([NameSpaceRequestParamData]::SEP)
        $nameSpaceWithPropertiesVector = $sepTokenizer.getTokensFromString_2($packages, [BasicArrayListD]::new().jinit_BasicArrayListD_0())
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3(("`nSep Tokens: " + $nameSpaceWithPropertiesVector.toString_0()), $this, 'NameSpaceRequestParam()')
        }
        $nameSpaceAndPropertiesTokenizer = [Tokenizer]::new().jinit_Tokenizer_1([NameSpaceRequestParamData]::PROPERTIES)
        $packageIndex = 0
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $index = 0
        $size = $nameSpaceWithPropertiesVector.size_0()
        while (($index -lt $size)) {
            $nameSpaceWithProperties = $nameSpaceWithPropertiesVector.get_1(($index++))
            $list.clear_0()
            $nameSpaceAndPropertiesVector = $nameSpaceAndPropertiesTokenizer.getTokensFromString_2($nameSpaceWithProperties, $list)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                $this.logUtil.putF_3(("`nPackageName and PackageName Properties Tokens: " + $nameSpaceAndPropertiesVector.toString_0()), $this, 'NameSpaceRequestParam()')
            }
            if (($nameSpaceAndPropertiesVector.size_0() -gt 0)) {
                $packageName = $nameSpaceAndPropertiesVector.get_1(0)
                if (([JR]::isNull($packageName))) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1('Package Name Is Null'))
                }
                $this.nameSpaceVector.add_1($packageName)
                if (($nameSpaceAndPropertiesVector.size_0() -gt 1)) {
                    $properties = $nameSpaceAndPropertiesVector.get_1(1)
                    $packagePropertiesHashMap = $this.generatePackagePropertiesHashMap_1($properties)
                    $this.nameSpacePropertiesHashMap.put_2([JInteger]::toString_1($packageIndex), $packagePropertiesHashMap)
                }
                $packageIndex++
            }
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3(('NameSpace: ' + $this.nameSpaceVector.toString_0()), $this, 'NameSpaceRequestParam()')
        }
        return $this
    }
    [object] getPackages_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3(('NameSpace: ' + $this.nameSpaceVector.toString_0()), $this, 'getPackages()')
        }
        return $this.nameSpaceVector
        return $null
    }
    [object] getPackageProperties_1($packageIndex) {
        $packagePropertiesHashMap = $this.nameSpacePropertiesHashMap.get_1([JInteger]::toString_1($packageIndex))
        if (([JR]::isNull($packagePropertiesHashMap))) {
            $packagePropertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3(('Package Properties: ' + $packagePropertiesHashMap.toString_0()), $this, 'getPackagesProperties()')
        }
        return $packagePropertiesHashMap
        return $null
    }
    [object] getValue_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $this.logUtil.putF_3(("`nValue: " + $this.value), $this, 'getValue()')
        }
        return $this.value
        return $null
    }
    [object] generatePackagePropertiesHashMap_1($properties) {
        $propertiesTokenizer = [Tokenizer]::new().jinit_Tokenizer_1([NameSpaceRequestParamData]::PROPERTIESSEPARATOR)
        $packagePropertiesHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $propertyVector = $propertiesTokenizer.getTokensFromString_2($properties, [BasicArrayListD]::new().jinit_BasicArrayListD_0())
        $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $propertyTokenizer = [Tokenizer]::new().jinit_Tokenizer_1([HtmlNameMathData]::getInstance_0().EQUALS)
        $index = 0
        $size = $propertyVector.size_0()
        while (($index -lt $size)) {
            $property = $propertyVector.get_1($index)
            $list.clear_0()
            $propertyNameValueVector = $propertyTokenizer.getTokensFromString_2($property, $list)
            $index2 = 0
            while (($index2 -lt $propertyNameValueVector.size_0())) {
                $propertyName = $propertyNameValueVector.get_1(($index2++))
                if (($propertyNameValueVector.size_0() -gt 1)) {
                    $propertyValue = $propertyNameValueVector.get_1(($index2++))
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                        $this.logUtil.putF_3(((("`nProperty Name: " + $propertyName) + "`nProperty Value: ") + $propertyValue), $this, 'generatePackagePropertiesHashMap()')
                    }
                    $packagePropertiesHashMap.put_2($propertyName, $propertyValue)
                } else {
                    $packagePropertiesHashMap.put_2($propertyName, [StringUtil]::getInstance_0().EMPTY_STRING)
                }
            }
        }
        return $packagePropertiesHashMap
        return $null
    }
}


