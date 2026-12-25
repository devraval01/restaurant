#!/usr/bin/env bash
set -e

mkdir -p public/images/{hero,indian,italian,chinese,mexican,desserts,beverages,restaurant,chefs,gallery,logo}

echo "Downloading Hero & Restaurant Photos..."
curl -sL "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=2000&q=80" -o public/images/hero/hero-dining.jpg

echo "Downloading Indian Cuisine (6 dishes)..."
curl -sL "https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?auto=format&fit=crop&w=800&q=80" -o public/images/indian/paneer-tikka.jpg
curl -sL "https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?auto=format&fit=crop&w=800&q=80" -o public/images/indian/butter-chicken.jpg
curl -sL "https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=800&q=80" -o public/images/indian/chicken-biryani.jpg
curl -sL "https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=800&q=80" -o public/images/indian/dal-makhani.jpg
curl -sL "https://images.unsplash.com/photo-1631452180519-c014fe946bc7?auto=format&fit=crop&w=800&q=80" -o public/images/indian/paneer-lababdar.jpg
curl -sL "https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?auto=format&fit=crop&w=800&q=80" -o public/images/indian/tandoori-chicken.jpg

echo "Downloading Italian Cuisine (4 dishes)..."
curl -sL "https://images.unsplash.com/photo-1574071318508-1cdbab80d002?auto=format&fit=crop&w=800&q=80" -o public/images/italian/margherita-pizza.jpg
curl -sL "https://images.unsplash.com/photo-1645112411341-6c4fd023714a?auto=format&fit=crop&w=800&q=80" -o public/images/italian/alfredo-pasta.jpg
curl -sL "https://images.unsplash.com/photo-1574894709920-11b28e7367e3?auto=format&fit=crop&w=800&q=80" -o public/images/italian/classic-lasagna.jpg
curl -sL "https://images.unsplash.com/photo-1563379926898-05f4575a45d8?auto=format&fit=crop&w=800&q=80" -o public/images/italian/spaghetti-aglio-olio.jpg

echo "Downloading Chinese Cuisine (4 dishes)..."
curl -sL "https://images.unsplash.com/photo-1585032226651-759b368d7246?auto=format&fit=crop&w=800&q=80" -o public/images/chinese/hakka-noodles.jpg
curl -sL "https://images.unsplash.com/photo-1565557623262-b51c2513a641?auto=format&fit=crop&w=800&q=80" -o public/images/chinese/chilli-paneer.jpg
curl -sL "https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=800&q=80" -o public/images/chinese/chicken-fried-rice.jpg
curl -sL "https://images.unsplash.com/photo-1541696490-8744a5dc0228?auto=format&fit=crop&w=800&q=80" -o public/images/chinese/veg-manchurian.jpg

echo "Downloading Mexican Cuisine (4 dishes)..."
curl -sL "https://images.unsplash.com/photo-1513456852971-30c0b8199d4d?auto=format&fit=crop&w=800&q=80" -o public/images/mexican/loaded-nachos.jpg
curl -sL "https://images.unsplash.com/photo-1626700051175-6818013e1d4f?auto=format&fit=crop&w=800&q=80" -o public/images/mexican/veg-burrito.jpg
curl -sL "https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&w=800&q=80" -o public/images/mexican/mexican-tacos.jpg
curl -sL "https://images.unsplash.com/photo-1618040996337-56904b7850b9?auto=format&fit=crop&w=800&q=80" -o public/images/mexican/cheese-quesadilla.jpg

echo "Downloading Desserts & Beverages (4 dishes)..."
curl -sL "https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=800&q=80" -o public/images/desserts/chocolate-lava-cake.jpg
curl -sL "https://images.unsplash.com/photo-1565958011703-44f9829ba187?auto=format&fit=crop&w=800&q=80" -o public/images/desserts/strawberry-cheesecake.jpg
curl -sL "https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=800&q=80" -o public/images/beverages/cold-coffee.jpg
curl -sL "https://images.unsplash.com/photo-1551538827-9c037cb4f32a?auto=format&fit=crop&w=800&q=80" -o public/images/beverages/mint-mojito.jpg

echo "Downloading Chef Portraits..."
curl -sL "https://images.unsplash.com/photo-1583394293214-28ded15ee548?auto=format&fit=crop&w=800&q=80" -o public/images/chefs/chef-arjun.jpg
curl -sL "https://images.unsplash.com/photo-1577219491135-ce391730fb2c?auto=format&fit=crop&w=800&q=80" -o public/images/chefs/chef-marco.jpg
curl -sL "https://images.unsplash.com/photo-1595273670150-bd0c3c392e46?auto=format&fit=crop&w=800&q=80" -o public/images/chefs/chef-mei-lin.jpg

echo "All photos downloaded into ./public/images/"
