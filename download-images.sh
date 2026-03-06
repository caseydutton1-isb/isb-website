#!/bin/bash
# Run this script from the isb-website directory to download all images from the Wix CDN
# Usage: chmod +x download-images.sh && ./download-images.sh

mkdir -p images

echo "Downloading ISB website images from Wix CDN..."

# Logo
curl -sL -o images/logo.png "https://static.wixstatic.com/media/8d0ef8_e4819e25897a41739443f8ec7c6c1e4a~mv2.png/v1/fill/w_214,h_216,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/8d0ef8_e4819e25897a41739443f8ec7c6c1e4a~mv2.png"
echo "  ✓ logo.png"

# Home hero
curl -sL -o images/hero-home.jpg "https://static.wixstatic.com/media/8d0ef8_d6b64418d11044cea6d99a402c5488ec~mv2.jpg/v1/fill/w_1920,h_1280,al_c,q_90,usm_0.66_1.00_0.01,enc_avif,quality_auto/8d0ef8_d6b64418d11044cea6d99a402c5488ec~mv2.jpg"
echo "  ✓ hero-home.jpg"

# Jungle waterfall
curl -sL -o images/jungle-waterfall.jpg "https://static.wixstatic.com/media/c210e4e81f3c4726a251ccd1dfd28150.jpg/v1/fill/w_1260,h_840,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/c210e4e81f3c4726a251ccd1dfd28150.jpg"
echo "  ✓ jungle-waterfall.jpg"

# Planet section
curl -sL -o images/planet-section.jpg "https://static.wixstatic.com/media/a3c153_e48867de15e3448fb46666ec0297b5f6~mv2.jpg/v1/fill/w_1424,h_1068,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/a3c153_e48867de15e3448fb46666ec0297b5f6~mv2.jpg"
echo "  ✓ planet-section.jpg"

# Biosphere map (home - cropped)
curl -sL -o images/biosphere-map-home.jpg "https://static.wixstatic.com/media/8d0ef8_c705689fd2614c97b13053611f7c678f~mv2.jpg/v1/fill/w_1860,h_1070,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/Europe%20Biosphere%20Map%202022-2023%20-%20Map%20Only_edited.jpg"
echo "  ✓ biosphere-map-home.jpg"

# Collaborator logos
curl -sL -o images/endoca-logo.jpeg "https://static.wixstatic.com/media/8d0ef8_3c505def41ba42d3ba613daed6b332b4~mv2.jpeg/v1/fill/w_290,h_290,al_c,q_80,usm_0.66_1.00_0.01,enc_avif,quality_auto/Endoca%20Logo.jpeg"
echo "  ✓ endoca-logo.jpeg"

curl -sL -o images/wef-logo.png "https://static.wixstatic.com/media/8d0ef8_746c54c90ce245c2ab0fe5bee525a64b~mv2.png/v1/fill/w_350,h_216,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/WEF%20Logo.png"
echo "  ✓ wef-logo.png"

curl -sL -o images/wwf-logo.png "https://static.wixstatic.com/media/8d0ef8_1c6736adf07443df829bb2946b1a4ab7~mv2.png/v1/fill/w_194,h_290,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/WWF_logo_svg.png"
echo "  ✓ wwf-logo.png"

curl -sL -o images/unesco-logo.png "https://static.wixstatic.com/media/8d0ef8_8f1269d4ebb54ac78d2f94d8da73cf8d~mv2.png/v1/fill/w_388,h_216,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/UNESCO%20Logo%20FULL.png"
echo "  ✓ unesco-logo.png"

# Join section images
curl -sL -o images/join-bg.jpg "https://static.wixstatic.com/media/c837a6_0f9a4576e86442e3b124952322acdd72~mv2.jpg/v1/fill/w_1172,h_660,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/c837a6_0f9a4576e86442e3b124952322acdd72~mv2.jpg"
echo "  ✓ join-bg.jpg"

curl -sL -o images/join-overlay.png "https://static.wixstatic.com/media/c837a6_159e86d4444649fcada7bff77ae670adf000.png/v1/fill/w_1000,h_1000,al_c,q_90,usm_0.66_1.00_0.01,enc_avif,quality_auto/c837a6_159e86d4444649fcada7bff77ae670adf000.png"
echo "  ✓ join-overlay.png"

# About Us page images
curl -sL -o images/about-hero.jpg "https://static.wixstatic.com/media/8d0ef8_2ae767aba7de40e6bbd42a300213741d~mv2.jpg/v1/fill/w_680,h_1020,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/8d0ef8_2ae767aba7de40e6bbd42a300213741d~mv2.jpg"
echo "  ✓ about-hero.jpg"

curl -sL -o images/plant-biologist.jpeg "https://static.wixstatic.com/media/11062b_2c98db9f620e4fdd8ff773db9f624065~mv2.jpeg/v1/fill/w_976,h_650,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/11062b_2c98db9f620e4fdd8ff773db9f624065~mv2.jpeg"
echo "  ✓ plant-biologist.jpeg"

curl -sL -o images/scientist-greenhouse.jpg "https://static.wixstatic.com/media/11062b_000aa4518ab34dc58c86e45d47547ce4~mv2.jpg/v1/fill/w_978,h_652,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/11062b_000aa4518ab34dc58c86e45d47547ce4~mv2.jpg"
echo "  ✓ scientist-greenhouse.jpg"

curl -sL -o images/nature-reserve.jpg "https://static.wixstatic.com/media/11062b_ee4f1bb802f944a78d37c283bed438d6~mv2.jpg/v1/fill/w_1830,h_1220,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/11062b_ee4f1bb802f944a78d37c283bed438d6~mv2.jpg"
echo "  ✓ nature-reserve.jpg"

curl -sL -o images/trees-cliff.jpg "https://static.wixstatic.com/media/11062b_cb046c2e592d4b9f9609493b8a5765ea~mv2.jpg/v1/fill/w_1792,h_1194,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/11062b_cb046c2e592d4b9f9609493b8a5765ea~mv2.jpg"
echo "  ✓ trees-cliff.jpg"

curl -sL -o images/dark-rainforest.jpg "https://static.wixstatic.com/media/11062b_3e0a36c0ad64447f8e85e55e7696e199~mv2.jpg/v1/fill/w_1860,h_1070,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/Dark%20Rainforest%20Path.jpg"
echo "  ✓ dark-rainforest.jpg"

# Biospheres page
curl -sL -o images/biosphere-hero.jpg "https://static.wixstatic.com/media/c837a6_3f53cdbff83b47b19a97bd35c767333c~mv2.jpg/v1/fill/w_1960,h_1102,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/c837a6_3f53cdbff83b47b19a97bd35c767333c~mv2.jpg"
echo "  ✓ biosphere-hero.jpg"

curl -sL -o images/biosphere-map-full.jpg "https://static.wixstatic.com/media/8d0ef8_d99447dcf6514fe5b74323f8d08e6cd8~mv2.jpg/v1/fill/w_1866,h_1320,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/8d0ef8_d99447dcf6514fe5b74323f8d08e6cd8~mv2.jpg"
echo "  ✓ biosphere-map-full.jpg"

curl -sL -o images/biosphere-interaction.png "https://static.wixstatic.com/media/8d0ef8_e3f84c54898647c893e8f5890463eb84~mv2.png/v1/fill/w_654,h_584,al_c,q_90,usm_0.66_1.00_0.01,enc_avif,quality_auto/8d0ef8_e3f84c54898647c893e8f5890463eb84~mv2.png"
echo "  ✓ biosphere-interaction.png"

# Contact page
curl -sL -o images/peaceful-lake.jpg "https://static.wixstatic.com/media/7258d5af3b9e4cf9975558c2fab043ff.jpg/v1/fill/w_672,h_448,al_c,q_80,usm_0.66_1.00_0.01,enc_avif,quality_auto/7258d5af3b9e4cf9975558c2fab043ff.jpg"
echo "  ✓ peaceful-lake.jpg"

echo ""
echo "✅ All images downloaded to ./images/"
echo "Total files: $(ls images/ | wc -l)"
echo "Total size: $(du -sh images/ | cut -f1)"
