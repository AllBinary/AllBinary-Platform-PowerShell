# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.event

class GameNotificationEvent : AllBinaryEventObject {
    [object] $string = $null
    [object] $seconds = $null
    [object] $basicColor = $null
    [object] $removeable = $null

    [void] initFields_GameNotificationEvent() {
        $this.string = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.basicColor = [BasicColorFactory]::getInstance_0().BLACK
    }
    [object] jinit_GameNotificationEvent_5($anyType, $string_l, $seconds_l, $basicColor_l, $permanent) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_GameNotificationEvent()
        $this.setString_1($string_l)
        $this.seconds = $seconds_l
        $this.setBasicColorP_1($basicColor_l)
        $this.removeable = $permanent
        return $this
    }
    [object] getString_0() {
        return $this.string
        return $null
    }
    [object] getSeconds_0() {
        return $this.seconds
        return $null
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
    [object] getPermanent_0() {
        return $this.removeable
        return $null
    }
    [void] setString_1($string_l) {
        $this.string = $string_l
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
    }
}


