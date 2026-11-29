# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.quoterequest

class QuoteRequestEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static QuoteRequestEntityFactory() {
        [QuoteRequestEntityFactory]::instance = [QuoteRequestEntityFactory]::new().jinit_QuoteRequestEntityFactory_0()
    }

    [void] initFields_QuoteRequestEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [QuoteRequestEntityFactory]::instance
        return $null
    }
    [object] jinit_QuoteRequestEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_QuoteRequestEntityFactory()
        return $this
    }
    [object] getQuoteRequestEntityInstance_0() {
        try {
            return [QuoteRequestEntity]::new().jinit_QuoteRequestEntity_0()
        } catch {
            $jcaughtN71297 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71297, [Exception])) {
                $e = $jcaughtN71297
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71297
            }
        }
        return $null
    }
}


