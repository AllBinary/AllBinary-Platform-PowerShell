# Generated Code Do Not Modify
# package org.allbinary.media.audio

class NullAudioFormat : JObject {
    static [object] $NULL_AUDIO_FORMAT = $null

    static NullAudioFormat() {
        [NullAudioFormat]::NULL_AUDIO_FORMAT = [AudioFormat]::new().jinit_AudioFormat_7([AudioFormat]::Encoding.PCM_UNSIGNED, [JR]::f32(0.0), 0, 0, 0, [JR]::f32(0.0), $false)
    }

    [void] initFields_NullAudioFormat() {
    }

    [object] jinit_NullAudioFormat_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullAudioFormat()
        return $this
    }
}


