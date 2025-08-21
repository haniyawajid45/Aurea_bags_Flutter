class Bag {
  final String id;
  final String name;
  final String brand;
  final double price;
  final String imageUrl;
  final String description;
  final List<String> colors;
  final String category;

  Bag({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.colors,
    required this.category,
  });
}

// Sample bag data
final List<Bag> sampleBags = [
  // ---------------- Louis Vuitton ----------------
  Bag(
    id: '1',
    name: 'Classic Leather Tote',
    brand: 'Louis Vuitton',
    price: 280.0,
    imageUrl: 'assets/Classic_Leather_Tote.png',
    description:
        'Timeless leather tote crafted from premium cowhide with a spacious interior perfect for daily essentials. Features reinforced handles, interior zip pocket, and signature Louis Vuitton craftsmanship that ensures durability and elegance.',
    colors: ['Brown', 'Black', 'Tan'],
    category: 'Tote',
  ),
  Bag(
    id: '2',
    name: 'Capucines MM',
    brand: 'Louis Vuitton',
    price: 520.0,
    imageUrl: 'assets/CapucinesMM.png',
    description:
        'Elegant structured handbag named after the street where Louis Vuitton opened his first store. Features the distinctive LV closure, refined leather construction, and a sophisticated silhouette perfect for both business and formal occasions.',
    colors: ['Black', 'Cream', 'Brown'],
    category: 'Structured',
  ),
  Bag(
    id: '3',
    name: 'Neverfull MM',
    brand: 'Louis Vuitton',
    price: 290.0,
    imageUrl: 'assets/NeverfullMM.png',
    description:
        'Spacious and versatile tote featuring the iconic Louis Vuitton monogram canvas. With side laces for size adjustment, leather trim details, and a roomy interior that truly lives up to its "Neverfull" name - perfect for work, travel, or shopping.',
    colors: ['Monogram', 'Damier', 'Black'],
    category: 'Tote',
  ),
  Bag(
    id: '4',
    name: 'Speedy 30',
    brand: 'Louis Vuitton',
    price: 320.0,
    imageUrl: 'assets/speedy30.png',
    description:
        'Classic Boston bag with double zip closure and curved leather handles that develop a beautiful patina over time. This iconic design has been a favorite since 1930, offering practicality with unmistakable Louis Vuitton style and heritage.',
    colors: ['Monogram', 'Damier', 'Epi'],
    category: 'Boston',
  ),
  Bag(
    id: '5',
    name: 'Alma BB',
    brand: 'Louis Vuitton',
    price: 350.0,
    imageUrl: 'assets/Alma_BB.png',
    description:
        'Compact structured handbag with a chic dome-shaped silhouette and double zip closure. Features elegant curved handles, feet studs for protection, and the perfect size for carrying essentials while maintaining a sophisticated, polished appearance.',
    colors: ['Black', 'Red', 'White'],
    category: 'Handbag',
  ),

  // ---------------- Chanel ----------------
  Bag(
    id: '6',
    name: 'Designer Handbag',
    brand: 'Chanel',
    price: 450.0,
    imageUrl: 'assets/boychanel.png',
    description:
        'Luxurious quilted handbag featuring the signature diamond-quilted pattern and iconic interwoven chain strap. Crafted with premium leather and finished with antique gold hardware, embodying Chanel\'s timeless elegance and French sophistication.',
    colors: ['Black', 'Navy', 'Red'],
    category: 'Handbag',
  ),
  Bag(
    id: '7',
    name: 'Chanel 19',
    brand: 'Chanel',
    price: 380.0,
    imageUrl: 'assets/chanel19.png',
    description:
        'Modern interpretation of classic Chanel design with puffy quilted leather and a contemporary chain strap. Features the year Gabrielle Chanel was born, combining heritage craftsmanship with a fresh, youthful aesthetic perfect for today\'s woman.',
    colors: ['Black', 'White', 'Pink'],
    category: 'Quilted',
  ),
  Bag(
    id: '8',
    name: 'Classic Flap Bag',
    brand: 'Chanel',
    price: 350.0,
    imageUrl: 'assets/classicflap.png',
    description:
        'The most iconic Chanel bag featuring diamond quilting, interwoven chain strap, and the signature CC turn-lock closure. This timeless design revolutionized women\'s fashion, offering hands-free elegance that transitions seamlessly from day to night.',
    colors: ['Black', 'Beige', 'Red'],
    category: 'Classic',
  ),
  Bag(
    id: '9',
    name: 'Gabrielle Hobo',
    brand: 'Chanel',
    price: 410.0,
    imageUrl: 'assets/Gabrielle_Hobo.png',
    description:
        'Chic hobo bag named after Gabrielle Chanel, featuring mixed leather textures and innovative construction. The relaxed silhouette combines quilted and smooth leather elements with aged gold hardware, offering contemporary luxury with bohemian flair.',
    colors: ['Black', 'Gold', 'White'],
    category: 'Hobo',
  ),
  Bag(
    id: '10',
    name: 'Chanel Vanity Case',
    brand: 'Chanel',
    price: 390.0,
    imageUrl: 'assets/Chanel_Vanity_Case.png',
    description:
        'Structured vanity case with quilted leather exterior and the distinctive CC logo closure. Features a luxurious interior with mirror and compartments, combining Chanel\'s signature style with practical organization for the modern woman on-the-go.',
    colors: ['Black', 'Pink', 'Ivory'],
    category: 'Structured',
  ),

  // ---------------- Hermès ----------------
  Bag(
    id: '11',
    name: 'Constance 28',
    brand: 'Hermès',
    price: 650.0,
    imageUrl: 'assets/Constance28.png',
    description:
        'Sophisticated crossbody bag with the iconic H closure and sleek minimalist design. Handcrafted by skilled artisans using premium leather, this bag represents understated luxury and French craftsmanship excellence, perfect for effortless day-to-evening style.',
    colors: ['Black', 'Brown', 'Orange'],
    category: 'Crossbody',
  ),
  Bag(
    id: '12',
    name: 'Kelly 28',
    brand: 'Hermès',
    price: 720.0,
    imageUrl: 'assets/kelly28.png',
    description:
        'Structured Kelly bag meticulously handcrafted by master artisans using traditional techniques passed down through generations. Features the signature turn-lock closure, single top handle, and timeless trapezoidal silhouette that epitomizes elegance and exclusivity.',
    colors: ['Black', 'Gold', 'Blue'],
    category: 'Structured',
  ),
  Bag(
    id: '13',
    name: 'Birkin 30',
    brand: 'Hermès',
    price: 850.0,
    imageUrl: 'assets/birkin30.png',
    description:
        'The legendary Birkin bag, considered the ultimate symbol of luxury and status. Each bag is hand-stitched by a single artisan, taking up to 18 hours to complete. Features dual handles, turn-lock closure, and represents the pinnacle of French leather craftsmanship.',
    colors: ['Brown', 'Red', 'Blue'],
    category: 'Classic',
  ),
  Bag(
    id: '14',
    name: 'Picotin Lock',
    brand: 'Hermès',
    price: 480.0,
    imageUrl: 'assets/Picotin_Lock.png',
    description:
        'Casual bucket bag inspired by horse feed bags, featuring the distinctive padlock detail and relaxed silhouette. Crafted from supple leather with an open top design and optional shoulder strap, perfect for everyday luxury with a touch of equestrian heritage.',
    colors: ['Gold', 'Black', 'Etoupe'],
    category: 'Bucket',
  ),
  Bag(
    id: '15',
    name: 'Evelyne III PM',
    brand: 'Hermès',
    price: 510.0,
    imageUrl: 'assets/Evelyne_III_PM.png',
    description:
        'Sporty crossbody bag with perforated H logo that allows for ventilation and adds visual interest. Features adjustable strap, snap closure, and lightweight construction. Originally designed for grooming horses, it\'s now a modern essential for active lifestyles.',
    colors: ['Orange', 'Black', 'Grey'],
    category: 'Crossbody',
  ),

  // ---------------- Coach ----------------
  Bag(
    id: '16',
    name: 'Tabby Shoulder Bag 26',
    brand: 'Coach',
    price: 395.0,
    imageUrl: 'assets/coach_tabby.png',
    description:
        'Modern shoulder bag crafted in signature Coach glovetanned leather with a structured silhouette and contemporary edge. Features magnetic snap closure, interior organization, and the distinctive Tabby hardware that combines vintage inspiration with modern functionality.',
    colors: ['Black', 'Chalk', 'Taupe'],
    category: 'Shoulder',
  ),
  Bag(
    id: '17',
    name: 'Pillow Tabby Shoulder Bag',
    brand: 'Coach',
    price: 450.0,
    imageUrl: 'assets/pillow_tabby.png',
    description:
        'Quilted puffy leather shoulder bag with signature turn-lock closure and cloud-like texture. The pillowy quilted design offers a modern take on classic Coach craftsmanship, providing both comfort and style with its soft, curved silhouette.',
    colors: ['Black', 'Chalk', 'Saddle'],
    category: 'Quilted',
  ),
  Bag(
    id: '18',
    name: 'Willis Top Handle 18',
    brand: 'Coach',
    price: 350.0,
    imageUrl: 'assets/Willis_Top_Handle_18.png',
    description:
        'Vintage-inspired structured handbag with classic top handle design and turn-lock closure. Features Coach\'s heritage craftsmanship with modern updates, including interior organization and premium leather construction that develops character with age.',
    colors: ['Chalk', 'Black', 'Green'],
    category: 'Structured',
  ),
  Bag(
    id: '19',
    name: 'Beat Shoulder Bag',
    brand: 'Coach',
    price: 420.0,
    imageUrl: 'assets/Beat_Shoulder_Bag.png',
    description:
        'Edgy shoulder bag with rock-and-roll inspired chain strap and bold hardware details. Features premium leather construction with attitude, perfect for adding a rebellious touch to any outfit while maintaining Coach\'s commitment to quality and craftsmanship.',
    colors: ['Black', 'Wine', 'Beige'],
    category: 'Shoulder',
  ),
  Bag(
    id: '20',
    name: 'Cassie Crossbody',
    brand: 'Coach',
    price: 310.0,
    imageUrl: 'assets/Cassie_Crossbody.png',
    description:
        'Compact crossbody bag with thoughtfully organized compartments and adjustable strap. Features zip-top closure, multiple pockets for easy organization, and Coach\'s signature leather quality in a size perfect for hands-free convenience.',
    colors: ['Black', 'Pink', 'Brown'],
    category: 'Crossbody',
  ),

  // ---------------- Prada ----------------
  Bag(
    id: '21',
    name: 'Galleria Saffiano',
    brand: 'Prada',
    price: 680.0,
    imageUrl: 'assets/Galleria_Saffiano.png',
    description:
        'Structured saffiano leather handbag with distinctive crosshatch texture and geometric lines. Features double handles, detachable shoulder strap, and spacious interior with multiple compartments. The scratch-resistant saffiano leather ensures lasting beauty and durability.',
    colors: ['Black', 'Beige', 'Light Blue'],
    category: 'Structured',
  ),
  Bag(
    id: '22',
    name: 'Cleo Brushed Leather',
    brand: 'Prada',
    price: 720.0,
    imageUrl: 'assets/Cleo_Brushed_Leather.png',
    description:
        'Modern shoulder bag with curved silhouette and contemporary aesthetic in soft brushed leather. Features magnetic closure, sleek curved lines, and minimalist design that embodies Prada\'s innovative approach to luxury while maintaining timeless appeal.',
    colors: ['White', 'Black', 'Silver'],
    category: 'Shoulder',
  ),
  Bag(
    id: '23',
    name: 'Re-Edition 2005 Nylon Bag',
    brand: 'Prada',
    price: 480.0,
    imageUrl: 'assets/Prada_Re_Edition_2005_Nylon.png',
    description:
        'Iconic nylon bag featuring the signature Prada triangle logo and detachable pouch for versatility. Made from durable Re-Nylon fabric created from recycled materials, combining sustainability with Prada\'s innovative design heritage and practical functionality.',
    colors: ['Black', 'Pink', 'Green'],
    category: 'Crossbody',
  ),
  Bag(
    id: '24',
    name: 'Diagramme Shoulder Bag',
    brand: 'Prada',
    price: 560.0,
    imageUrl: 'assets/Diagramme_Shoulder_Bag.png',
    description:
        'Quilted leather shoulder bag with geometric diamond pattern and chain strap details. Features luxurious quilted construction, premium leather, and contemporary design elements that showcase Prada\'s modern interpretation of classic quilting techniques.',
    colors: ['Black', 'Red', 'Grey'],
    category: 'Quilted',
  ),
  Bag(
    id: '25',
    name: 'Double Tote',
    brand: 'Prada',
    price: 640.0,
    imageUrl: 'assets/Double_Tote.png',
    description:
        'Elegant two-compartment leather tote with sophisticated architectural design and clean lines. Features dual top handles, spacious separated interior sections, and premium leather construction perfect for professional settings or organized everyday use.',
    colors: ['Camel', 'Black', 'White'],
    category: 'Tote',
  ),

  // ---------------- Charles & Keith ----------------
  Bag(
    id: '26',
    name: 'Quilted Shoulder Bag',
    brand: 'Charles & Keith',
    price: 150.0,
    imageUrl: 'assets/Quilted_Shoulder_Bag.png',
    description:
        'Stylish quilted shoulder bag with luxurious diamond pattern and elegant chain strap. Offers affordable luxury with premium-look quilting, magnetic snap closure, and versatile styling options that transition beautifully from casual to dressy occasions.',
    colors: ['Black', 'White', 'Blush'],
    category: 'Shoulder',
  ),
  Bag(
    id: '27',
    name: 'Top Handle Mini Bag',
    brand: 'Charles & Keith',
    price: 120.0,
    imageUrl: 'assets/Top_Handle_Mini_Bag.png',
    description:
        'Compact and chic mini bag with structured top-handle design and contemporary appeal. Perfect for evening occasions or when you need to carry just the essentials, featuring quality construction and trendy proportions at an accessible price point.',
    colors: ['Red', 'Pink', 'Black'],
    category: 'Structured',
  ),
  Bag(
    id: '28',
    name: 'Boxy Crossbody',
    brand: 'Charles & Keith',
    price: 110.0,
    imageUrl: 'assets/Boxy_Crossbody.png',
    description:
        'Trendy crossbody bag with structured boxy silhouette and modern geometric lines. Features adjustable strap, zip closure, and contemporary design that adds architectural interest to any outfit while providing hands-free convenience.',
    colors: ['Beige', 'Yellow', 'Black'],
    category: 'Crossbody',
  ),
  Bag(
    id: '29',
    name: 'Hobo Shoulder Bag',
    brand: 'Charles & Keith',
    price: 140.0,
    imageUrl: 'assets/Hobo_ShoulderBag.png',
    description:
        'Minimalist hobo bag with relaxed silhouette and spacious interior perfect for daily essentials. Features soft construction, comfortable shoulder strap, and understated design that embodies effortless chic style with practical functionality.',
    colors: ['Black', 'Olive', 'Cream'],
    category: 'Hobo',
  ),
  Bag(
    id: '30',
    name: 'Tote Bag with Pouch',
    brand: 'Charles & Keith',
    price: 160.0,
    imageUrl: 'assets/Tote_Bag_with_Pouch.png',
    description:
        'Functional tote bag with detachable matching pouch for enhanced organization and versatility. Features sturdy construction, comfortable handles, and the flexibility to use as a set or separately depending on your needs and occasions.',
    colors: ['Brown', 'Navy', 'White'],
    category: 'Tote',
  ),

  // ---------------- Gucci ----------------
  Bag(
    id: '31',
    name: 'GG Marmont Matelassé',
    brand: 'Gucci',
    price: 1200.0,
    imageUrl: 'assets/GG_Marmont_Matelassé.png',
    description:
        'Iconic Gucci Marmont bag with distinctive chevron quilted leather and antique gold-toned Double G hardware. Features the signature heart-shaped back and premium matelassé construction, representing contemporary luxury with vintage-inspired details and Italian craftsmanship.',
    colors: ['Black', 'Pink', 'Red'],
    category: 'Classic',
  ),
  Bag(
    id: '32',
    name: 'Dionysus GG Supreme',
    brand: 'Gucci',
    price: 1350.0,
    imageUrl: 'assets/Dionysus_GG_Supreme.png',
    description:
        'Structured bag featuring the iconic tiger head closure inspired by Greek mythology and the signature GG Supreme canvas. Combines Gucci\'s heritage monogram with contemporary design elements and exceptional Italian craftsmanship for a truly distinctive luxury piece.',
    colors: ['Beige', 'Brown', 'Black'],
    category: 'Structured',
  ),
  Bag(
    id: '33',
    name: 'Jackie 1961',
    brand: 'Gucci',
    price: 1280.0,
    imageUrl: 'assets/Jackie_1961.png',
    description:
        'Reissue of the iconic Gucci Jackie bag, originally favored by Jackie Kennedy Onassis. Features the distinctive curved silhouette, single top handle, and push-lock closure that made it a symbol of timeless elegance and sophisticated Italian design.',
    colors: ['White', 'Blue', 'Green'],
    category: 'Shoulder',
  ),
  Bag(
    id: '34',
    name: 'Soho Disco Bag',
    brand: 'Gucci',
    price: 980.0,
    imageUrl: 'assets/Soho_Disco_Bag.png',
    description:
        'Compact crossbody bag with embossed interlocking GG logo and disco-inspired tassel detail. Features premium pebbled leather, zip-top closure, and adjustable strap, perfect for day-to-night versatility with Gucci\'s signature style and quality.',
    colors: ['Red', 'Black', 'Gold'],
    category: 'Crossbody',
  ),
  Bag(
    id: '35',
    name: 'Ophidia Tote',
    brand: 'Gucci',
    price: 1100.0,
    imageUrl: 'assets/Ophidia_Tote.png',
    description:
        'Spacious tote bag featuring the classic GG Supreme canvas with green and red Web stripe detail. Includes leather trim, double handles, and the vintage Gucci logo, combining the house\'s archival elements with contemporary functionality for modern luxury.',
    colors: ['Beige', 'Brown', 'Navy'],
    category: 'Tote',
  ),

  // ---------------- Michael Kors ----------------
  Bag(
    id: '36',
    name: 'Jet Set Travel Tote',
    brand: 'Michael Kors',
    price: 220.0,
    imageUrl: 'assets/Jet_Set_Travel_Tote.png',
    description:
        'Practical and stylish tote designed for everyday use and travel adventures. Features durable saffiano leather construction, multiple interior compartments, sturdy handles, and the perfect size for work essentials, travel documents, or shopping trips.',
    colors: ['Black', 'Brown', 'Navy'],
    category: 'Tote',
  ),
  Bag(
    id: '37',
    name: 'Mercer Gallery',
    brand: 'Michael Kors',
    price: 260.0,
    imageUrl: 'assets/Mercer_Gallery.png',
    description:
        'Elegant bucket bag with sophisticated bucket silhouette and luxurious gold-tone hardware accents. Features premium leather construction, drawstring closure with magnetic snap, and spacious interior perfect for transitioning from office to evening events.',
    colors: ['Red', 'Tan', 'Black'],
    category: 'Bucket',
  ),
  Bag(
    id: '38',
    name: 'Whitney Shoulder Bag',
    brand: 'Michael Kors',
    price: 240.0,
    imageUrl: 'assets/Whitney_Shoulder_Bag.png',
    description:
        'Structured shoulder bag with classic push-lock closure and timeless appeal. Features premium pebbled leather, comfortable shoulder strap, organized interior with multiple pockets, and sophisticated design suitable for both professional and personal occasions.',
    colors: ['White', 'Black', 'Pink'],
    category: 'Shoulder',
  ),
  Bag(
    id: '39',
    name: 'Bedford Crossbody',
    brand: 'Michael Kors',
    price: 190.0,
    imageUrl: 'assets/bedford_crossbody.png',
    description:
        'Compact crossbody bag with adjustable strap and hands-free convenience. Features zip-top closure, exterior slip pocket for easy access, interior organization, and durable construction perfect for busy lifestyles and on-the-go activities.',
    colors: ['Beige', 'Brown', 'Black'],
    category: 'Crossbody',
  ),
  Bag(
    id: '40',
    name: 'Hamilton Satchel',
    brand: 'Michael Kors',
    price: 280.0,
    imageUrl: 'assets/Hamilton_Satchel.png',
    description:
        'Classic satchel with distinctive lock detail and structured architectural shape. Features premium saffiano leather, double top handles, detachable shoulder strap, and spacious organized interior perfect for professional settings and everyday sophistication.',
    colors: ['Black', 'Red', 'Navy'],
    category: 'Structured',
  ),
];
