
from pathlib import Path

DATASET_DIR = Path(
    r"D:\15 Crop and 45 Disease and Healthy dataset\15 Crop and 45 Disease and Healthy dataset\15 Crop 45 Disease and Healthy Leaf dataset\15 Crop 45 Disease and Healthy Leaf dataset"
)

print("Checking AgriSmart AI dataset...")

if not DATASET_DIR.exists():
    print("ERROR: Dataset folder not found!")
else:
    folders = sorted(
        folder for folder in DATASET_DIR.iterdir()
        if folder.is_dir()
    )

    print("\nDataset folder found!")
    print("Number of classes:", len(folders))

    total_images = 0

    for folder in folders:
        images = [
            file for file in folder.iterdir()
            if file.is_file()
            and file.suffix.lower() in
            [".jpg", ".jpeg", ".png", ".bmp"]
        ]

        total_images += len(images)
        print(f"{folder.name}: {len(images)} images")

    print("\nTotal images:", total_images)
    print("Dataset verification completed.")
