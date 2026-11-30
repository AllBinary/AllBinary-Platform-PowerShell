# Generated Code Do Not Modify
# package org.allbinary.media.audio

class Sound : JObject {
    static [string] $jinterfaces = ' SoundInterface Runnable '
    [object] $resource = $null
    [object] $player = $null

    [void] initFields_Sound() {
        $this.player = [NoPlayer]::NO_PLAYER
    }
    [object] jinit_Sound_1($resource_l) {
        $this.jinit_JObject_0()
        $this.initFields_Sound()
        $this.resource = $resource_l
        return $this
    }
    [object] getResource_0() {
        return $this.resource
        return $null
    }
    [object] getPlayerP_0() {
        return $this.player
        return $null
    }
    [void] setPlayerP_1($player_l) {
        $this.player = $player_l
    }
    [void] init_0() {
    }
    [object] getDuration_0() {
        return [JR]::i32(-1)
        return $null
    }
    [void] run_0() {
        try {
            $this.player.start_0()
        } catch {
            $jcaughtN67096 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67096, [Exception])) {
                $e = $jcaughtN67096
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::put_3($commonStrings.EXCEPTION, $this, $commonStrings.RUN)
            } else {
                throw $jcaughtN67096
            }
        }
    }
}


