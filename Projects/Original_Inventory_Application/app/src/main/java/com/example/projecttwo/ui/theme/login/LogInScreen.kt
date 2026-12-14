package com.example.projecttwo.ui.theme.login

import androidx.compose.foundation.Image
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.projecttwo.R

/**
 * A Compose screen that displays a login form with email and password fields,
 * a sign-in button, and links to register or recover a password.
 *
 * @param onSignInClick Callback invoked when the user taps the Login button.
 */
@Composable
fun LogInScreen(onSignInClick: () -> Unit) {
    // Form field values
    var email by remember {
        mutableStateOf("")
    }
    var password by remember {
        mutableStateOf("")
    }

    // Centered vertical layout
    Column(
        modifier = Modifier.fillMaxSize(),
        verticalArrangement = Arrangement.Center,
        horizontalAlignment = Alignment.CenterHorizontally

    ) {
        // App logo
        Image(
            painter = painterResource(id = R.drawable.warehouse),
            contentDescription = "Login image", modifier = Modifier.size(250.dp)
        )

        // Heading
        Text(text = "Welcome", fontSize = 28.sp, fontWeight = FontWeight.Bold)

        Spacer(modifier = Modifier.height(4.dp))

        Text(text = "Login to your account")

        Spacer(modifier = Modifier.height(16.dp))

        // Email input field
        OutlinedTextField(value = email, onValueChange = {
            email = it
        }, label = {
            Text(text = "Email address")
        })

        Spacer(modifier = Modifier.height(16.dp))

        // Password input field (masked)
        OutlinedTextField(value = password, onValueChange = {
            password = it
        }, label = {
            Text(text = "Password")
        }, visualTransformation = PasswordVisualTransformation())

        Spacer(modifier = Modifier.height(8.dp))

        // Forgot password field (not wired)
        Text(text = "Forgot password?", modifier = Modifier.clickable { })

        Spacer(modifier = Modifier.height(6.dp))

        // Sign-in button
        Button(onClick = {onSignInClick()},  colors = ButtonDefaults.buttonColors(
            containerColor = Color.Blue), modifier = Modifier.width(275.dp)) {
            Text(text = "Login")
        }

        Spacer(modifier = Modifier.height(32.dp))

        // Register link row
        Row {
            Text(text = "Don't have an account?")

            Spacer(modifier = Modifier.width(5.dp))

            Text(text = "Register", fontWeight = FontWeight.Bold, modifier = Modifier.clickable {  })
        }
    }
}