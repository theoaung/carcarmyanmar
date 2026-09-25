import re

path = "lib/screens/home_screen.dart"

with open(path, "r") as f:
    content = f.read()

old_fields = "  String userName = 'Mg Kaung';\n  String userPhone = '09 123 456 789';"
new_fields = "  String userName = '';\n  String userPhone = '';"

old_init = "  void initState() {\n    super.initState();\n    loadCars();\n  }"
new_init = (
    "  void initState() {\n"
    "    super.initState();\n"
    "    final user = authService.currentUser;\n"
    "    userName = user?.displayName ?? 'User';\n"
    "    userPhone = user?.email?.split('@').first ?? '';\n"
    "    loadCars();\n"
    "  }"
)

assert old_fields in content, "userName/userPhone lines not found — file may differ from expected"
assert old_init in content, "initState block not found — file may differ from expected"

content = content.replace(old_fields, new_fields)
content = content.replace(old_init, new_init)

with open(path, "w") as f:
    f.write(content)

print("Patched successfully.")
