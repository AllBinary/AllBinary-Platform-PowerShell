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
            $inputStream = $resourceUtil.getResourceAsStream_1($this.FILE_NAME)
            $inputStreamReader = [InputStreamReader]::new().jinit_InputStreamReader_1($inputStream)
            $chars = [int[]]::new(30)
            $size = $inputStreamReader.read_1($chars)
            $partnerString = [StringUtil]::getInstance_0().EMPTY_STRING
            if (($size -gt 0)) {
                $partnerString = [JString]::newString_3($chars, 0, $size)
            }
            $inputStreamReader.close_0()
            return $partnerString
        } catch {
            $jcaughtN66589 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN66589, [Exception])) {
                $e = $jcaughtN66589
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET, $e)
            return [StringUtil]::getInstance_0().NULL_STRING
            } else {
                throw $jcaughtN66589
            }
        }
        return $null
    }
}


