# Generated Code Do Not Modify
# package org.allbinary.data.tables.workflow

class WorkFlowEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static WorkFlowEntityFactory() {
        [WorkFlowEntityFactory]::instance = [WorkFlowEntityFactory]::new().jinit_WorkFlowEntityFactory_0()
    }

    [void] initFields_WorkFlowEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [WorkFlowEntityFactory]::instance
        return $null
    }
    [object] jinit_WorkFlowEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_WorkFlowEntityFactory()
        return $this
    }
    [object] create2_0() {
        try {
            return [WorkFlowEntity]::new().jinit_WorkFlowEntity_0()
        } catch {
            $jcaughtN71164 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71164, [Exception])) {
                $e = $jcaughtN71164
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71164
            }
        }
        return $null
    }
}


