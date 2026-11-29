# Generated Code Do Not Modify
# package org.allbinary.media.audio

class PlayerQueue : JObject {
    [object] $commonStrings = $null
    [object] $list = $null
    [object] $max = 0
    static [object] $TOTAL = 'Sounds In Queue: '

    [void] initFields_PlayerQueue() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_PlayerQueue_1($max_l) {
        $this.jinit_JObject_0()
        $this.initFields_PlayerQueue()
        $this.max = $max_l
        return $this
    }
    [void] add_1($sound) {
        try {
            if ((-not $this.list.contains_1($sound))) {
                $this.list.add_1($sound)
            }
        } catch {
            $jcaughtN67767 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67767, [Exception])) {
                $e = $jcaughtN67767
            [PreLogUtil]::put_3($this.commonStrings.EXCEPTION, $this, $this.commonStrings.ADD)
            } else {
                throw $jcaughtN67767
            }
        }
    }
    [object] process_0() {
        $sound = [NoSound]::getInstance_0()
        try {
            $played = $false
            if (($this.list.size_0() -gt 0)) {
                $sound = $this.list.removeAt_1(0)
                if ((-not [JR]::isNull($sound))) {
                    $sound.getPlayerP_0().start_0()
                }
                while (($this.list.size_0() -gt $this.max)) {
                    $this.list.removeAt_1(0)
                }
                $played = $true
            }
            return $played
        } catch {
            $jcaughtN68045 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68045, [Exception])) {
                $e = $jcaughtN68045
            $resource = [StringUtil]::getInstance_0().EMPTY_STRING
            if ((-not [JR]::isNull($sound))) {
                $resource = $sound.getResource_0()
            }
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.EXCEPTION_LABEL).append_1($resource).toString_0(), $this, $this.commonStrings.PROCESS)
            return $false
            } else {
                throw $jcaughtN68045
            }
        }
        return $null
    }
    [void] clear_0() {
        $this.list.clear_0()
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1([PlayerQueue]::TOTAL).appendint_1($this.list.size_0()).toString_0()
        return $null
    }
}


