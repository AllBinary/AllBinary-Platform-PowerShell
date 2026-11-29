# Generated Code Do Not Modify
# package org.allbinary.game.layer.resources

class BasicGameResources : JObject {
    [object] $logUtil = $null
    [object] $RESOURCE = $null
    [object] $RESOURCE_DESTROY = $null
    static [object] $stringBuffer = $null

    static BasicGameResources() {
        [BasicGameResources]::stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
    }

    [void] initFields_BasicGameResources() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.RESOURCE = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.RESOURCE_DESTROY = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_BasicGameResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicGameResources()
        return $this
    }
    [void] init_2($ROOT, $SIZE) {
        try {
            $scale = [GameConfigurationCentral]::getInstance_0().SCALE.getValue_0().intValue_0()
            if ((($scale -gt 1) -and ([JR]::i32($scale - 1) -lt $SIZE.Length))) {
                $this.append_2($ROOT, $SIZE[[JR]::i32($scale - 1)])
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1('Invalid Value: ').appendint_1($scale).toString_0()))
            }
        } catch {
            $jcaughtN68063 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68063, [Exception])) {
                $e = $jcaughtN68063
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.INIT, $e)
            } else {
                throw $jcaughtN68063
            }
        }
    }
    [void] append_2($ROOT, $sizeString) {
        $DESTROY = '_destroy'
        $string = $this.getString_0()
        [BasicGameResources]::stringBuffer.delete_2(0, [BasicGameResources]::stringBuffer.length_0())
        [BasicGameResources]::stringBuffer.append_1($ROOT)
        [BasicGameResources]::stringBuffer.append_1($string)
        [BasicGameResources]::stringBuffer.append_1($sizeString)
        $this.RESOURCE = [BasicGameResources]::stringBuffer.toString_0()
        [BasicGameResources]::stringBuffer.delete_2(0, [BasicGameResources]::stringBuffer.length_0())
        [BasicGameResources]::stringBuffer.append_1($ROOT)
        [BasicGameResources]::stringBuffer.append_1($DESTROY)
        [BasicGameResources]::stringBuffer.append_1($string)
        [BasicGameResources]::stringBuffer.append_1($sizeString)
        $this.RESOURCE_DESTROY = [BasicGameResources]::stringBuffer.toString_0()
    }
    [object] getString_0() {
        return [GameGraphicsResourceUtil]::getInstance_0().getName_0()
        return $null
    }
}


