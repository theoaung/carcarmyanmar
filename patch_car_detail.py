path = "lib/screens/car_detail_screen.dart"

with open(path, "r") as f:
    content = f.read()

old_header = '''            GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const ImageViewerScreen()),
                );
              },
              child: Container(
                width: double.infinity,
                height: 200,
                color: Colors.grey.shade300,
                child: const Icon(Icons.directions_car, size: 80, color: Colors.grey),
              ),
            ),'''

new_header = '''            GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const ImageViewerScreen()),
                );
              },
              child: (car['imageUrl'] != null && car['imageUrl']!.isNotEmpty)
                  ? Image.network(
                      car['imageUrl']!,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: double.infinity,
                        height: 200,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.directions_car, size: 80, color: Colors.grey),
                      ),
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(
                          width: double.infinity,
                          height: 200,
                          color: Colors.grey.shade300,
                          child: const Center(child: CircularProgressIndicator()),
                        );
                      },
                    )
                  : Container(
                      width: double.infinity,
                      height: 200,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.directions_car, size: 80, color: Colors.grey),
                    ),
            ),'''

assert old_header in content, "Header image block not found — file may differ from expected"
content = content.replace(old_header, new_header)

with open(path, "w") as f:
    f.write(content)

print("Patched car_detail_screen.dart successfully.")
