# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

class TransactionResultEntityFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static TransactionResultEntityFactory() {
        [TransactionResultEntityFactory]::instance = [TransactionResultEntityFactory]::new().jinit_TransactionResultEntityFactory_0()
    }

    [void] initFields_TransactionResultEntityFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransactionResultEntityFactory]::instance
        return $null
    }
    [object] jinit_TransactionResultEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransactionResultEntityFactory()
        return $this
    }
    [object] getTransactionResultEntityInstance_0() {
        try {
            return [TransactionResultEntity]::new().jinit_TransactionResultEntity_0()
        } catch {
            $jcaughtN71279 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71279, [Exception])) {
                $e = $jcaughtN71279
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71279
            }
        }
        return $null
    }
}


