# Generated Code Do Not Modify
# package org.allbinary.game.multiplayer.layer

class RemoteInfo : JObject {
    static [object] $NEW_PLAYER_ID = 0
    static [object] $REMOTE_INFO = $null

    static RemoteInfo() {
        [RemoteInfo]::REMOTE_INFO = [RemoteInfo]::new().jinit_RemoteInfo_4([StringUtil]::getInstance_0().EMPTY_STRING, [JR]::i32(-1), [JR]::i32(-1), [RemoteInfo]::NEW_PLAYER_ID)
    }

    [void] initFields_RemoteInfo() {
    }
    [object] jinit_RemoteInfo_4($username, $actorSessionId, $playerInputId, $id) {
        $this.jinit_JObject_0()
        $this.initFields_RemoteInfo()
        return $this
    }
}


