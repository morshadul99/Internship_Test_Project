import 'package:figma_to_flutter_apps/utils/images.dart';
import 'package:flutter/cupertino.dart';

import '../features/home/models/house_model.dart';


List<HouseProperty> houseList = [
  HouseProperty(
    id: "1",
    imageUrl: "${Images.house1}",
    name: "Dreamsville House",
    descriptions: "A modern luxury residence designed with clean architectural lines and expansive glass panels that bring natural light into every corner. Located in a peaceful upscale neighborhood, this home features premium finishing, a spacious living area, and a private balcony offering an elegant outdoor experience. Perfect for families seeking comfort with contemporary aesthetics",
    location: "Surabaya, Indonesia",
    address: "87 Hillcrest Road, Northern Heights, Surabaya, Indonesia",
    agentName: "Daniel Foster",
    agency: "PrimeHome Realtors",
    contact: "+62 813-7788-5522",
    email: "foster@primehome.co.id",

    price: 12000000,
    bedrooms: 3,
    bathrooms: 2,
  ),
  HouseProperty(
    id: "2",
    imageUrl: "${Images.house2}",
    name: "Orchard House",
    descriptions: "A beautifully crafted family home surrounded by greenery, offering a calm and refreshing atmosphere. The interior combines warm wooden textures with minimalist design elements. With its open-plan layout and well-ventilated rooms, Orchard House ensures a cozy and sophisticated lifestyle for modern homeowners.",
    location: "Bali, Indonesia",
    address: "14 Royal Palm Street, Vista Grand Estate, Bali, Indonesia",
    agentName: "Daniel Foster",
    agency: "PrimeHome Realtors",
    contact: "+62 813-7788-5522",
    email: "foster@primehome.co.id",
    price: 25000000,
    bedrooms: 4,
    bathrooms: 3,
  ),

  HouseProperty(
    id: "3",
    imageUrl: "${Images.house3}",
    name: "The Hollies House",
    address: "3 Lakeshore Drive, Silverlake Residence, Yogyakarta, Indonesia",
    descriptions: "A refined and stylish property built with attention to detail. This house offers high ceilings, large windows, and a premium interior layout ideal for hosting guests or enjoying peaceful evenings. Its strategic location provides easy access to schools, shopping centers, and essential city facilities, making it a perfect choice for convenience and comfort.",
    location: "Yogyakarta, Indonesia",
    agentName: "Daniel Foster",
    agency: "PrimeHome Realtors",
    contact: "+62 813-7788-5522",
    email: "foster@primehome.co.id",
    price: 25000000,
    bedrooms: 4,
    bathrooms: 3,
  ),
  HouseProperty(
    id: "4",
    imageUrl: "${Images.house4}",
    name: "Ascot Modern Villa",
    descriptions: "A stunning residence overlooking a tranquil lake, offering breathtaking views from sunrise to sunset. The home features a contemporary design with premium materials, a spacious kitchen, and serene bedrooms. Ideal for individuals or families seeking a peaceful escape while remaining connected to city conveniences.",
    location: "Jakarta, Indonesia",
    address: "15 Crescent Avenue, Greenfield District, Jakarta, Indonesia",
    agentName: "Daniel Foster",
    agency: "PrimeHome Realtors",
    contact: "+62 813-7788-5522",
    email: "foster@primehome.co.id",

    price: 25000000,
    bedrooms: 4,
    bathrooms: 3,
  ),
  HouseProperty(
    id: "5",
    imageUrl: "${Images.house5}",
    name: "Lakeview Serenity Home",
    descriptions: "A stunning residence overlooking a tranquil lake, offering breathtaking views from sunrise to sunset. The home features a contemporary design with premium materials, a spacious kitchen, and serene bedrooms. Ideal for individuals or families seeking a peaceful escape while remaining connected to city conveniences.",
    location: "Bandung, Indonesia",
    address: "221 Orchard Lane, Eastview Garden, Bandung, Indonesia",
    agentName: "Daniel Foster",
    agency: "PrimeHome Realtors",
    contact: "+62 813-7788-5522",
    email: "foster@primehome.co.id",

    price: 25000000,
    bedrooms: 4,
    bathrooms: 3,
  ),




];
