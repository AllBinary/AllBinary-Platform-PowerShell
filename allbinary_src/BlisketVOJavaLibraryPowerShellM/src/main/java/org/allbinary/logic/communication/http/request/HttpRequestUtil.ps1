# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request

class HttpRequestUtil : JObject {
    static [object] $instance = $null

    static HttpRequestUtil() {
        [HttpRequestUtil]::instance = [HttpRequestUtil]::new().jinit_HttpRequestUtil_0()
    }

    [void] initFields_HttpRequestUtil() {
    }
    static [object] getInstance_0() {
        return [HttpRequestUtil]::instance
        return $null
    }
    [object] jinit_HttpRequestUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_HttpRequestUtil()
        return $this
    }
    [object] getLastSeparatorIndex_1($requestPath) {
        $beginIndex = $requestPath.lastIndexOf_1([AbPathData]::getInstance_0().SEPARATOR)
        if (($beginIndex -lt 0)) {
            $beginIndex = $requestPath.lastIndexOf_1("\")
        }
        return $beginIndex
        return $null
    }
    [object] generateFileName_1($requestPath) {
        $beginIndex = $this.getLastSeparatorIndex_1($requestPath)
        if (($beginIndex -lt 0)) {
            return $requestPath
        } else {
            return $requestPath.substring_1([JR]::i32($beginIndex + 1))
        }
        return $null
    }
}


