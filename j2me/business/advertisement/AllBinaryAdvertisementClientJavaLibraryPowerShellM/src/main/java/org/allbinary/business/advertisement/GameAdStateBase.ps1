# Generated Code Do Not Modify
# package org.allbinary.business.advertisement

class GameAdStateBase : JObject {
    [object] $adConfigurationP = $null
    [object] $advertisementsP = $null
    [object] $okayToShowAdsP = $false

    [void] initFields_GameAdStateBase() {
        $this.advertisementsP = [Advertisements]::new().jinit_Advertisements_0()
    }
    [object] jinit_GameAdStateBase_1($adConfiguration) {
        $this.jinit_JObject_0()
        $this.initFields_GameAdStateBase()
        $this.adConfigurationP = $adConfiguration
        return $this
    }
    [void] initViewArray_1($viewArray) {
    }
    [void] onStart_1($anyType) {
        $this.init_0()
    }
    [void] init_0() {
    }
    [object] isShowingAtLocation_1($location) {
        return $false
        return $null
    }
    [object] isShowingAt_0() {
        return $false
        return $null
    }
    [void] show_0() {
    }
    [void] hide_0() {
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] processAdState_2($gameState, $gameType) {
    }
    [void] processPageAdState_0() {
    }
    [void] playingAdState_0() {
    }
    [void] playingAdStateWH_2($width, $height) {
    }
    [void] notPlayingAdState_0() {
    }
    [void] setGameIsReady_1($gameIsReady) {
    }
    [object] isGameIsReady_0() {
        return $false
        return $null
    }
    [object] getAdvertisements_0() {
        return $this.advertisementsP
        return $null
    }
    [object] getAdConfiguration_0() {
        return $this.adConfigurationP
        return $null
    }
    [object] isOkayToShowPageAd_0() {
        return $false
        return $null
    }
    [void] setOkayToShowAds_1($okayToShowAds) {
        $this.okayToShowAdsP = $okayToShowAds
    }
    [object] isOkayToShowAds_0() {
        return $this.okayToShowAdsP
        return $null
    }
    [object] isEnabled_0() {
        return $false
        return $null
    }
}


