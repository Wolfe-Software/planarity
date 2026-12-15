package dev.wxlfe.planarity

import io.flutter.embedding.android.FlutterActivity
import android.content.ComponentName
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "dev.wxlfe.planarity/app_icon")
            .setMethodCallHandler { call, result ->
                if (call.method != "setIcon") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                val selected = when (call.argument<String>("id")) {
                    "dynamic" -> "DynamicIcon"
                    "light" -> "LightIcon"
                    "dark" -> "DarkIcon"
                    "blueprint" -> "BlueprintIcon"
                    "christmas-tree" -> "ChristmasTreeIcon"
                    "constellation" -> "ConstellationIcon"
                    "knot" -> "KnotIcon"
                    else -> {
                        result.error("invalid_icon", "Unknown icon", null)
                        return@setMethodCallHandler
                    }
                }
                try {
                    setLauncherIcon(selected)
                    result.success(null)
                } catch (error: Exception) {
                    result.error("icon_change_failed", error.message, null)
                }
            }
    }

    private fun setLauncherIcon(selected: String) {
        val aliases = listOf(
            "DynamicIcon", "LightIcon", "DarkIcon", "BlueprintIcon",
            "ChristmasTreeIcon", "ConstellationIcon", "KnotIcon",
        )
        val changes = aliases.mapNotNull { alias ->
            val component = ComponentName(packageName, "$packageName.$alias")
            val current = packageManager.getComponentEnabledSetting(component)
            val enabled = current == PackageManager.COMPONENT_ENABLED_STATE_ENABLED ||
                (current == PackageManager.COMPONENT_ENABLED_STATE_DEFAULT && alias == "DynamicIcon")
            val desired = alias == selected
            if (enabled == desired) null else component to if (desired)
                PackageManager.COMPONENT_ENABLED_STATE_ENABLED else
                PackageManager.COMPONENT_ENABLED_STATE_DISABLED
        }
        if (changes.isEmpty()) return
        if (Build.VERSION.SDK_INT >= 33) {
            packageManager.setComponentEnabledSettings(changes.map { (component, state) ->
                PackageManager.ComponentEnabledSetting(component, state, PackageManager.DONT_KILL_APP)
            })
        } else {
            // Enable the replacement first so a failure never removes all launchers.
            changes.sortedBy { (_, state) -> state != PackageManager.COMPONENT_ENABLED_STATE_ENABLED }
                .forEach { (component, state) ->
                    packageManager.setComponentEnabledSetting(component, state, PackageManager.DONT_KILL_APP)
                }
        }
    }
}
