# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class GameKeyEvent : AllBinaryEventObject {
    [object] $sourceId = 0
    [object] $repeated = $false
    [object] $key = 0
    [object] $gameActionKey = 0
    [object] $originalKey = 0
    static [object] $NONE = $null

    static GameKeyEvent() {
        [GameKeyEvent]::NONE = [GameKeyEvent]::new().jinit_GameKeyEvent_6([NullUtil]::getInstance_0().NULL_OBJECT, [JR]::i32(-1), [JR]::i32(-1), [JR]::i32(-1), [JR]::i32(-1), $false)
    }

    [void] initFields_GameKeyEvent() {
    }
    static [object] createEvent_3($anyType, $sourceId_l, $key_l) {
        return [GameKeyEvent]::new().jinit_GameKeyEvent_6($anyType, $sourceId_l, 0, 0, $key_l, $false)
        return $null
    }
    [object] jinit_GameKeyEvent_6($anyType, $sourceId_l, $originalKey_l, $gameActionKey_l, $key_l, $repeated_l) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_GameKeyEvent()
        $this.sourceId = $sourceId_l
        $this.setOriginalKey_1($originalKey_l)
        $this.key = $key_l
        $this.setGameActionKey_1($gameActionKey_l)
        $this.setRepeatEvents_1($repeated_l)
        return $this
    }
    [void] init_1($anyType) {
        $this.setSource_1($anyType)
    }
    [void] setRepeatEvents_1($repeated_l) {
        $this.repeated = $repeated_l
    }
    [object] hasRepeatEvents_0() {
        return $this.repeated
        return $null
    }
    [object] getKey_0() {
        return $this.key
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1("`nKey: ")
        $stringBuffer.appendint_1($this.getKey_0())
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getOriginalKey_0() {
        return $this.originalKey
        return $null
    }
    [void] setOriginalKey_1($originalKey_l) {
        $this.originalKey = $originalKey_l
    }
    [object] getGameActionKey_0() {
        return $this.gameActionKey
        return $null
    }
    [void] setGameActionKey_1($gameActionKey_l) {
        $this.gameActionKey = $gameActionKey_l
    }
    [object] getSourceId_0() {
        return $this.sourceId
        return $null
    }
}


