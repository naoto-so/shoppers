document.addEventListener("DOMContentLoaded", () => {
  const checkboxes = document.querySelectorAll(
    'input[name="item_ids[]"]'
  );

  const storageKey = "shoppers_selected_items";

  // Restore previously selected items
  const savedIds = JSON.parse(localStorage.getItem(storageKey) || "[]");

  checkboxes.forEach((checkbox) => {
    checkbox.checked = savedIds.includes(checkbox.value);

    checkbox.addEventListener("change", () => {
      const selectedIds = Array.from(checkboxes)
        .filter((checkbox) => checkbox.checked)
        .map((checkbox) => checkbox.value);

      localStorage.setItem(storageKey, JSON.stringify(selectedIds));
    });
  });
});