# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp

class EmailsNotUsed : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $emailInfoVector = $null

    [void] initFields_EmailsNotUsed() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_EmailsNotUsed_0() {
        $this.jinit_JObject_0()
        $this.initFields_EmailsNotUsed()
        $this.emailInfoVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENT)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, 'toXmlNode')
            }
            $node = $document.createElement_1([EmailData]::NAME)
            $size = $this.emailInfoVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $email = $this.emailInfoVector.get_1($index)
                $emailNode = $email.toXmlNode_1($document)
                if ((-not [JR]::isNull($emailNode))) {
                    $node.appendChild_1($emailNode)
                }
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().PAYMENT)) {
                $this.logUtil.putF_3($this.commonStrings.END, $this, 'toXmlNode()')
            }
            return $node
        } catch {
            $jcaughtN70532 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70532, [Exception])) {
                $e = $jcaughtN70532
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'toXmlNode()', $e)
            }
            $error_ = 'Error Processing Order.  Please contact us if error persists.<p/>'
            return [BasicErrorNodeUtil]::get_2($document, $error_)
            } else {
                throw $jcaughtN70532
            }
        }
        return $null
    }
}


