# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class ThrustAIVisitor : Visitor {
    [object] $logUtil = $null
    [object] $TRUE = $null

    [void] initFields_ThrustAIVisitor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.TRUE = [BooleanFactory]::getInstance_0().TRUE
    }
    [object] jinit_ThrustAIVisitor_0() {
        $this.jinit_Visitor_0()
        $this.initFields_ThrustAIVisitor()
        return $this
    }
    [object] visit_1($anyType) {
        try {
            $basicAI = $anyType
            $basicAI.processKeyAI_1([Canvas]::UP)
        } catch {
            $jcaughtN75420 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75420, [Exception])) {
                $e = $jcaughtN75420
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.VISIT, $e)
            } else {
                throw $jcaughtN75420
            }
        }
        return $this.TRUE
        return $null
    }
}


