# Generated Code Do Not Modify
# package org.allbinary.data.tables.staticpages

class StaticPagesEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static StaticPagesEntityFactory() {
        [StaticPagesEntityFactory]::instance = [StaticPagesEntityFactory]::new().jinit_StaticPagesEntityFactory_0()
    }

    [void] initFields_StaticPagesEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [StaticPagesEntityFactory]::instance
        return $null
    }
    [object] jinit_StaticPagesEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_StaticPagesEntityFactory()
        return $this
    }
    [object] getStaticPagesEntityInstance_0() {
        try {
            return [StaticPagesEntity]::new().jinit_StaticPagesEntity_0()
        } catch {
            $jcaughtN71294 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71294, [Exception])) {
                $e = $jcaughtN71294
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71294
            }
        }
        return $null
    }
}


