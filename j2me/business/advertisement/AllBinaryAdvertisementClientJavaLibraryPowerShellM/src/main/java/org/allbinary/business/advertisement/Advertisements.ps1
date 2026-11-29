# Generated Code Do Not Modify
# package org.allbinary.business.advertisement

class Advertisements : JObject {
    [object] $bannerList = $null
    [object] $pageList = $null
    [object] $myRandomFactory = $null

    [void] initFields_Advertisements() {
        $this.bannerList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.pageList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.myRandomFactory = [MyRandomFactory]::getInstance_0()
    }

    [object] jinit_Advertisements_0() {
        $this.jinit_JObject_0()
        $this.initFields_Advertisements()
        return $this
    }
    [void] addPage_1($advertisementProcessorInterface) {
        if ((-not $this.pageList.contains_1($advertisementProcessorInterface))) {
            $this.pageList.add_1($advertisementProcessorInterface)
        }
    }
    [void] startRandomPage_0() {
        $size = $this.pageList.size_0()
        if (($size -gt 0)) {
            $random = $this.myRandomFactory.getAbsoluteNextInt_1($size)
            $advertisementProcessorInterface = $this.pageList.objectArray[$random]
            $advertisementProcessorInterface.start_0()
        }
    }
    [void] processRandomPage_0() {
        if ([LockedUtil]::getInstance_0().isLocked_0()) {
            $size = $this.pageList.size_0()
            if (($size -gt 0)) {
                $random = $this.myRandomFactory.getAbsoluteNextInt_1($size)
                $advertisementProcessorInterface = $this.pageList.objectArray[$random]
                $advertisementProcessorInterface.process_0()
            }
        }
    }
    [void] stopAllPage_0() {
        $index = $this.pageList.size_0()
        for (; ((--$index) -ge 0); ) {
            $advertisementProcessorInterface = $this.pageList.objectArray[$index]
            $advertisementProcessorInterface.stop_0()
        }
    }
    [void] addBanner_1($advertisementProcessorInterface) {
        if ((-not $this.bannerList.contains_1($advertisementProcessorInterface))) {
            $this.bannerList.add_1($advertisementProcessorInterface)
        }
    }
    [void] startAll_0() {
        $index = $this.bannerList.size_0()
        for (; ((--$index) -ge 0); ) {
            $advertisementProcessorInterface = $this.bannerList.objectArray[$index]
            $advertisementProcessorInterface.start_0()
        }
    }
    [void] stopAllBanner_0() {
        $index = $this.bannerList.size_0()
        for (; ((--$index) -ge 0); ) {
            $advertisementProcessorInterface = $this.bannerList.objectArray[$index]
            $advertisementProcessorInterface.stop_0()
        }
    }
    [object] getBanner_1($index) {
        $advertisementProcessorInterface = $this.bannerList.objectArray[$index]
        return $advertisementProcessorInterface
        return $null
    }
    [void] stopAll_0() {
        $this.stopAllBanner_0()
        $this.stopAllPage_0()
    }
}


