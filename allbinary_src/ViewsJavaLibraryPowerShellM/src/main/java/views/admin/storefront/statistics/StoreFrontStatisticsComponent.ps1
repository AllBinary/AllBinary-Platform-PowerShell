# Generated Code Do Not Modify
# package views.admin.storefront.statistics

class StoreFrontStatisticsComponent : HttpStoreComponentView {
    [object] $logUtil = $null
    [object] $newStoreFrontInterface = $null
    [object] $domNodeInterface = $null

    [void] initFields_StoreFrontStatisticsComponent() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_StoreFrontStatisticsComponent_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_StoreFrontStatisticsComponent()
        $this.newStoreFrontInterface = [StoreFrontFactory]::getInstance_1($transformInfoInterface_l.getStoreName_0())
        $this.domNodeInterface = [RealTimeStoreFrontStatisticsView]::new().jinit_RealTimeStoreFrontStatisticsView_2([RealTimeStoreFrontStatistics]::new().jinit_RealTimeStoreFrontStatistics_1($this.newStoreFrontInterface), $this.getWeblisketSession_0().getRole_0())
        return $this
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this.domNodeInterface)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN71407 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71407, [Exception])) {
                $e = $jcaughtN71407
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71407
            }
        }
        return $null
    }
}


