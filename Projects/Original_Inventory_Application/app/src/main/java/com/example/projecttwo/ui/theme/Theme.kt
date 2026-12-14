package com.example.projecttwo.ui.theme

import android.app.Activity
import android.os.Build
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.dynamicDarkColorScheme
import androidx.compose.material3.dynamicLightColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.platform.LocalContext

// Dark mode color palette
private val DarkColorScheme = darkColorScheme(
    primary = Blue,
    secondary = PurpleGrey80,
    tertiary = Brown40,
    background = DarkBlue
)

// Light mode color palette
private val LightColorScheme = lightColorScheme(
    primary = Blue,
    secondary = PurpleGrey40,
    tertiary = Brown40,
    background = DarkBlue

    /* Other default colors to override
    background = Color(0xFFFFFBFE),
    surface = Color(0xFFFFFBFE),
    onPrimary = Color.White,
    onSecondary = Color.White,
    onTertiary = Color.White,
    onBackground = Color(0xFF1C1B1F),
    onSurface = Color(0xFF1C1B1F),
    */
)

/**
 * Applies the project's theme to [content], choosing a color scheme based on
 * system dark mode and (on Android 12+) the user's wallpaper-derived palette.
 *
 * @param darkTheme Whether dark mode is active. Defaults to the system setting.
 * @param dynamicColor Whether to use Android 12+ dynamic colors when available.
 *                     Defaults to true.
 * @param content The composable content to render under this theme.
 */
@Composable
fun ProjectTwoTheme(
    darkTheme: Boolean = isSystemInDarkTheme(),
    // Dynamic color is available on Android 12+
    dynamicColor: Boolean = true,
    content: @Composable () -> Unit
) {
    // Pick the color scheme - prioritize dynamic
    val colorScheme = when {
      dynamicColor && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S -> {
        val context = LocalContext.current
        if (darkTheme) dynamicDarkColorScheme(context) else dynamicLightColorScheme(context)
      }
      darkTheme -> DarkColorScheme
      else -> LightColorScheme
    }

    // Apply the chosen color scheme and typography to app content
    MaterialTheme(
      colorScheme = colorScheme,
      typography = Typography,
      content = content
    )
}