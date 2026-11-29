# Generated Code Do Not Modify
# package org.allbinary.business.advertisement

class AdConfiguration : JObject {
    [object] $INNERACTIVE = $null
    [object] $LEADBOLT = $null
    [object] $ADMOB = $null

    [void] initFields_AdConfiguration() {
    }
    [object] jinit_AdConfiguration_1($advertIdArray) {
        $this.jinit_JObject_0()
        $this.initFields_AdConfiguration()
        $this.INNERACTIVE = $advertIdArray[0]
        $this.ADMOB = $advertIdArray[1]
        $this.LEADBOLT = $advertIdArray[2]
        return $this
    }
    [object] getValidAdSpots_0() {
        return [object[]]::new(0)
        return $null
    }
    [void] process_1($gameState) {
    }
    [void] processDemo_1($state) {
    }
    [void] setShowAds_0() {
    }
    [void] setToggleAds_1($showAds) {
    }
    [object] isShowAds_0() {
        return $true
        return $null
    }
}


