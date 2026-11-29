# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http

class AcceptableResponse : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null

    [void] initFields_AcceptableResponse() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_AcceptableResponse_3($candidate, $tagName, $index) {
        $this.jinit_JObject_0()
        $this.initFields_AcceptableResponse()
        $this.logUtil.putF_3($tagName, $this, $this.commonStrings.CONSTRUCTOR)
        $acceptableResponseUtil = [AcceptableResponseUtil]::getInstance_0()
        $acceptableResponseUtil.candidateVector.addAt_2($index, $candidate)
        $acceptableResponseUtil.tagNameVector.addAt_2($index, $tagName)
        return $this
    }
}


