# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.options

class XmlOptionItemsEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static XmlOptionItemsEntityFactory() {
        [XmlOptionItemsEntityFactory]::instance = [XmlOptionItemsEntityFactory]::new().jinit_XmlOptionItemsEntityFactory_0()
    }

    [void] initFields_XmlOptionItemsEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [XmlOptionItemsEntityFactory]::instance
        return $null
    }
    [object] jinit_XmlOptionItemsEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_XmlOptionItemsEntityFactory()
        return $this
    }
    [object] getXmlOptionItemsEntityInstance_0() {
        try {
            return [XmlOptionItemsEntity]::new().jinit_XmlOptionItemsEntity_0()
        } catch {
            $jcaughtN71302 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71302, [Exception])) {
                $e = $jcaughtN71302
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71302
            }
        }
        return $null
    }
}


