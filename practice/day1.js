const menu = [
    {name: "Paneer Tikka", price: 220, isVeg: true },
    {name: "Veg Biryani ", price: 180, isVeg: true },
    {name: "Chicken Curry", price: 280, isVeg: false },
    {name: "Masala Dosa", price: 120, isVeg: true },
    {name: "Fish Fry", price: 320, isVeg: false },
];

//print items 

function printItemNames(items) {
    console.log("All Menu Items:");

    for (let i = 0; i < items.length; i++) {
        console.log(items[i].name);
    }
}

//print veg items

function getVegItems(items) {

    const vegItems =[];
    for (let i = 0; i < items.length; i++) {
        if (items[i].isVeg === true) {
            vegItems.push(items[i]);
        }
    }
    return vegItems;
}

//Return total price 

function getTotalPrice(items) {
    let total =0;

    for(let i=0; i<items.length; i++){
        total += items[i].price;
    }
    return total;
}

//RETURN MOST EXPENSIVE ITEM

function getMostExpensiveItem(items) {
    if (items.length === 0) {
        return null;
    }
    let mostExpensiveItem = items[0];
    for (let i = 1; i < items.length; i++) {
        if (items[i].price > mostExpensiveItem.price) {
            mostExpensiveItem = items[i];
        }
    }
    return mostExpensiveItem;
}

//call the functions
printItemNames(menu);

console.log("Veg Items:", getVegItems(menu));

console.log("Total Price:", getTotalPrice(menu));

console.log("Most Expensive Item:", getMostExpensiveItem(menu));