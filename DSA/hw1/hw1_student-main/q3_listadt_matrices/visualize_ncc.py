import sys

try:
    import matplotlib.pyplot as plt
    from matplotlib import gridspec
    from matplotlib.patches import Rectangle
except Exception as exc:
    raise SystemExit(
        "matplotlib is required to run this script. "
        "Install it in your environment and retry."
    ) from exc

from cross_correlation import normalized_cross_correlation


def _to_grayscale(pixels):
    if pixels.ndim == 2:
        return pixels
    # Assume RGB or RGBA; take only the first 3 channels
    return (0.299 * pixels[..., 0] + 0.587 * pixels[..., 1] + 0.114 * pixels[..., 2])


def _read_pngs(image_path: str, patch_path: str):
    image = plt.imread(image_path)
    patch = plt.imread(patch_path)
    image = _to_grayscale(image)
    patch = _to_grayscale(patch)
    return image.tolist(), patch.tolist()


def visualize(image_path: str, patch_path: str) -> None:
    image, patch = _read_pngs(image_path, patch_path)
    correlation_map = normalized_cross_correlation(image, patch)
    patch_rows = len(patch)
    patch_cols = len(patch[0])

    best_row = 0
    best_col = 0
    best_value = correlation_map[0][0]
    for r in range(len(correlation_map)):
        for c in range(len(correlation_map[0])):
            if correlation_map[r][c] > best_value:
                best_value = correlation_map[r][c]
                best_row = r
                best_col = c

    fig = plt.figure(figsize=(11, 4))
    gs = gridspec.GridSpec(1, 3, width_ratios=[2, 1, 2])
    ax1 = fig.add_subplot(gs[0, 0])
    ax2 = fig.add_subplot(gs[0, 1])
    ax3 = fig.add_subplot(gs[0, 2])

    ax1.imshow(image, cmap="gray")
    ax1.set_title("Detected Output")
    ax1.axis("off")
    # Highlight best match on the input image.
    rect = Rectangle(
        (best_col, best_row),
        patch_cols,
        patch_rows,
        linewidth=2,
        edgecolor="red",
        facecolor="none",
    )
    ax1.add_patch(rect)

    ax2.imshow(patch, cmap="gray")
    ax2.set_title("Patch")
    ax2.axis("off")

    ax3.imshow(correlation_map, cmap="viridis")
    ax3.set_title("Correlation Map")
    ax3.axis("off")

    plt.tight_layout()
    plt.show()


if __name__ == "__main__":
    image_path = "test/input_image.png"
    patch_path = "test/patch.png"
    if len(sys.argv) > 2:
        image_path = sys.argv[1]
        patch_path = sys.argv[2]
    visualize(image_path, patch_path)
