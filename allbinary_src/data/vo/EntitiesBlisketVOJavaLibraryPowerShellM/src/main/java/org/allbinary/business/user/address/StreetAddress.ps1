# Generated Code Do Not Modify
# package org.allbinary.business.user.address

class StreetAddress : JObject {
    [object] $logUtil = $null
    [object] $id = $null
    [object] $name = $null
    [object] $street = $null
    [object] $city = $null
    [object] $state = $null
    [object] $code = $null
    [object] $country = $null
    [object] $isDefault = $false

    [void] initFields_StreetAddress() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.isDefault = $false
    }
    [object] jinit_StreetAddress_0() {
        $this.jinit_JObject_0()
        $this.initFields_StreetAddress()
        return $this
    }
    [object] jinit_StreetAddress_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_StreetAddress()
        $nameNode = [DomSearchHelper]::getNode_2([StreetAddressData]::NAME, $node.getChildNodes_0())
        $this.name = [DomNodeHelper]::getTextNodeValue_1($nameNode)
        $streetNode = [DomSearchHelper]::getNode_2([StreetAddressData]::STREET, $node.getChildNodes_0())
        $this.street = [DomNodeHelper]::getTextNodeValue_1($streetNode)
        $cityNode = [DomSearchHelper]::getNode_2([StreetAddressData]::CITY, $node.getChildNodes_0())
        $this.city = [DomNodeHelper]::getTextNodeValue_1($cityNode)
        $stateNode = [DomSearchHelper]::getNode_2([StreetAddressData]::STATE, $node.getChildNodes_0())
        $this.state = [DomNodeHelper]::getTextNodeValue_1($stateNode)
        $codeNode = [DomSearchHelper]::getNode_2([StreetAddressData]::CODE, $node.getChildNodes_0())
        $this.code = [DomNodeHelper]::getTextNodeValue_1($codeNode)
        $countryNode = [DomSearchHelper]::getNode_2([StreetAddressData]::COUNTRY, $node.getChildNodes_0())
        $this.country = [DomNodeHelper]::getTextNodeValue_1($countryNode)
        $this.log_0()
        return $this
    }
    [object] jinit_StreetAddress_1([StreetAddress]$streetAddress) {
        $this.jinit_JObject_0()
        $this.initFields_StreetAddress()
        $this.id = $streetAddress.getId_0()
        $this.name = $streetAddress.getName_0()
        $this.street = $streetAddress.getStreet_0()
        $this.city = $streetAddress.getCity_0()
        $this.state = $streetAddress.getState_0()
        $this.code = $streetAddress.getCode_0()
        $this.country = $streetAddress.getCountry_0()
        $this.isDefault = $streetAddress.isDefault_0()
        $this.log_0()
        return $this
    }
    [object] jinit_StreetAddress_1([object]$request) {
        $this.jinit_JObject_0()
        $this.initFields_StreetAddress()
        $this.setId_1($request.getParameter_1([StreetAddressData]::ID))
        $this.setName_1($request.getParameter_1([StreetAddressData]::NAME))
        $this.setStreet_1($request.getParameter_1([StreetAddressData]::STREET))
        $this.setCity_1($request.getParameter_1([StreetAddressData]::CITY))
        $this.setState_1($request.getParameter_1([StreetAddressData]::STATE))
        $this.setCode_1($request.getParameter_1([StreetAddressData]::CODE))
        $this.setCountry_1($request.getParameter_1([StreetAddressData]::COUNTRY))
        $this.log_0()
        return $this
    }
    [object] jinit_StreetAddress_6($name_l, $street_l, $city_l, $state_l, $code_l, $country_l) {
        $this.jinit_JObject_0()
        $this.initFields_StreetAddress()
        $this.name = $name_l
        $this.street = $street_l
        $this.city = $city_l
        $this.state = $state_l
        $this.code = $code_l
        $this.country = $country_l
        $this.log_0()
        return $this
    }
    [object] jinit_StreetAddress_1([object]$address) {
        $this.jinit_JObject_0()
        $this.initFields_StreetAddress()
        $this.id = $address.get_1([StreetAddressData]::ID)
        $this.name = $address.get_1([StreetAddressData]::NAME)
        $this.street = $address.get_1([StreetAddressData]::STREET)
        $this.city = $address.get_1([StreetAddressData]::CITY)
        $this.state = $address.get_1([StreetAddressData]::STATE)
        $this.code = $address.get_1([StreetAddressData]::CODE)
        $this.country = $address.get_1([StreetAddressData]::COUNTRY)
        $def = $address.get_1([StreetAddressData]::DEFAULT)
        if (((-not [JR]::isNull($def)) -and ($def.compareTo_1([StreetAddressData]::DEFAULT) -eq 0))) {
            $this.isDefault = $true
        } else {
            $this.isDefault = $false
        }
        $this.log_0()
        return $this
    }
    [void] log_0() {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGING)) {
            $this.logUtil.putF_3(("Created Address: `n" + [JR]::str($this.toHashMap_0())), $this, 'log')
        }
    }
    [void] setId_1($id_l) {
        $this.id = $id_l
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [void] setStreet_1($value) {
        $this.street = $value
    }
    [void] setCity_1($value) {
        $this.city = $value
    }
    [void] setState_1($value) {
        $this.state = $value
    }
    [void] setCode_1($value) {
        $this.code = $value
    }
    [void] setCountry_1($value) {
        $this.country = $value
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getStreet_0() {
        return $this.street
        return $null
    }
    [object] getCity_0() {
        return $this.city
        return $null
    }
    [object] getState_0() {
        return $this.state
        return $null
    }
    [object] getCode_0() {
        return $this.code
        return $null
    }
    [object] getCountry_0() {
        return $this.country
        return $null
    }
    [object] getId_0() {
        return $this.id
        return $null
    }
    [object] isDefault_0() {
        return $this.isDefault
        return $null
    }
    [object] isEmpty_0() {
        $EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        if ((((((((((((([JR]::isNull($this.getName_0())) -and ($this.getName_0().compareTo_1($EMPTY_STRING) -eq 0)) -and ([JR]::isNull($this.getStreet_0()))) -and ($this.getStreet_0().compareTo_1($EMPTY_STRING) -eq 0)) -and ([JR]::isNull($this.getCity_0()))) -and ($this.getCity_0().compareTo_1($EMPTY_STRING) -eq 0)) -and ([JR]::isNull($this.getState_0()))) -and ($this.getState_0().compareTo_1($EMPTY_STRING) -eq 0)) -and ([JR]::isNull($this.getCode_0()))) -and ($this.getCode_0().compareTo_1($EMPTY_STRING) -eq 0)) -and ([JR]::isNull($this.getCountry_0()))) -and ($this.getCountry_0().compareTo_1($EMPTY_STRING) -eq 0))) {
            return $true
        }
        return $false
        return $null
    }
    [object] isValid_0() {
        $EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        if ((((((((((((([JR]::isNull($this.getName_0())) -or ($this.getName_0().compareTo_1($EMPTY_STRING) -eq 0)) -or ([JR]::isNull($this.getStreet_0()))) -or ($this.getStreet_0().compareTo_1($EMPTY_STRING) -eq 0)) -or ([JR]::isNull($this.getCity_0()))) -or ($this.getCity_0().compareTo_1($EMPTY_STRING) -eq 0)) -or ([JR]::isNull($this.getState_0()))) -or ($this.getState_0().compareTo_1($EMPTY_STRING) -eq 0)) -or ([JR]::isNull($this.getCode_0()))) -or ($this.getCode_0().compareTo_1($EMPTY_STRING) -eq 0)) -or ([JR]::isNull($this.getCountry_0()))) -or ($this.getCountry_0().compareTo_1($EMPTY_STRING) -eq 0))) {
            return $false
        }
        return $true
        return $null
    }
    [object] validationInfo_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Address Failed To Validate - All fields must contain data.<br></br>')
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ((-not $stringValidationUtil.isValidRequired_3($this.getName_0(), [StreetAddressData]::MIN, [StreetAddressData]::MAX))) {
            $stringBuffer.append_1('Please enter a valid name')
            $stringBuffer.append_1('<br></br>')
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.getStreet_0(), [StreetAddressData]::MIN, [StreetAddressData]::MAX))) {
            $stringBuffer.append_1('Please enter a valid street')
            $stringBuffer.append_1('<br></br>')
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.getCity_0(), [StreetAddressData]::MIN, [StreetAddressData]::MAX))) {
            $stringBuffer.append_1('Please enter a valid city')
            $stringBuffer.append_1('<br></br>')
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.getState_0(), [StreetAddressData]::MIN, [StreetAddressData]::MAX))) {
            $stringBuffer.append_1('Please enter a valid state')
            $stringBuffer.append_1('<br></br>')
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.getCode_0(), [StreetAddressData]::MIN, [StreetAddressData]::MAX))) {
            $stringBuffer.append_1('Please enter a valid zipcode')
            $stringBuffer.append_1('<br></br>')
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.getCountry_0(), [StreetAddressData]::MIN, [StreetAddressData]::MAX))) {
            $stringBuffer.append_1('Please enter a valid country')
            $stringBuffer.append_1('<br></br>')
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] toValidationInfoDoc_0() {
        return $null
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        try {
            $node = $document.createElement_1([StreetAddressData]::FORM)
            $node.appendChild_1($this.toXmlNode_1($document))
            return $node
        } catch {
            $jcaughtN76846 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76846, [Exception])) {
                $e = $jcaughtN76846
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLLOGGINGERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'toValidationInfoNode', $e)
            }
            return $null
            } else {
                throw $jcaughtN76846
            }
        }
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([StreetAddressData]::ID, $this.id)
        $hashMap.put_2([StreetAddressData]::NAME, $this.name)
        $hashMap.put_2([StreetAddressData]::STREET, $this.street)
        $hashMap.put_2([StreetAddressData]::CITY, $this.city)
        $hashMap.put_2([StreetAddressData]::STATE, $this.state)
        $hashMap.put_2([StreetAddressData]::CODE, $this.code)
        $hashMap.put_2([StreetAddressData]::COUNTRY, $this.country)
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $stringUtil = [StringUtil]::getInstance_0()
        $hashMap = $this.toHashMap_0()
        $keySet = $hashMap.keySet_0()
        $keyArray = $keySet.toArray_0()
        $size = $keyArray.Length
        $node = $document.createElement_1([StreetAddressData]::ADDRESS)
        $i = 0
        for (; ($i -lt $size); $i++) {
            $name_l = $keyArray[$i]
            $value = $stringUtil.getNonNull_1($hashMap.get_1($name_l))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, $name_l, $value))
        }
        return $node
        return $null
    }
}


