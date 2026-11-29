# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

class MediaData : JObject {
    [object] $name = $null
    [object] $type = $null
    [object] $extension = $null
    static [object] $hashMap = $null

    static MediaData() {
        [MediaData]::hashMap = [StdUtil]::getInstance_0().createHashMap_0()
    }

    [void] initFields_MediaData() {
    }
    [object] jinit_MediaData_1($a_Name) {
        $this.jinit_JObject_0()
        $this.initFields_MediaData()
        $this.name = $a_Name
        $this.extension = ('.' + $this.name)
        $this.type = [MediaTypeData]::getInstance_0().NOT_RESIZABLE_MEDIA
        [MediaData]::hashMap.put_2($a_Name, $this)
        return $this
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getType_0() {
        return $this.type
        return $null
    }
    [object] getExtension_0() {
        return $this.extension
        return $null
    }
    [object] isConvertableTo_1($mediaData) {
        if ((([JR]::eq($this, [MediaDataFactory]::getInstance_0().GIF)) -and ([JR]::eq($mediaData, [MediaDataFactory]::getInstance_0().JPG)))) {
            return $true
        }
        return $false
        return $null
    }
    [object] toString_0() {
        return $this.getName_0()
        return $null
    }
    static [object] get_1($a_Name) {
        $mediaData = [MediaData]::hashMap.get_1($a_Name)
        if ((-not [JR]::isNull($mediaData))) {
            return $mediaData
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Such MediaData'))
        }
        return $null
    }
    static [object] getDefault_0() {
        return [MediaDataFactory]::getInstance_0().JPG
        return $null
    }
    static [object] toHashMap_0() {
        return [MediaData]::hashMap
        return $null
    }
}


