# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads

class DownloadItemsEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static DownloadItemsEntityFactory() {
        [DownloadItemsEntityFactory]::instance = [DownloadItemsEntityFactory]::new().jinit_DownloadItemsEntityFactory_0()
    }

    [void] initFields_DownloadItemsEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [DownloadItemsEntityFactory]::instance
        return $null
    }
    [object] jinit_DownloadItemsEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_DownloadItemsEntityFactory()
        return $this
    }
    [object] getDownloadItemsEntityInstance_0() {
        try {
            return [DownloadItemsEntity]::new().jinit_DownloadItemsEntity_0()
        } catch {
            $jcaughtN71314 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71314, [Exception])) {
                $e = $jcaughtN71314
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71314
            }
        }
        return $null
    }
}


