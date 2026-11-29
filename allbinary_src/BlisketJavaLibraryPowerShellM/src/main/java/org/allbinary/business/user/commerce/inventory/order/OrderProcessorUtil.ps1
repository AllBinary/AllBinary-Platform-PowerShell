# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order

class OrderProcessorUtil : JObject {
    [object] $ORDER_PROCESSED = $null
    static [object] $instance = $null

    static OrderProcessorUtil() {
        [OrderProcessorUtil]::instance = [OrderProcessorUtil]::new().jinit_OrderProcessorUtil_0()
    }

    [void] initFields_OrderProcessorUtil() {
        $this.ORDER_PROCESSED = 'Order Processed'
    }

    [object] jinit_OrderProcessorUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_OrderProcessorUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [OrderProcessorUtil]::instance
        return $null
    }
    [object] process_2($userName, $order) {
        $orderItems = [OrderItemsEntity]::new().jinit_OrderItemsEntity_0()
        $orderHistory = [OrderHistoryEntity]::new().jinit_OrderHistoryEntity_0()
        $order.setId_1([OrderIdGenerator]::new().jinit_OrderIdGenerator_0().getNext_0())
        $orderItems.insert_2($userName, $order)
        $orderHistory.insert_2($userName, $order)
        return $this.ORDER_PROCESSED
        return $null
    }
}


