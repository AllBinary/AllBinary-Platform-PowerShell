# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

class MediaTypeData : JObject {
    [object] $RESIZABLE_MEDIA = $null
    [object] $NOT_RESIZABLE_MEDIA = $null
    static [object] $instance = $null

    static MediaTypeData() {
        [MediaTypeData]::instance = [MediaTypeData]::new().jinit_MediaTypeData_0()
    }

    [void] initFields_MediaTypeData() {
        $this.RESIZABLE_MEDIA = 'RESIZABLE_MEDIA'
        $this.NOT_RESIZABLE_MEDIA = 'NOT_RESIZABLE_MEDIA'
    }
    static [object] getInstance_0() {
        return [MediaTypeData]::instance
        return $null
    }
    [object] jinit_MediaTypeData_0() {
        $this.jinit_JObject_0()
        $this.initFields_MediaTypeData()
        return $this
    }
}


