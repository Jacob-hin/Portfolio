package com.example.projecttwo.ui.theme.database

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.colorResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.viewmodel.compose.viewModel
import com.example.projecttwo.R

/** A singular inventory entry (SKU, name, stock quantity) */
data class InventoryItem(
    val sku: String,
    val name: String,
    val quantity: Int
)

/**
 * A Compose screen that lists all inventory items in a table with a delete
 * action per row and a button to add a new item.
 *
 * @param viewModel The ViewModel that provides the item list and handles deletes.
 * @param onAddItemClick Callback invoked when the user taps the add button —
 *                       typically used to navigate to the add-item screen.
 */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun InventoryGrid(
    viewModel: InventoryViewModel = viewModel(),
    onAddItemClick: () -> Unit
) {
    // Current list of inventory items
    val items by viewModel.items.collectAsState()

    // Screen shell
    Scaffold(
        // Add item button
        floatingActionButton = {
            FloatingActionButton(onClick = onAddItemClick,
                containerColor = colorResource(id = R.color.coral), contentColor = Color.White) {
                Icon(Icons.Default.Add, contentDescription = "Add Item")
            }
        },
        // Top bar with centered title
        topBar = {
            TopAppBar(
                title = {
                    Box(modifier = Modifier.fillMaxWidth()) {
                        Text(
                            "Inventory",
                            fontSize = 28.sp,
                            fontWeight = FontWeight.Bold,
                            modifier = Modifier.align(Alignment.Center)
                        )
                    }
                }
            )
        },
        // Main screen content: column headers and item list
        content = { padding ->
            Column(modifier = Modifier
                .padding(padding)
                .padding(16.dp)) {

                // Table header row (SKU, Name, Quantity)
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceEvenly
                ) {
                    Text("SKU", modifier = Modifier.weight(1f)
                        , fontSize = 20.sp, fontWeight = FontWeight.Bold,
                        color = colorResource(id = R.color.blue))
                    Text("Name", modifier = Modifier.weight(1f)
                        , fontSize = 20.sp, fontWeight = FontWeight.Bold,
                        color = colorResource(id = R.color.blue))
                    Text("Qty", modifier = Modifier.weight(1f)
                        , fontSize = 20.sp, fontWeight = FontWeight.Bold,
                        color = colorResource(id = R.color.blue))
                    Spacer(modifier = Modifier.width(40.dp))
                }

                Spacer(modifier = Modifier.height(8.dp))

                // Scrollable list of inventory rows
                LazyColumn {
                    items(items) { item ->
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .padding(vertical = 4.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Text(item.sku, modifier = Modifier.weight(1f))
                            Text(item.name, modifier = Modifier.weight(1f))
                            Text(item.quantity.toString(), modifier = Modifier.weight(1f))
                            // Per row delete button
                            IconButton(onClick = { viewModel.deleteItem(item) }) {
                                Icon(Icons.Default.Delete, contentDescription = "Delete")
                            }
                        }
                    }
                }
            }
        }
    )
}
