package com.example.projecttwo

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.material3.MaterialTheme
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import com.example.projecttwo.ui.theme.database.AddProductScreen
import com.example.projecttwo.ui.theme.database.InventoryGrid
import com.example.projecttwo.ui.theme.database.InventoryViewModel
import com.example.projecttwo.ui.theme.login.LogInScreen
import com.example.projecttwo.ui.theme.smsPerm.SMSPermissionScreen

/**
 * Hosts the app's Compose UI and sets up navigation
 *
 * Applies the app-wide Material theme, creates the shared [InventoryViewModel],
 * and defines the navigation graph connecting the login, SMS permission,
 * inventory, and add-product screens.
 */
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            // Applies the app-wide material theme
            MaterialTheme {
                // Creates and remembers the navigation controller
                val navController = rememberNavController()
                // ViewModel shared across all screens
                val viewModel: InventoryViewModel = viewModel()

                // Sets up screen-to-screen navigation, starting with the login screen
                NavHost(navController = navController, startDestination = "login") {
                    composable("login") {
                        // Login screen: on sign-in direct to SMS permission screen
                        LogInScreen(
                            onSignInClick = { navController.navigate("smsPermission") }
                        )
                    }
                    // SMS permission screen: when permission action is taken, direct to inventory screen
                    composable("smsPermission") {
                        SMSPermissionScreen(
                            permissionDenied = { navController.navigate("inventory") }
                        )
                    }
                    // Inventory screen: shows inventory grid and buttons
                    composable("inventory") {
                        InventoryGrid(
                            viewModel = viewModel,
                            onAddItemClick = {
                                navController.navigate("addItem")}
                        )
                    }
                    // Add product screen: after item is added, direct to previous screen
                    composable("addItem") {
                        AddProductScreen(
                            viewModel = viewModel,
                                onItemAdded = {
                                    navController.popBackStack()}
                        )
                    }
                }
            }
        }
    }
}