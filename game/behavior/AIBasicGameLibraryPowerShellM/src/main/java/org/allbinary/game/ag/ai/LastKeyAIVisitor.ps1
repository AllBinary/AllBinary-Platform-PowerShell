# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

class LastKeyAIVisitor : Visitor {
    [object] $logUtil = $null
    [object] $TRUE = $null

    [void] initFields_LastKeyAIVisitor() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.TRUE = [BooleanFactory]::getInstance_0().TRUE
    }
    [object] jinit_LastKeyAIVisitor_0() {
        $this.jinit_Visitor_0()
        $this.initFields_LastKeyAIVisitor()
        return $this
    }
    [object] visit_1($anyType) {
        try {
            $basicAI = $anyType
            $key = $basicAI.getLastKey_0()
            if (($key -ne [JR]::i32(-1))) {
                $basicAI.processKeyAI_1($key)
            }
        } catch {
            $jcaughtN67472 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67472, [Exception])) {
                $e = $jcaughtN67472
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.VISIT, $e)
            } else {
                throw $jcaughtN67472
            }
        }
        return $this.TRUE
        return $null
    }
}


