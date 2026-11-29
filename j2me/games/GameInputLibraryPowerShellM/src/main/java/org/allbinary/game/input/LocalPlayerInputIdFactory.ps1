# Generated Code Do Not Modify
# package org.allbinary.game.input

class LocalPlayerInputIdFactory : JObject {
    [object] $logUtil = $null
    [object] $MAX_NUMBER_OF_PLAYERS = 0
    [object] $MAX_FAST_DEVICEID = 0
    [object] $deviceIdToplayerId = $null
    [object] $playerIdToDeviceId = $null
    [object] $playersInPlay = $null
    [object] $totalDevicesMapped = 0
    static [object] $instance = $null

    static LocalPlayerInputIdFactory() {
        [LocalPlayerInputIdFactory]::instance = [LocalPlayerInputIdFactory]::new().jinit_LocalPlayerInputIdFactory_0()
    }

    [void] initFields_LocalPlayerInputIdFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.MAX_NUMBER_OF_PLAYERS = 6
        $this.MAX_FAST_DEVICEID = 65
        $this.deviceIdToplayerId = [int[]]::new($this.MAX_FAST_DEVICEID)
        $this.playerIdToDeviceId = [int[]]::new($this.MAX_NUMBER_OF_PLAYERS)
        $this.playersInPlay = [bool[]]::new($this.MAX_NUMBER_OF_PLAYERS)
        $this.totalDevicesMapped = 0
    }
    [object] jinit_LocalPlayerInputIdFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LocalPlayerInputIdFactory()
        $index = [JR]::i32($this.deviceIdToplayerId.Length - 1)
        for (; ($index -ge 0); $index--) {
            $this.deviceIdToplayerId[$index] = [JR]::i32(-1)
        }
        return $this
    }
    static [object] getInstance_0() {
        return [LocalPlayerInputIdFactory]::instance
        return $null
    }
    [object] getDeviceId_1($playerInputId) {
        return $this.playerIdToDeviceId[$playerInputId]
        return $null
    }
    [object] getPlayerForDevice_1($deviceId) {
        $index = 0
        if (($deviceId -lt $this.MAX_FAST_DEVICEID)) {
            $playerInputId = $this.deviceIdToplayerId[$deviceId]
            if (($playerInputId -ne [JR]::i32(-1))) {
                return $playerInputId
            }
        } else {
            $index = [JR]::i32($this.totalDevicesMapped - 1)
            for (; ($index -ge 0); $index--) {
                if (($this.playerIdToDeviceId[$index] -eq $deviceId)) {
                    return $index
                }
            }
        }
        $index = $this.totalDevicesMapped
        if (($deviceId -lt $this.MAX_FAST_DEVICEID)) {
            $this.deviceIdToplayerId[$deviceId] = $index
        } else {
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Added DeviceId: ').appendint_1($deviceId).append_1(' beyond fast Id list').toString_0(), $this, 'getPlayerForDevice')
        }
        $this.playerIdToDeviceId[$index] = $deviceId
        [AnalogLocationInputFactory]::getInstance_0().addPlayer_1($this.totalDevicesMapped)
        $this.totalDevicesMapped++
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Added DeviceId: ').appendint_1($deviceId).append_1(' at: ').appendint_1($index).append_1(' Total: ').appendint_1($this.totalDevicesMapped).toString_0(), $this, 'getPlayerForDevice')
        return $index
        return $null
    }
    [object] getTotalDevicesInPlay_0() {
        $total = 0
        $index = [JR]::i32($this.totalDevicesMapped - 1)
        for (; ($index -ge 0); $index--) {
            if (($this.playersInPlay[$index] -eq $true)) {
                $total++
            }
        }
        return $total
        return $null
    }
    [object] isPlayerInPlay_1($playerInputId) {
        return $this.playersInPlay[$playerInputId]
        return $null
    }
    [void] setPlayerInPlay_1($playerInputId) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Setting PlayerInPlay with playerInputId: ').appendint_1($playerInputId).toString_0(), $this, 'setPlayerInPlay')
        $this.playersInPlay[$playerInputId] = $true
    }
    [void] setPlayerOutOfPlay_1($playerInputId) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Setting PlayerOutOfPlay with playerInputId: ').appendint_1($playerInputId).toString_0(), $this, 'setPlayerOutOfPlay')
        $this.playersInPlay[$playerInputId] = $false
    }
    [object] getPlayersInPlay_0() {
        return $this.playersInPlay
        return $null
    }
}


