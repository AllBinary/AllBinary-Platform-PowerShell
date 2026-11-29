# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request

class RequestParams : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $map = $null
    [object] $KEY = $null
    [object] $VALUE = $null

    [void] initFields_RequestParams() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.KEY = 'Key: '
        $this.VALUE = ' Value: '
    }
    [object] jinit_RequestParams_0() {
        $this.jinit_JObject_0()
        $this.initFields_RequestParams()
        $this.logUtil.putF_3('New RequestParams Size: 0', $this, $this.commonStrings.CONSTRUCTOR)
        return $this
    }
    [object] jinit_RequestParams_1([object]$request) {
        $this.jinit_JObject_0()
        $this.initFields_RequestParams()
        $this.map = $request.getParameterMap_0()
        $this.logUtil.putF_3(('RequestParams Size: ' + [JR]::str($this.getMap_0().keySet_0().size_0())), $this, $this.commonStrings.CONSTRUCTOR)
        return $this
    }
    [object] jinit_RequestParams_1([object]$pageContext) {
        $this.jinit_JObject_0()
        $this.initFields_RequestParams()
        $this.map = $pageContext.getRequest_0().getParameterMap_0()
        $this.logUtil.putF_3(('Request Params Size: ' + [JR]::str($this.getMap_0().keySet_0().size_0())), $this, $this.commonStrings.CONSTRUCTOR)
        return $this
    }
    [void] setMap_1($map_l) {
        $this.map = $map_l
    }
    [object] getMap_0() {
        return $this.map
        return $null
    }
    [object] toXmlNode_1($document) {
        try {
            $node = $document.createElement_1([RequestData]::REQUEST)
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $keys = $this.map.keySet_0()
            $keyArray = $keys.toArray_0()
            $size = $keyArray.Length
            $i = 0
            for (; ($i -lt $size); $i++) {
                $key_l = $keyArray[$i]
                $values = $this.map.get_1($key_l)
                $stringBuffer.delete_2(0, $stringBuffer.length_0())
                $stringBuffer.append_1($this.KEY)
                $stringBuffer.append_1($key_l)
                $stringBuffer.append_1($this.VALUE)
                $stringBuffer.append_1($values[0])
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'toXmlNode(document)')
                $node.appendChild_1([ModDomHelper]::createNameValueNodes_4($document, [RequestData]::PARAMETER, [JString]::newString_1($key_l), [JString]::newString_1($values[0])))
            }
            return $node
        } catch {
            $jcaughtN70097 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70097, [Exception])) {
                $e = $jcaughtN70097
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toXmlNode(document)', $e)
            return $null
            } else {
                throw $jcaughtN70097
            }
        }
        return $null
    }
    [object] toHashMap_0() {
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $keys = $this.map.keySet_0()
        $keyArray = $keys.toArray_0()
        $size = $keyArray.Length
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $i = 0
        for (; ($i -lt $size); $i++) {
            $key_l = $keyArray[$i]
            $values = $this.map.get_1($key_l)
            $hashMap.put_2([JString]::newString_1($key_l), [JString]::newString_1($values[0]))
        }
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1('RequestParams: ')
        $stringBuffer.append_1($this.map.toString_0())
        $stringBuffer.append_1("`ntoHashMap: ")
        $stringBuffer.append_1($hashMap.toString_0())
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'toHashMap()')
        return $hashMap
        return $null
    }
}


