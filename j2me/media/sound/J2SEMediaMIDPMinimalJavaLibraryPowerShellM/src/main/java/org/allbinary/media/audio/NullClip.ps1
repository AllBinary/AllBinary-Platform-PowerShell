# Generated Code Do Not Modify
# package org.allbinary.media.audio

class NullClip : JObject {
    static [string] $jinterfaces = ' Clip '
    static [object] $NULL_CONTROL = $null

    static NullClip() {
        [NullClip]::NULL_CONTROL = [NullJ2SEControl]::new().jinit_NullJ2SEControl_1([BooleanControl]::Type.MUTE)
    }

    [void] initFields_NullClip() {
    }

    [object] jinit_NullClip_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullClip()
        return $this
    }
    [void] open_4($format, $data, $offset, $bufferSize) {
    }
    [void] open_1($stream) {
    }
    [object] getFrameLength_0() {
        return 0
        return $null
    }
    [object] getMicrosecondLength_0() {
        return 0L
        return $null
    }
    [void] setFramePosition_1($frames) {
    }
    [void] setMicrosecondPosition_1($microseconds) {
    }
    [void] setLoopPoints_2($start, $end) {
    }
    [void] loop_1($count) {
    }
    [void] drain_0() {
    }
    [void] flush_0() {
    }
    [void] start_0() {
    }
    [void] stop_0() {
    }
    [object] isRunning_0() {
        return $false
        return $null
    }
    [object] isActive_0() {
        return $false
        return $null
    }
    [object] getFormat_0() {
        return [NullAudioFormat]::NULL_AUDIO_FORMAT
        return $null
    }
    [object] getBufferSize_0() {
        return 0
        return $null
    }
    [object] available_0() {
        return 0
        return $null
    }
    [object] getFramePosition_0() {
        return 0
        return $null
    }
    [object] getLongFramePosition_0() {
        return 0L
        return $null
    }
    [object] getMicrosecondPosition_0() {
        return 0L
        return $null
    }
    [object] getLevel_0() {
        return [JR]::f32(0.0)
        return $null
    }
    [object] getLineInfo_0() {
        return [Info]::new().jinit_Info_2([JR]::getClass($this), [NullAudioFormat]::NULL_AUDIO_FORMAT)
        return $null
    }
    [void] open_0() {
    }
    [void] close_0() {
    }
    [object] isOpen_0() {
        return $false
        return $null
    }
    [object] getControls_0() {
        return [object[]]::new(0)
        return $null
    }
    [object] isControlSupported_1($control) {
        return $false
        return $null
    }
    [object] getControl_1($control) {
        return [NullClip]::NULL_CONTROL
        return $null
    }
    [void] addLineListener_1($listener) {
    }
    [void] removeLineListener_1($listener) {
    }
}


