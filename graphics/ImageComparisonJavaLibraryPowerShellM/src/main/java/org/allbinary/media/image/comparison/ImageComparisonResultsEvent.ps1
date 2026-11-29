# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison

class ImageComparisonResultsEvent : AllBinaryEventObject {
    [object] $imageComparisonResult = $null

    [void] initFields_ImageComparisonResultsEvent() {
    }
    [object] jinit_ImageComparisonResultsEvent_2($anyType, $imageComparisonInfo) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_ImageComparisonResultsEvent()
        $this.setImageComparisonResult_1($imageComparisonInfo)
        return $this
    }
    [object] getImageComparisonResult_0() {
        return $this.imageComparisonResult
        return $null
    }
    [void] setImageComparisonResult_1($imageComparisonResult_l) {
        $this.imageComparisonResult = $imageComparisonResult_l
    }
}


