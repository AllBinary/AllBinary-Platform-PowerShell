# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

class MediaIOUtil : JObject {
    static [object] $instance = $null

    static MediaIOUtil() {
        [MediaIOUtil]::instance = [MediaIOUtil]::new().jinit_MediaIOUtil_0()
    }

    [void] initFields_MediaIOUtil() {
    }

    [object] jinit_MediaIOUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_MediaIOUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [MediaIOUtil]::instance
        return $null
    }
    [object] getReaderFormatNames_0() {
        return [ImageIO]::getReaderFormatNames_0()
        return $null
    }
    [object] getWriterFormatNames_0() {
        return [ImageIO]::getWriterFormatNames_0()
        return $null
    }
}


