package com.example.projecttwo.ui.theme.database

import androidx.lifecycle.ViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.update

/**
 * Holds the inventory list and exposes operations to add or remove items.
 * The list survives configuration changes because it lives in a ViewModel.
 */
class InventoryViewModel : ViewModel() {

    // Holds the current item list - updated soley within the ViewModel
    private val _items = MutableStateFlow<List<InventoryItem>>(emptyList())

    // Read-only view of the item list
    val items: StateFlow<List<InventoryItem>> = _items

    // Adds item to the inventory
    fun addItem(item: InventoryItem) {
        _items.update { currentItems -> currentItems + item }
    }

    // Removes item from  the inventory
    fun deleteItem(item: InventoryItem) {
        _items.update { currentItems -> currentItems - item }
    }
}
