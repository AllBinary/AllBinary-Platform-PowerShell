# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

class PartnerIdentifierFileUtil : JObject {
    [object] $logUtil = $null
    [object] $FILE_NAME = $null
    static [object] $instance = $null

    static PartnerIdentifierFileUtil() {
        [PartnerIdentifierFileUtil]::instance = [PartnerIdentifierFileUtil]::new().jinit_PartnerIdentifierFileUtil_0()
    }

    [void] initFields_PartnerIdentifierFileUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.FILE_NAME = 'partner.txt'
    }

    [object] jinit_PartnerIdentifierFileUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PartnerIdentifierFileUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [PartnerIdentifierFileUtil]::instance
        return $null
    }
    [object] get_0() {
        try {
            $resourceUtil = [ResourceUtil]::getInstance_0()
            $partnerString = [StringUtil]::getInstance_0().EMPTY_STRING
            return $partnerString
        } catch {
            $jcaughtN68544 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68544, [Exception])) {
                $e = $jcaughtN68544
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET, $e)
            return [StringUtil]::getInstance_0().NULL_STRING
            } else {
                throw $jcaughtN68544
            }
        }
        return $null
    }
}


