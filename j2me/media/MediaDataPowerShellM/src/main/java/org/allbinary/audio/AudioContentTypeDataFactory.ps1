# Generated Code Do Not Modify
# package org.allbinary.audio

class AudioContentTypeDataFactory : JObject {
    [object] $MIME_AUDIO_TONE = $null
    [object] $MIME_AUDIO_AMR = $null
    [object] $MIME_AUDIO_AMR_WB = $null
    [object] $MIME_AUDIO_WAV = $null
    [object] $MIME_AUDIO_MIDI = $null
    [object] $MIME_AUDIO_SP_MIDI = $null
    static [object] $instance = $null

    static AudioContentTypeDataFactory() {
        [AudioContentTypeDataFactory]::instance = [AudioContentTypeDataFactory]::new().jinit_AudioContentTypeDataFactory_0()
    }

    [void] initFields_AudioContentTypeDataFactory() {
        $this.MIME_AUDIO_TONE = [AudioContentTypeData]::new().jinit_AudioContentTypeData_1('audio/x-tone-seq')
        $this.MIME_AUDIO_AMR = [AudioContentTypeData]::new().jinit_AudioContentTypeData_1('audio/amr')
        $this.MIME_AUDIO_AMR_WB = [AudioContentTypeData]::new().jinit_AudioContentTypeData_1('audio/amr-wb')
        $this.MIME_AUDIO_WAV = [AudioContentTypeData]::new().jinit_AudioContentTypeData_1('audio/x-wav')
        $this.MIME_AUDIO_MIDI = [AudioContentTypeData]::new().jinit_AudioContentTypeData_1('audio/midi')
        $this.MIME_AUDIO_SP_MIDI = [AudioContentTypeData]::new().jinit_AudioContentTypeData_1('audio/sp-midi')
    }
    static [object] getInstance_0() {
        return [AudioContentTypeDataFactory]::instance
        return $null
    }
    [object] jinit_AudioContentTypeDataFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AudioContentTypeDataFactory()
        return $this
    }
}


