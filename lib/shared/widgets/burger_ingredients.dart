import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// ─────────────────────────────────────────────────────────────────────────────
// USAGE: replace _IngredientTile in your splash_screen.dart with this widget,
// and change the _Ingredient list to use BurgerIngredient enum values.
//
// pubspec.yaml dependency needed:
//   flutter_svg: ^2.0.9
// ─────────────────────────────────────────────────────────────────────────────

enum BurgerLayer {
  topBun,
  pickles,
  onion,
  tomato,
  lettuce,
  cheese,
  patty,
  bottomBun,
}

class IngredientSvg extends StatelessWidget {
  final BurgerLayer layer;
  final double width;
  final double height;

  const IngredientSvg({
    super.key,
    required this.layer,
    this.width = 280,
    this.height = 72,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.string(
      _svgFor(layer),
      width: width,
      height: height,
      fit: BoxFit.contain,
    );
  }

  static String _svgFor(BurgerLayer layer) {
    switch (layer) {
      case BurgerLayer.topBun:
        return '''
<svg viewBox="0 0 280 72" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="g" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#D4892A"/>
      <stop offset="55%" stop-color="#E8A245"/>
      <stop offset="100%" stop-color="#C07818"/>
    </linearGradient>
  </defs>
  <!-- dome -->
  <ellipse cx="140" cy="30" rx="130" ry="28" fill="url(#g)"/>
  <!-- flat base -->
  <rect x="10" y="50" width="260" height="18" rx="4" fill="#B06818"/>
  <!-- sesame seeds -->
  <ellipse cx="100" cy="22" rx="7" ry="3.2" fill="#F5D878" opacity=".9" transform="rotate(-15,100,22)"/>
  <ellipse cx="130" cy="14" rx="7" ry="3.2" fill="#F5D878" opacity=".9" transform="rotate(8,130,14)"/>
  <ellipse cx="162" cy="18" rx="7" ry="3.2" fill="#F5D878" opacity=".9" transform="rotate(20,162,18)"/>
  <ellipse cx="190" cy="26" rx="6" ry="3" fill="#F5D878" opacity=".9" transform="rotate(-8,190,26)"/>
  <ellipse cx="118" cy="30" rx="6" ry="3" fill="#F5D878" opacity=".9" transform="rotate(25,118,30)"/>
  <ellipse cx="155" cy="32" rx="5" ry="2.5" fill="#F5D878" opacity=".85" transform="rotate(-20,155,32)"/>
  <!-- shine -->
  <ellipse cx="118" cy="16" rx="32" ry="9" fill="white" opacity=".13"/>
</svg>''';

      case BurgerLayer.pickles:
        return '''
<svg viewBox="0 0 280 48" xmlns="http://www.w3.org/2000/svg">
  <!-- pickle 1 -->
  <ellipse cx="100" cy="24" rx="80" ry="18" fill="#6DB56D"/>
  <ellipse cx="100" cy="24" rx="80" ry="18" fill="none" stroke="#4A8040" stroke-width="1.5"/>
  <circle cx="55"  cy="20" r="5" fill="#4A8040" opacity=".45"/>
  <circle cx="78"  cy="28" r="4" fill="#4A8040" opacity=".45"/>
  <circle cx="100" cy="20" r="5" fill="#4A8040" opacity=".45"/>
  <circle cx="122" cy="27" r="4" fill="#4A8040" opacity=".45"/>
  <circle cx="144" cy="20" r="5" fill="#4A8040" opacity=".45"/>
  <line x1="30" y1="24" x2="170" y2="24" stroke="#3A7030" stroke-width="1" opacity=".3"/>
  <!-- pickle 2 -->
  <ellipse cx="200" cy="26" rx="65" ry="16" fill="#5DAA5D"/>
  <ellipse cx="200" cy="26" rx="65" ry="16" fill="none" stroke="#3A7A3A" stroke-width="1.5"/>
  <circle cx="162" cy="22" r="4" fill="#3A7A3A" opacity=".45"/>
  <circle cx="183" cy="30" r="3.5" fill="#3A7A3A" opacity=".45"/>
  <circle cx="204" cy="22" r="4" fill="#3A7A3A" opacity=".45"/>
  <circle cx="225" cy="29" r="3.5" fill="#3A7A3A" opacity=".45"/>
  <line x1="148" y1="26" x2="252" y2="26" stroke="#2A6A2A" stroke-width="1" opacity=".3"/>
</svg>''';

      case BurgerLayer.onion:
        return '''
<svg viewBox="0 0 280 48" xmlns="http://www.w3.org/2000/svg">
  <!-- outer ring -->
  <ellipse cx="140" cy="24" rx="125" ry="20" fill="none" stroke="#E8E0CC" stroke-width="16"/>
  <ellipse cx="140" cy="24" rx="125" ry="20" fill="none" stroke="#C8C0A8" stroke-width="1"/>
  <!-- inner ring shine -->
  <ellipse cx="140" cy="22" rx="111" ry="15" fill="none" stroke="white" stroke-width="2.5" opacity=".3"/>
  <!-- inner smaller ring -->
  <ellipse cx="140" cy="26" rx="72" ry="12" fill="none" stroke="#DDD5C0" stroke-width="11"/>
  <ellipse cx="140" cy="24" rx="64" ry="9" fill="none" stroke="white" stroke-width="2" opacity=".22"/>
  <!-- layer lines -->
  <ellipse cx="140" cy="24" rx="125" ry="20" fill="none" stroke="#B8B0A0" stroke-width="0.5" opacity=".6"/>
  <ellipse cx="140" cy="24" rx="72" ry="12" fill="none" stroke="#A8A090" stroke-width="0.5" opacity=".5"/>
</svg>''';

      case BurgerLayer.tomato:
        return '''
<svg viewBox="0 0 280 52" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="tg" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="#E83030"/>
      <stop offset="100%" stop-color="#B81818"/>
    </linearGradient>
  </defs>
  <ellipse cx="140" cy="26" rx="132" ry="22" fill="url(#tg)"/>
  <!-- segment lines -->
  <path d="M50,20 Q140,10 230,20" fill="none" stroke="#901010" stroke-width="1" opacity=".5"/>
  <path d="M40,26 Q140,16 240,26" fill="none" stroke="#901010" stroke-width="1" opacity=".4"/>
  <path d="M50,32 Q140,22 230,32" fill="none" stroke="#901010" stroke-width="1" opacity=".3"/>
  <!-- seeds -->
  <ellipse cx="98"  cy="25" rx="9" ry="5" fill="#FF8888" opacity=".35"/>
  <ellipse cx="140" cy="21" rx="9" ry="5" fill="#FF8888" opacity=".35"/>
  <ellipse cx="182" cy="25" rx="9" ry="5" fill="#FF8888" opacity=".35"/>
  <ellipse cx="119" cy="31" rx="7" ry="4" fill="#FF8888" opacity=".25"/>
  <ellipse cx="161" cy="31" rx="7" ry="4" fill="#FF8888" opacity=".25"/>
  <!-- shine -->
  <ellipse cx="108" cy="18" rx="36" ry="7" fill="white" opacity=".15"/>
</svg>''';

      case BurgerLayer.lettuce:
        return '''
<svg viewBox="0 0 280 58" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="lg" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#6ACF60"/>
      <stop offset="100%" stop-color="#3A9A30"/>
    </linearGradient>
  </defs>
  <!-- main wavy leaf -->
  <path d="M8,30
    Q20,14 36,28 Q52,14 68,29 Q84,14 100,29
    Q116,14 132,29 Q148,14 164,29
    Q180,14 196,28 Q212,14 228,29
    Q244,14 260,28 Q272,18 272,32
    Q262,50 240,40 Q220,54 196,42
    Q172,56 148,43 Q124,56 100,43
    Q76,56 52,42 Q28,54 10,42
    Q4,38 8,30Z"
    fill="url(#lg)"/>
  <!-- vein lines -->
  <path d="M140,20 L140,45" fill="none" stroke="#2A8020" stroke-width="1.2" opacity=".5"/>
  <path d="M88,22 L84,44"  fill="none" stroke="#2A8020" stroke-width="1" opacity=".4"/>
  <path d="M192,22 L196,44" fill="none" stroke="#2A8020" stroke-width="1" opacity=".4"/>
  <!-- light edge -->
  <path d="M8,30
    Q20,14 36,28 Q52,14 68,29 Q84,14 100,29
    Q116,14 132,29 Q148,14 164,29
    Q180,14 196,28 Q212,14 228,29
    Q244,14 260,28"
    fill="none" stroke="#90E880" stroke-width="2" opacity=".55"/>
</svg>''';

      case BurgerLayer.cheese:
        return '''
<svg viewBox="0 0 280 48" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="cg" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="#F8CE42"/>
      <stop offset="100%" stop-color="#DDA020"/>
    </linearGradient>
  </defs>
  <!-- main cheese slice with slight overhang -->
  <polygon points="4,8 276,8 282,40 -2,40" fill="url(#cg)"/>
  <!-- melted side drips -->
  <path d="M4,8 Q0,22 3,40" fill="#F8CE42" stroke="none"/>
  <path d="M276,8 Q280,22 278,40" fill="#DDA020" stroke="none"/>
  <!-- small drip bottom left -->
  <path d="M30,40 Q28,46 32,48 Q36,46 34,40Z" fill="#DDA020"/>
  <path d="M80,40 Q78,44 82,46 Q86,44 84,40Z" fill="#DDA020"/>
  <!-- holes -->
  <ellipse cx="90"  cy="23" rx="9" ry="5" fill="#C48010" opacity=".3"/>
  <ellipse cx="140" cy="19" rx="11" ry="5" fill="#C48010" opacity=".3"/>
  <ellipse cx="192" cy="24" rx="9" ry="5" fill="#C48010" opacity=".3"/>
  <!-- shine line -->
  <path d="M18,12 Q140,7 262,12" fill="none" stroke="white" stroke-width="2.5" opacity=".22"/>
</svg>''';

      case BurgerLayer.patty:
        return '''
<svg viewBox="0 0 280 64" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="pg" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#5C2A0E"/>
      <stop offset="45%" stop-color="#7A3818"/>
      <stop offset="100%" stop-color="#3E1606"/>
    </linearGradient>
  </defs>
  <rect x="8" y="8" width="264" height="48" rx="12" fill="url(#pg)"/>
  <!-- grill marks (diagonal burnt lines) -->
  <line x1="44"  y1="10" x2="34"  y2="56" stroke="#2A0C04" stroke-width="6" stroke-linecap="round" opacity=".75"/>
  <line x1="82"  y1="10" x2="72"  y2="56" stroke="#2A0C04" stroke-width="6" stroke-linecap="round" opacity=".75"/>
  <line x1="120" y1="10" x2="110" y2="56" stroke="#2A0C04" stroke-width="6" stroke-linecap="round" opacity=".75"/>
  <line x1="158" y1="10" x2="148" y2="56" stroke="#2A0C04" stroke-width="6" stroke-linecap="round" opacity=".75"/>
  <line x1="196" y1="10" x2="186" y2="56" stroke="#2A0C04" stroke-width="6" stroke-linecap="round" opacity=".75"/>
  <line x1="234" y1="10" x2="224" y2="56" stroke="#2A0C04" stroke-width="6" stroke-linecap="round" opacity=".75"/>
  <!-- edge crust -->
  <rect x="8" y="8" width="264" height="48" rx="12" fill="none" stroke="#220A02" stroke-width="2"/>
  <!-- top highlight -->
  <rect x="8" y="8" width="264" height="10" rx="12" fill="white" opacity=".06"/>
  <!-- texture dots -->
  <circle cx="60"  cy="32" r="2.5" fill="#C05820" opacity=".35"/>
  <circle cx="100" cy="28" r="2"   fill="#C05820" opacity=".3"/>
  <circle cx="140" cy="34" r="2.5" fill="#C05820" opacity=".35"/>
  <circle cx="180" cy="28" r="2"   fill="#C05820" opacity=".3"/>
  <circle cx="220" cy="33" r="2.5" fill="#C05820" opacity=".35"/>
</svg>''';

      case BurgerLayer.bottomBun:
        return '''
<svg viewBox="0 0 280 52" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="bbg" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#E8A245"/>
      <stop offset="100%" stop-color="#B86818"/>
    </linearGradient>
  </defs>
  <!-- flat top (toasted inner face) -->
  <rect x="10" y="8" width="260" height="14" rx="4" fill="#E8B855"/>
  <!-- toasted marks -->
  <line x1="40"  y1="9"  x2="38"  y2="22" stroke="#C08820" stroke-width="3" opacity=".4"/>
  <line x1="80"  y1="9"  x2="78"  y2="22" stroke="#C08820" stroke-width="3" opacity=".4"/>
  <line x1="120" y1="9"  x2="118" y2="22" stroke="#C08820" stroke-width="3" opacity=".4"/>
  <line x1="160" y1="9"  x2="158" y2="22" stroke="#C08820" stroke-width="3" opacity=".4"/>
  <line x1="200" y1="9"  x2="198" y2="22" stroke="#C08820" stroke-width="3" opacity=".4"/>
  <line x1="240" y1="9"  x2="238" y2="22" stroke="#C08820" stroke-width="3" opacity=".4"/>
  <!-- dome bottom -->
  <ellipse cx="140" cy="40" rx="130" ry="16" fill="url(#bbg)"/>
  <!-- bottom edge dark -->
  <ellipse cx="140" cy="44" rx="130" ry="10" fill="#A05810"/>
  <!-- shine -->
  <ellipse cx="110" cy="38" rx="28" ry="5" fill="white" opacity=".1"/>
</svg>''';
    }
  }
}