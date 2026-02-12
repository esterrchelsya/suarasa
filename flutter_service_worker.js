'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "a023bb05ffecd5ea97e358a8465c8f00",
"assets/AssetManifest.bin.json": "b286133416a623d0b89d10c6c196e9b9",
"assets/assets/audio/jaka_tarub.mp3": "2344f50f66c2883b5443e5db4dd267ec",
"assets/assets/audio/malin_kundang.mp3": "432035d1c70d8231a5f56d39836083fb",
"assets/assets/audio/timun_mas.mp3": "2e1dd318e9a43368e0df47c6e922bd03",
"assets/assets/fonts/Lora-Bold.ttf": "a487e58050c7a815e9e5cc2d70a8f3ae",
"assets/assets/fonts/Lora-Regular.ttf": "7637dfac7457920e0367967d608ee3a8",
"assets/assets/fonts/Lora-SemiBold.ttf": "9a334f12e5bb77aa5827ed4029b3cafa",
"assets/assets/images/dongeng.png": "b10da482994350dc4a59ec9166d8d586",
"assets/assets/images/dongengbawang.png": "5d777acd44265d812691b0ddfa772a7c",
"assets/assets/images/dongengcindelaras.png": "048a8b8facd8e5cf6044bf00e6e15823",
"assets/assets/images/dongengkeong.png": "c650c2c0634477408f082289c3e2eb4c",
"assets/assets/images/dongengtimun.png": "f24687ff378bb76c1d69406bd171d542",
"assets/assets/images/fabel.png": "fb6da889a7838c4ac4a727de27c8d623",
"assets/assets/images/fabelkancilbuaya.png": "2165cdbeafefe4840f9f8cc81c5c5859",
"assets/assets/images/fabelkancilsiput.png": "ba588f33858ccafebeb4f10b4392f7b9",
"assets/assets/images/fabelkera.png": "2126d616d8f24433004d93dc976e1132",
"assets/assets/images/fabelkucing.png": "17be9236b821ad7d84d76bc2d7ebc09f",
"assets/assets/images/facebooklogo.png": "c1e7c6983d246aa951548145a2b8bad7",
"assets/assets/images/googlelogo.png": "f7b30345978568a2eeb08f437078649f",
"assets/assets/images/jakatarub_full.png": "48d7d287396b6e016c66e22e23a0a46a",
"assets/assets/images/jaka_1.png": "a88bf30082ace0cce64c7de278db36be",
"assets/assets/images/jaka_2.png": "064ceed52214ccab6567767c0157a355",
"assets/assets/images/jaka_awal.png": "915f1e609256d411902656988534086e",
"assets/assets/images/kucing_1.png": "8fd43170df2e705ef73b15737d354f06",
"assets/assets/images/kucing_2.png": "f3f26f26d600b7da01f6366188d69ef7",
"assets/assets/images/kucing_awal.png": "3abe773c7cadccdd5e5d1da2b47ceb26",
"assets/assets/images/legenda.png": "287562a332ff3af21b7a336cc5d5e5f4",
"assets/assets/images/legendamalin.png": "fa61a78bc562ec6720760c0b60bb4d92",
"assets/assets/images/legendaroro.png": "e9a0de92aca071d826d4c606443149d3",
"assets/assets/images/legendasangkuriang.png": "03247c2922cf8a87df4a8ac9ca58fdf5",
"assets/assets/images/legendatoba.png": "07f4935b428e13810b15e8de93066a3a",
"assets/assets/images/logosuarasa.png": "9169305d8ca89c1f7ccdc8488862ebc0",
"assets/assets/images/malin.png": "027858db62d27713f79f4f52589176b4",
"assets/assets/images/malin_1.png": "a4caf4fd5db56c4ce59d248b6ac8dbd0",
"assets/assets/images/malin_2.png": "f35160576496175afdc4c0d4b761204f",
"assets/assets/images/malin_3.png": "26129f16f7f2bb4c66b1b66464f32915",
"assets/assets/images/malin_4.png": "32a1854715f5dbb70e728bec15e84340",
"assets/assets/images/malin_awal.png": "cf2b4389424fb073de059b4214c8eaa2",
"assets/assets/images/malin_full.png": "c036f8b0db69634a3a8fe53b5ed108a6",
"assets/assets/images/mite.png": "435fd11ea0bd6ad7339a9b15d824d731",
"assets/assets/images/mitebatu.png": "4ceeeda6d4235e99b9d789b3670bfadd",
"assets/assets/images/mitedewisri.png": "acb9f471161f2ad2cbe4871d292bc5ae",
"assets/assets/images/mitejakatarub.png": "d28a4a50734fd20cd9ef33c9277cf052",
"assets/assets/images/mitenyirorokidul.png": "1acb99536b576eda2c53dbaf235a039a",
"assets/assets/images/pitung.png": "530708094429b5e530d8f8b00a293ee4",
"assets/assets/images/pitung_1.png": "32afdb3f1a177e79440f21e3b3609d0a",
"assets/assets/images/pitung_2.png": "e2cad486230282c9cf217c72d6a7133b",
"assets/assets/images/pitung_3.png": "06c72ea800a156eae74314786af354dd",
"assets/assets/images/pitung_awal.png": "58d0c3914b59c0dd210319c783dad5af",
"assets/assets/images/pitung_full.png": "5c15d6dc8409ea58e73b1b238d821064",
"assets/assets/images/profile.png": "b6e5564b5d0a98b48f33d8caf4a60e53",
"assets/assets/images/sage.png": "16ff0a2462ea246203d6f4e24898c361",
"assets/assets/images/sageairlangga.png": "93286a013cb60be2fa17545f62ebd7a4",
"assets/assets/images/sageciung.png": "9c7d943f24a594eff387e7628c6ae35f",
"assets/assets/images/sagejokotingkir.png": "a1ef6790b855aeb85716f4f2b0a26f4c",
"assets/assets/images/sagepitung.png": "155be032f44ba31555f9f3f0a6a16e34",
"assets/assets/images/timun.png": "09b8c260ceecd2e46f8ffa443fb7920d",
"assets/assets/images/timun_1.png": "7edc660a2d790159539b2fb17c247d8c",
"assets/assets/images/timun_2.png": "335a2273e87c723459055ca62ac110bb",
"assets/assets/images/timun_3.png": "3260a179bc93d41282a9d1aa48740fc0",
"assets/assets/images/timun_awal.png": "8edf78fdce62c0aa68cda02be9bbf675",
"assets/assets/images/timun_full.png": "29073b93e41f7c46c8e07e8eefd8f2eb",
"assets/FontManifest.json": "581efc3a7e6dd1adfce250142ce0a5fd",
"assets/fonts/MaterialIcons-Regular.otf": "baf644ba02a36f7eb63efa53e86829f6",
"assets/NOTICES": "8ff8e473cf6aa7e58726210761b724e3",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/shaders/stretch_effect.frag": "40d68efbbf360632f614c731219e95f0",
"canvaskit/canvaskit.js": "8331fe38e66b3a898c4f37648aaf7ee2",
"canvaskit/canvaskit.js.symbols": "a3c9f77715b642d0437d9c275caba91e",
"canvaskit/canvaskit.wasm": "9b6a7830bf26959b200594729d73538e",
"canvaskit/chromium/canvaskit.js": "a80c765aaa8af8645c9fb1aae53f9abf",
"canvaskit/chromium/canvaskit.js.symbols": "e2d09f0e434bc118bf67dae526737d07",
"canvaskit/chromium/canvaskit.wasm": "a726e3f75a84fcdf495a15817c63a35d",
"canvaskit/skwasm.js": "8060d46e9a4901ca9991edd3a26be4f0",
"canvaskit/skwasm.js.symbols": "3a4aadf4e8141f284bd524976b1d6bdc",
"canvaskit/skwasm.wasm": "7e5f3afdd3b0747a1fd4517cea239898",
"canvaskit/skwasm_heavy.js": "740d43a6b8240ef9e23eed8c48840da4",
"canvaskit/skwasm_heavy.js.symbols": "0755b4fb399918388d71b59ad390b055",
"canvaskit/skwasm_heavy.wasm": "b0be7910760d205ea4e011458df6ee01",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "24bc71911b75b5f8135c949e27a2984e",
"flutter_bootstrap.js": "484746990e4798efdfe13ff93bd36a2f",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "4b627f9c640932dd3d93e666d3f937d0",
"/": "4b627f9c640932dd3d93e666d3f937d0",
"main.dart.js": "c81290a7315b4b6f505e9786040dbe78",
"manifest.json": "d052b000664ef288031c9efe53bd3254",
"version.json": "c1416fba0012dfebc56202d728b21a10"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
