path = "lib/screens/filter_screen.dart"

with open(path, "r") as f:
    content = f.read()

old_thumb = '''                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.directions_car, color: Colors.grey),
                          ),'''

new_thumb = '''                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: (car['imageUrl'] != null && car['imageUrl']!.isNotEmpty)
                                ? Image.network(
                                    car['imageUrl']!,
                                    width: 64,
                                    height: 64,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Container(
                                      width: 64,
                                      height: 64,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade300,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(Icons.directions_car, color: Colors.grey),
                                    ),
                                  )
                                : Container(
                                    width: 64,
                                    height: 64,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade300,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Icon(Icons.directions_car, color: Colors.grey),
                                  ),
                          ),'''

assert old_thumb in content, "Filter thumbnail block not found — file may differ from expected"
content = content.replace(old_thumb, new_thumb)

with open(path, "w") as f:
    f.write(content)

print("Patched filter_screen.dart successfully.")
