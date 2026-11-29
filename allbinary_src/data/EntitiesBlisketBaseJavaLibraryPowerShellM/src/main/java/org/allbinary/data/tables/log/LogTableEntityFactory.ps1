# Generated Code Do Not Modify
# package org.allbinary.data.tables.log

class LogTableEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static LogTableEntityFactory() {
        [LogTableEntityFactory]::instance = [LogTableEntityFactory]::new().jinit_LogTableEntityFactory_0()
    }

    [void] initFields_LogTableEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [LogTableEntityFactory]::instance
        return $null
    }
    [object] jinit_LogTableEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_LogTableEntityFactory()
        return $this
    }
    [object] getLogTableEntityInstance_0() {
        try {
            return [LogTableEntity]::new().jinit_LogTableEntity_0()
        } catch {
            $jcaughtN71096 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71096, [Exception])) {
                $e = $jcaughtN71096
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71096
            }
        }
        return $null
    }
}


