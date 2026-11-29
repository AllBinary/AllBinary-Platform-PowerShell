# Generated Code Do Not Modify
# package org.allbinary.media.audio

class PlayerStateUtil : JObject {
    [object] $commonStrings = $null
    [object] $UNREALIZED = $null
    [object] $REALIZED = $null
    [object] $PREFETCHED = $null
    [object] $STARTED = $null
    [object] $CLOSED = $null
    static [object] $instance = $null

    static PlayerStateUtil() {
        [PlayerStateUtil]::instance = [PlayerStateUtil]::new().jinit_PlayerStateUtil_0()
    }

    [void] initFields_PlayerStateUtil() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.UNREALIZED = 'UNREALIZED'
        $this.REALIZED = 'REALIZED'
        $this.PREFETCHED = 'PREFETCHED'
        $this.STARTED = 'STARTED'
        $this.CLOSED = 'CLOSED'
    }

    [object] jinit_PlayerStateUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PlayerStateUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [PlayerStateUtil]::instance
        return $null
    }
    [object] convert_1($state) {
        if (([JR]::eq($state, [Player]::UNREALIZED))) {
            return $this.UNREALIZED
        } elseif (([JR]::eq($state, [Player]::REALIZED))) {
            return $this.REALIZED
        } elseif (([JR]::eq($state, [Player]::PREFETCHED))) {
            return $this.PREFETCHED
        } elseif (([JR]::eq($state, [Player]::STARTED))) {
            return $this.STARTED
        } elseif (([JR]::eq($state, [Player]::CLOSED))) {
            return $this.CLOSED
        }
        return $this.commonStrings.UNKNOWN
        return $null
    }
}


