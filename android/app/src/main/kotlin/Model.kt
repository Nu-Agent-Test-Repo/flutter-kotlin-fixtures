package com.example.fixtures

enum class OrderStatus { PENDING, CONFIRMED, DELIVERED }

data class OrderItem(val productId: String, val quantity: Int, val price: Double) {
    val subtotal: Double = price * quantity
}

class Order(val id: String, val items: MutableList<OrderItem> = mutableListOf()) {
    var status: OrderStatus = OrderStatus.PENDING
    fun addItem(item: OrderItem) = items.add(item)
    fun calculateTotal() = items.sumOf { it.subtotal }
}
