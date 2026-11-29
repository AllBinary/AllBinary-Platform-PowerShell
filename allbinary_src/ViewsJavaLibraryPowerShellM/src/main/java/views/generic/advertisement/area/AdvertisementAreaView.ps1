# Generated Code Do Not Modify
# package views.generic.advertisement.area

class AdvertisementAreaView : HttpStoreComponentView {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $logUtil = $null
    [object] $advertisementAreaName = $null

    [void] initFields_AdvertisementAreaView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AdvertisementAreaView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_AdvertisementAreaView()
        $this.advertisementAreaName = $this.getPropertiesHashMap_0().get_1([AdvertisementAreaData]::getInstance_0().NAME)
        return $this
    }
    [object] toXmlNode_1($document) {
        try {
            $advertisementAreasEntityInterface = [AdvertisementAreasEntityFactory]::getInstance_0()
            $advertisementAreaInterface = $advertisementAreasEntityInterface.get_2($this.getTransformInfoInterface_0().getStoreName_0(), $this.advertisementAreaName)
            return $null
        } catch {
            $jcaughtN70469 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70469, [Exception])) {
                $e = $jcaughtN70469
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70469
            }
        }
        return $null
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN70898 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70898, [Exception])) {
                $e = $jcaughtN70898
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70898
            }
        }
        return $null
    }
}


