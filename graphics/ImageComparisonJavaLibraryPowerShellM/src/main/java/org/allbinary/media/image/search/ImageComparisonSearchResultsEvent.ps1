# Generated Code Do Not Modify
# package org.allbinary.media.image.search

class ImageComparisonSearchResultsEvent : AllBinaryEventObject {
    [object] $imageComparisonSearch = $null

    [void] initFields_ImageComparisonSearchResultsEvent() {
    }
    [object] jinit_ImageComparisonSearchResultsEvent_2($anyType, $imageComparisonSearch_l) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_ImageComparisonSearchResultsEvent()
        $this.setImageComparisonSearch_1($imageComparisonSearch_l)
        return $this
    }
    [object] getImageComparisonSearch_0() {
        return $this.imageComparisonSearch
        return $null
    }
    [void] setImageComparisonSearch_1($imageComparisonSearch_l) {
        $this.imageComparisonSearch = $imageComparisonSearch_l
    }
}


