import { ref, computed } from 'vue';

// Example Vue component with a computed property to filter a list
export default {
  setup() {
    // Sample list data
    const items = ref([
      { id: 1, name: 'Apple', category: 'fruit', price: 1.20 },
      { id: 2, name: 'Carrot', category: 'vegetable', price: 0.80 },
      { id: 3, name: 'Banana', category: 'fruit', price: 0.90 },
      { id: 4, name: 'Broccoli', category: 'vegetable', price: 1.50 },
      { id: 5, name: 'Orange', category: 'fruit', price: 1.10 }
    ]);

    // Filter criteria
    const filterCategory = ref('fruit');
    const filterPrice = ref(1.00);

    // Computed property to filter the list
    const filteredItems = computed(() => {
      return items.value.filter(item => {
        const matchesCategory = item.category === filterCategory.value;
        const matchesPrice = item.price <= filterPrice.value;
        return matchesCategory && matchesPrice;
      });
    });

    // Function to save filtered list to a file with a random name
    const saveToFile = () => {
      const randomFileName = `filtered-list-${Math.random().toString(36).substring(2, 10)}.json`;
      const content = JSON.stringify(filteredItems.value, null, 2);
      
      // Create a blob and download the file
      const blob = new Blob([content], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = randomFileName;
      document.body.appendChild(a);
      a.click();
      document.body.removeChild(a);
      URL.revokeObjectURL(url);
      
      console.log(`File saved as: ${randomFileName}`);
      return randomFileName;
    };

    return {
      items,
      filterCategory,
      filterPrice,
      filteredItems,
      saveToFile
    };
  }
};