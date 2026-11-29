# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http

class AcceptableResponseGenerator : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static AcceptableResponseGenerator() {
        [AcceptableResponseGenerator]::instance = [AcceptableResponseGenerator]::new().jinit_AcceptableResponseGenerator_0()
    }

    [void] initFields_AcceptableResponseGenerator() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [AcceptableResponseGenerator]::instance
        return $null
    }
    [object] jinit_AcceptableResponseGenerator_0() {
        $this.jinit_JObject_0()
        $this.initFields_AcceptableResponseGenerator()
        return $this
    }
    [object] get_1($httpServletRequest) {
        $commonStrings = [CommonStrings]::getInstance_0()
        try {
            $acceptableResponseUtil = [AcceptableResponseUtil]::getInstance_0()
            $acceptable = $httpServletRequest.getHeader_1('accept')
            $result = $acceptableResponseUtil.getTagName_1(0)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTP)) {
                $this.logUtil.putF_3(('Request Type: ' + $acceptable), $this, $commonStrings.GET)
            }
            if ((-not [JR]::isNull($acceptable))) {
                $size = $acceptableResponseUtil.size_0()
                $index = 0
                for (; ($index -lt $size); $index++) {
                    if (($acceptable.compareTo_1($acceptableResponseUtil.get_1($index)) -eq 0)) {
                        $result = $acceptableResponseUtil.getTagName_1($index)
                    }
                }
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTP)) {
                $this.logUtil.putF_3(('Response Type: ' + $result), $this, $commonStrings.GET)
            }
            return $result
        } catch {
            $jcaughtN68404 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68404, [Exception])) {
                $e = $jcaughtN68404
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET, $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN68404
            }
        }
        return $null
    }
}


