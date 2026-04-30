; ModuleID = 'marshal_methods.armeabi-v7a.ll'
source_filename = "marshal_methods.armeabi-v7a.ll"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [119 x ptr] zeroinitializer, align 4

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [238 x i32] [
	i32 10166715, ; 0: System.Net.NameResolution.dll => 0x9b21bb => 94
	i32 42639949, ; 1: System.Threading.Thread => 0x28aa24d => 109
	i32 67008169, ; 2: zh-Hant\Microsoft.Maui.Controls.resources => 0x3fe76a9 => 33
	i32 72070932, ; 3: Microsoft.Maui.Graphics.dll => 0x44bb714 => 50
	i32 117431740, ; 4: System.Runtime.InteropServices => 0x6ffddbc => 103
	i32 165246403, ; 5: Xamarin.AndroidX.Collection.dll => 0x9d975c3 => 55
	i32 182336117, ; 6: Xamarin.AndroidX.SwipeRefreshLayout.dll => 0xade3a75 => 73
	i32 195452805, ; 7: vi/Microsoft.Maui.Controls.resources.dll => 0xba65f85 => 30
	i32 199333315, ; 8: zh-HK/Microsoft.Maui.Controls.resources.dll => 0xbe195c3 => 31
	i32 205061960, ; 9: System.ComponentModel => 0xc38ff48 => 85
	i32 280992041, ; 10: cs/Microsoft.Maui.Controls.resources.dll => 0x10bf9929 => 2
	i32 317674968, ; 11: vi\Microsoft.Maui.Controls.resources => 0x12ef55d8 => 30
	i32 318968648, ; 12: Xamarin.AndroidX.Activity.dll => 0x13031348 => 51
	i32 336156722, ; 13: ja/Microsoft.Maui.Controls.resources.dll => 0x14095832 => 15
	i32 342366114, ; 14: Xamarin.AndroidX.Lifecycle.Common => 0x146817a2 => 62
	i32 356389973, ; 15: it/Microsoft.Maui.Controls.resources.dll => 0x153e1455 => 14
	i32 379916513, ; 16: System.Threading.Thread.dll => 0x16a510e1 => 109
	i32 385762202, ; 17: System.Memory.dll => 0x16fe439a => 92
	i32 395744057, ; 18: _Microsoft.Android.Resource.Designer => 0x17969339 => 34
	i32 435591531, ; 19: sv/Microsoft.Maui.Controls.resources.dll => 0x19f6996b => 26
	i32 442565967, ; 20: System.Collections => 0x1a61054f => 82
	i32 450948140, ; 21: Xamarin.AndroidX.Fragment.dll => 0x1ae0ec2c => 61
	i32 469710990, ; 22: System.dll => 0x1bff388e => 114
	i32 498788369, ; 23: System.ObjectModel => 0x1dbae811 => 99
	i32 500358224, ; 24: id/Microsoft.Maui.Controls.resources.dll => 0x1dd2dc50 => 13
	i32 503918385, ; 25: fi/Microsoft.Maui.Controls.resources.dll => 0x1e092f31 => 7
	i32 513247710, ; 26: Microsoft.Extensions.Primitives.dll => 0x1e9789de => 45
	i32 539058512, ; 27: Microsoft.Extensions.Logging => 0x20216150 => 42
	i32 592146354, ; 28: pt-BR/Microsoft.Maui.Controls.resources.dll => 0x234b6fb2 => 21
	i32 627609679, ; 29: Xamarin.AndroidX.CustomView => 0x2568904f => 59
	i32 627931235, ; 30: nl\Microsoft.Maui.Controls.resources => 0x256d7863 => 19
	i32 672442732, ; 31: System.Collections.Concurrent => 0x2814a96c => 80
	i32 688181140, ; 32: ca/Microsoft.Maui.Controls.resources.dll => 0x2904cf94 => 1
	i32 690569205, ; 33: System.Xml.Linq.dll => 0x29293ff5 => 111
	i32 706645707, ; 34: ko/Microsoft.Maui.Controls.resources.dll => 0x2a1e8ecb => 16
	i32 709557578, ; 35: de/Microsoft.Maui.Controls.resources.dll => 0x2a4afd4a => 4
	i32 722857257, ; 36: System.Runtime.Loader.dll => 0x2b15ed29 => 104
	i32 759454413, ; 37: System.Net.Requests => 0x2d445acd => 96
	i32 775507847, ; 38: System.IO.Compression => 0x2e394f87 => 89
	i32 777317022, ; 39: sk\Microsoft.Maui.Controls.resources => 0x2e54ea9e => 25
	i32 789151979, ; 40: Microsoft.Extensions.Options => 0x2f0980eb => 44
	i32 823281589, ; 41: System.Private.Uri.dll => 0x311247b5 => 100
	i32 830298997, ; 42: System.IO.Compression.Brotli => 0x317d5b75 => 88
	i32 885844228, ; 43: LSconnect.Bluetooth.Android.dll => 0x34cce904 => 37
	i32 904024072, ; 44: System.ComponentModel.Primitives.dll => 0x35e25008 => 83
	i32 926902833, ; 45: tr/Microsoft.Maui.Controls.resources.dll => 0x373f6a31 => 28
	i32 967690846, ; 46: Xamarin.AndroidX.Lifecycle.Common.dll => 0x39adca5e => 62
	i32 975874589, ; 47: System.Xml.XDocument => 0x3a2aaa1d => 113
	i32 992768348, ; 48: System.Collections.dll => 0x3b2c715c => 82
	i32 1012816738, ; 49: Xamarin.AndroidX.SavedState.dll => 0x3c5e5b62 => 72
	i32 1028951442, ; 50: Microsoft.Extensions.DependencyInjection.Abstractions => 0x3d548d92 => 41
	i32 1029334545, ; 51: da/Microsoft.Maui.Controls.resources.dll => 0x3d5a6611 => 3
	i32 1035644815, ; 52: Xamarin.AndroidX.AppCompat => 0x3dbaaf8f => 52
	i32 1044663988, ; 53: System.Linq.Expressions.dll => 0x3e444eb4 => 90
	i32 1052210849, ; 54: Xamarin.AndroidX.Lifecycle.ViewModel.dll => 0x3eb776a1 => 64
	i32 1082857460, ; 55: System.ComponentModel.TypeConverter => 0x408b17f4 => 84
	i32 1084122840, ; 56: Xamarin.Kotlin.StdLib => 0x409e66d8 => 77
	i32 1098259244, ; 57: System => 0x41761b2c => 114
	i32 1118262833, ; 58: ko\Microsoft.Maui.Controls.resources => 0x42a75631 => 16
	i32 1156455000, ; 59: InTheHand.AndroidActivity.dll => 0x44ee1a58 => 35
	i32 1168523401, ; 60: pt\Microsoft.Maui.Controls.resources => 0x45a64089 => 22
	i32 1178241025, ; 61: Xamarin.AndroidX.Navigation.Runtime.dll => 0x463a8801 => 69
	i32 1203215381, ; 62: pl/Microsoft.Maui.Controls.resources.dll => 0x47b79c15 => 20
	i32 1234928153, ; 63: nb/Microsoft.Maui.Controls.resources.dll => 0x499b8219 => 18
	i32 1260983243, ; 64: cs\Microsoft.Maui.Controls.resources => 0x4b2913cb => 2
	i32 1293217323, ; 65: Xamarin.AndroidX.DrawerLayout.dll => 0x4d14ee2b => 60
	i32 1324164729, ; 66: System.Linq => 0x4eed2679 => 91
	i32 1373134921, ; 67: zh-Hans\Microsoft.Maui.Controls.resources => 0x51d86049 => 32
	i32 1376866003, ; 68: Xamarin.AndroidX.SavedState => 0x52114ed3 => 72
	i32 1406073936, ; 69: Xamarin.AndroidX.CoordinatorLayout => 0x53cefc50 => 56
	i32 1430672901, ; 70: ar\Microsoft.Maui.Controls.resources => 0x55465605 => 0
	i32 1461004990, ; 71: es\Microsoft.Maui.Controls.resources => 0x57152abe => 6
	i32 1462112819, ; 72: System.IO.Compression.dll => 0x57261233 => 89
	i32 1469204771, ; 73: Xamarin.AndroidX.AppCompat.AppCompatResources => 0x57924923 => 53
	i32 1470490898, ; 74: Microsoft.Extensions.Primitives => 0x57a5e912 => 45
	i32 1480492111, ; 75: System.IO.Compression.Brotli.dll => 0x583e844f => 88
	i32 1493001747, ; 76: hi/Microsoft.Maui.Controls.resources.dll => 0x58fd6613 => 10
	i32 1514721132, ; 77: el/Microsoft.Maui.Controls.resources.dll => 0x5a48cf6c => 5
	i32 1543031311, ; 78: System.Text.RegularExpressions.dll => 0x5bf8ca0f => 108
	i32 1551623176, ; 79: sk/Microsoft.Maui.Controls.resources.dll => 0x5c7be408 => 25
	i32 1622152042, ; 80: Xamarin.AndroidX.Loader.dll => 0x60b0136a => 66
	i32 1624863272, ; 81: Xamarin.AndroidX.ViewPager2 => 0x60d97228 => 75
	i32 1636350590, ; 82: Xamarin.AndroidX.CursorAdapter => 0x6188ba7e => 58
	i32 1639515021, ; 83: System.Net.Http.dll => 0x61b9038d => 93
	i32 1639986890, ; 84: System.Text.RegularExpressions => 0x61c036ca => 108
	i32 1657153582, ; 85: System.Runtime => 0x62c6282e => 105
	i32 1658251792, ; 86: Xamarin.Google.Android.Material.dll => 0x62d6ea10 => 76
	i32 1677501392, ; 87: System.Net.Primitives.dll => 0x63fca3d0 => 95
	i32 1679769178, ; 88: System.Security.Cryptography => 0x641f3e5a => 106
	i32 1700273683, ; 89: InTheHand.AndroidActivity => 0x65581e13 => 35
	i32 1729485958, ; 90: Xamarin.AndroidX.CardView.dll => 0x6715dc86 => 54
	i32 1736233607, ; 91: ro/Microsoft.Maui.Controls.resources.dll => 0x677cd287 => 23
	i32 1743415430, ; 92: ca\Microsoft.Maui.Controls.resources => 0x67ea6886 => 1
	i32 1766324549, ; 93: Xamarin.AndroidX.SwipeRefreshLayout => 0x6947f945 => 73
	i32 1770582343, ; 94: Microsoft.Extensions.Logging.dll => 0x6988f147 => 42
	i32 1780572499, ; 95: Mono.Android.Runtime.dll => 0x6a216153 => 117
	i32 1782862114, ; 96: ms\Microsoft.Maui.Controls.resources => 0x6a445122 => 17
	i32 1788241197, ; 97: Xamarin.AndroidX.Fragment => 0x6a96652d => 61
	i32 1789249796, ; 98: LSconnect.Bluetooth.Android => 0x6aa5c904 => 37
	i32 1793755602, ; 99: he\Microsoft.Maui.Controls.resources => 0x6aea89d2 => 9
	i32 1808609942, ; 100: Xamarin.AndroidX.Loader => 0x6bcd3296 => 66
	i32 1813058853, ; 101: Xamarin.Kotlin.StdLib.dll => 0x6c111525 => 77
	i32 1813201214, ; 102: Xamarin.Google.Android.Material => 0x6c13413e => 76
	i32 1818569960, ; 103: Xamarin.AndroidX.Navigation.UI.dll => 0x6c652ce8 => 70
	i32 1824175904, ; 104: System.Text.Encoding.Extensions => 0x6cbab720 => 107
	i32 1828688058, ; 105: Microsoft.Extensions.Logging.Abstractions.dll => 0x6cff90ba => 43
	i32 1837035012, ; 106: InTheHand.Net.Bluetooth.dll => 0x6d7eee04 => 36
	i32 1842015223, ; 107: uk/Microsoft.Maui.Controls.resources.dll => 0x6dcaebf7 => 29
	i32 1853025655, ; 108: sv\Microsoft.Maui.Controls.resources => 0x6e72ed77 => 26
	i32 1858542181, ; 109: System.Linq.Expressions => 0x6ec71a65 => 90
	i32 1875935024, ; 110: fr\Microsoft.Maui.Controls.resources => 0x6fd07f30 => 8
	i32 1910275211, ; 111: System.Collections.NonGeneric.dll => 0x71dc7c8b => 81
	i32 1939592360, ; 112: System.Private.Xml.Linq => 0x739bd4a8 => 101
	i32 1968388702, ; 113: Microsoft.Extensions.Configuration.dll => 0x75533a5e => 38
	i32 2003115576, ; 114: el\Microsoft.Maui.Controls.resources => 0x77651e38 => 5
	i32 2019465201, ; 115: Xamarin.AndroidX.Lifecycle.ViewModel => 0x785e97f1 => 64
	i32 2025202353, ; 116: ar/Microsoft.Maui.Controls.resources.dll => 0x78b622b1 => 0
	i32 2045470958, ; 117: System.Private.Xml => 0x79eb68ee => 102
	i32 2055257422, ; 118: Xamarin.AndroidX.Lifecycle.LiveData.Core.dll => 0x7a80bd4e => 63
	i32 2066184531, ; 119: de\Microsoft.Maui.Controls.resources => 0x7b277953 => 4
	i32 2079903147, ; 120: System.Runtime.dll => 0x7bf8cdab => 105
	i32 2090596640, ; 121: System.Numerics.Vectors => 0x7c9bf920 => 98
	i32 2127167465, ; 122: System.Console => 0x7ec9ffe9 => 86
	i32 2159891885, ; 123: Microsoft.Maui => 0x80bd55ad => 48
	i32 2169148018, ; 124: hu\Microsoft.Maui.Controls.resources => 0x814a9272 => 12
	i32 2181898931, ; 125: Microsoft.Extensions.Options.dll => 0x820d22b3 => 44
	i32 2192057212, ; 126: Microsoft.Extensions.Logging.Abstractions => 0x82a8237c => 43
	i32 2193016926, ; 127: System.ObjectModel.dll => 0x82b6c85e => 99
	i32 2201107256, ; 128: Xamarin.KotlinX.Coroutines.Core.Jvm.dll => 0x83323b38 => 78
	i32 2201231467, ; 129: System.Net.Http => 0x8334206b => 93
	i32 2207618523, ; 130: it\Microsoft.Maui.Controls.resources => 0x839595db => 14
	i32 2266799131, ; 131: Microsoft.Extensions.Configuration.Abstractions => 0x871c9c1b => 39
	i32 2270573516, ; 132: fr/Microsoft.Maui.Controls.resources.dll => 0x875633cc => 8
	i32 2279755925, ; 133: Xamarin.AndroidX.RecyclerView.dll => 0x87e25095 => 71
	i32 2295906218, ; 134: System.Net.Sockets => 0x88d8bfaa => 97
	i32 2303942373, ; 135: nb\Microsoft.Maui.Controls.resources => 0x89535ee5 => 18
	i32 2305521784, ; 136: System.Private.CoreLib.dll => 0x896b7878 => 115
	i32 2353062107, ; 137: System.Net.Primitives => 0x8c40e0db => 95
	i32 2368005991, ; 138: System.Xml.ReaderWriter.dll => 0x8d24e767 => 112
	i32 2371007202, ; 139: Microsoft.Extensions.Configuration => 0x8d52b2e2 => 38
	i32 2395872292, ; 140: id\Microsoft.Maui.Controls.resources => 0x8ece1c24 => 13
	i32 2427813419, ; 141: hi\Microsoft.Maui.Controls.resources => 0x90b57e2b => 10
	i32 2435356389, ; 142: System.Console.dll => 0x912896e5 => 86
	i32 2458678730, ; 143: System.Net.Sockets.dll => 0x928c75ca => 97
	i32 2475788418, ; 144: Java.Interop.dll => 0x93918882 => 116
	i32 2480646305, ; 145: Microsoft.Maui.Controls => 0x93dba8a1 => 46
	i32 2550873716, ; 146: hr\Microsoft.Maui.Controls.resources => 0x980b3e74 => 11
	i32 2585220780, ; 147: System.Text.Encoding.Extensions.dll => 0x9a1756ac => 107
	i32 2593496499, ; 148: pl\Microsoft.Maui.Controls.resources => 0x9a959db3 => 20
	i32 2605712449, ; 149: Xamarin.KotlinX.Coroutines.Core.Jvm => 0x9b500441 => 78
	i32 2617129537, ; 150: System.Private.Xml.dll => 0x9bfe3a41 => 102
	i32 2620871830, ; 151: Xamarin.AndroidX.CursorAdapter.dll => 0x9c375496 => 58
	i32 2626831493, ; 152: ja\Microsoft.Maui.Controls.resources => 0x9c924485 => 15
	i32 2663698177, ; 153: System.Runtime.Loader => 0x9ec4cf01 => 104
	i32 2664396074, ; 154: System.Xml.XDocument.dll => 0x9ecf752a => 113
	i32 2732626843, ; 155: Xamarin.AndroidX.Activity => 0xa2e0939b => 51
	i32 2737747696, ; 156: Xamarin.AndroidX.AppCompat.AppCompatResources.dll => 0xa32eb6f0 => 53
	i32 2752995522, ; 157: pt-BR\Microsoft.Maui.Controls.resources => 0xa41760c2 => 21
	i32 2758225723, ; 158: Microsoft.Maui.Controls.Xaml => 0xa4672f3b => 47
	i32 2764765095, ; 159: Microsoft.Maui.dll => 0xa4caf7a7 => 48
	i32 2778768386, ; 160: Xamarin.AndroidX.ViewPager.dll => 0xa5a0a402 => 74
	i32 2785988530, ; 161: th\Microsoft.Maui.Controls.resources => 0xa60ecfb2 => 27
	i32 2801831435, ; 162: Microsoft.Maui.Graphics => 0xa7008e0b => 50
	i32 2806116107, ; 163: es/Microsoft.Maui.Controls.resources.dll => 0xa741ef0b => 6
	i32 2810250172, ; 164: Xamarin.AndroidX.CoordinatorLayout.dll => 0xa78103bc => 56
	i32 2831556043, ; 165: nl/Microsoft.Maui.Controls.resources.dll => 0xa8c61dcb => 19
	i32 2853208004, ; 166: Xamarin.AndroidX.ViewPager => 0xaa107fc4 => 74
	i32 2861189240, ; 167: Microsoft.Maui.Essentials => 0xaa8a4878 => 49
	i32 2909740682, ; 168: System.Private.CoreLib => 0xad6f1e8a => 115
	i32 2916838712, ; 169: Xamarin.AndroidX.ViewPager2.dll => 0xaddb6d38 => 75
	i32 2919462931, ; 170: System.Numerics.Vectors.dll => 0xae037813 => 98
	i32 2959614098, ; 171: System.ComponentModel.dll => 0xb0682092 => 85
	i32 2978675010, ; 172: Xamarin.AndroidX.DrawerLayout => 0xb18af942 => 60
	i32 3038032645, ; 173: _Microsoft.Android.Resource.Designer.dll => 0xb514b305 => 34
	i32 3057625584, ; 174: Xamarin.AndroidX.Navigation.Common => 0xb63fa9f0 => 67
	i32 3059408633, ; 175: Mono.Android.Runtime => 0xb65adef9 => 117
	i32 3059793426, ; 176: System.ComponentModel.Primitives => 0xb660be12 => 83
	i32 3077302341, ; 177: hu/Microsoft.Maui.Controls.resources.dll => 0xb76be845 => 12
	i32 3178803400, ; 178: Xamarin.AndroidX.Navigation.Fragment.dll => 0xbd78b0c8 => 68
	i32 3220365878, ; 179: System.Threading => 0xbff2e236 => 110
	i32 3258312781, ; 180: Xamarin.AndroidX.CardView => 0xc235e84d => 54
	i32 3283131112, ; 181: LSconnect.Bluetooth.Demo => 0xc3b09ae8 => 79
	i32 3305363605, ; 182: fi\Microsoft.Maui.Controls.resources => 0xc503d895 => 7
	i32 3316684772, ; 183: System.Net.Requests.dll => 0xc5b097e4 => 96
	i32 3317135071, ; 184: Xamarin.AndroidX.CustomView.dll => 0xc5b776df => 59
	i32 3346324047, ; 185: Xamarin.AndroidX.Navigation.Runtime => 0xc774da4f => 69
	i32 3357674450, ; 186: ru\Microsoft.Maui.Controls.resources => 0xc8220bd2 => 24
	i32 3362522851, ; 187: Xamarin.AndroidX.Core => 0xc86c06e3 => 57
	i32 3366347497, ; 188: Java.Interop => 0xc8a662e9 => 116
	i32 3374999561, ; 189: Xamarin.AndroidX.RecyclerView => 0xc92a6809 => 71
	i32 3381016424, ; 190: da\Microsoft.Maui.Controls.resources => 0xc9863768 => 3
	i32 3428513518, ; 191: Microsoft.Extensions.DependencyInjection.dll => 0xcc5af6ee => 40
	i32 3463511458, ; 192: hr/Microsoft.Maui.Controls.resources.dll => 0xce70fda2 => 11
	i32 3471940407, ; 193: System.ComponentModel.TypeConverter.dll => 0xcef19b37 => 84
	i32 3476120550, ; 194: Mono.Android => 0xcf3163e6 => 118
	i32 3479583265, ; 195: ru/Microsoft.Maui.Controls.resources.dll => 0xcf663a21 => 24
	i32 3484440000, ; 196: ro\Microsoft.Maui.Controls.resources => 0xcfb055c0 => 23
	i32 3509114376, ; 197: System.Xml.Linq => 0xd128d608 => 111
	i32 3580758918, ; 198: zh-HK\Microsoft.Maui.Controls.resources => 0xd56e0b86 => 31
	i32 3608519521, ; 199: System.Linq.dll => 0xd715a361 => 91
	i32 3641597786, ; 200: Xamarin.AndroidX.Lifecycle.LiveData.Core => 0xd90e5f5a => 63
	i32 3643446276, ; 201: tr\Microsoft.Maui.Controls.resources => 0xd92a9404 => 28
	i32 3643854240, ; 202: Xamarin.AndroidX.Navigation.Fragment => 0xd930cda0 => 68
	i32 3657292374, ; 203: Microsoft.Extensions.Configuration.Abstractions.dll => 0xd9fdda56 => 39
	i32 3672681054, ; 204: Mono.Android.dll => 0xdae8aa5e => 118
	i32 3697841164, ; 205: zh-Hant/Microsoft.Maui.Controls.resources.dll => 0xdc68940c => 33
	i32 3724971120, ; 206: Xamarin.AndroidX.Navigation.Common.dll => 0xde068c70 => 67
	i32 3732100267, ; 207: System.Net.NameResolution => 0xde7354ab => 94
	i32 3748608112, ; 208: System.Diagnostics.DiagnosticSource => 0xdf6f3870 => 87
	i32 3786282454, ; 209: Xamarin.AndroidX.Collection => 0xe1ae15d6 => 55
	i32 3792276235, ; 210: System.Collections.NonGeneric => 0xe2098b0b => 81
	i32 3823082795, ; 211: System.Security.Cryptography.dll => 0xe3df9d2b => 106
	i32 3841636137, ; 212: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 0xe4fab729 => 41
	i32 3849253459, ; 213: System.Runtime.InteropServices.dll => 0xe56ef253 => 103
	i32 3889960447, ; 214: zh-Hans/Microsoft.Maui.Controls.resources.dll => 0xe7dc15ff => 32
	i32 3896106733, ; 215: System.Collections.Concurrent.dll => 0xe839deed => 80
	i32 3896760992, ; 216: Xamarin.AndroidX.Core.dll => 0xe843daa0 => 57
	i32 3928044579, ; 217: System.Xml.ReaderWriter => 0xea213423 => 112
	i32 3931092270, ; 218: Xamarin.AndroidX.Navigation.UI => 0xea4fb52e => 70
	i32 3955647286, ; 219: Xamarin.AndroidX.AppCompat.dll => 0xebc66336 => 52
	i32 3980434154, ; 220: th/Microsoft.Maui.Controls.resources.dll => 0xed409aea => 27
	i32 3987592930, ; 221: he/Microsoft.Maui.Controls.resources.dll => 0xedadd6e2 => 9
	i32 4006520317, ; 222: LSconnect.Bluetooth.Demo.dll => 0xeecea5fd => 79
	i32 4025784931, ; 223: System.Memory => 0xeff49a63 => 92
	i32 4046471985, ; 224: Microsoft.Maui.Controls.Xaml.dll => 0xf1304331 => 47
	i32 4068434129, ; 225: System.Private.Xml.Linq.dll => 0xf27f60d1 => 101
	i32 4073602200, ; 226: System.Threading.dll => 0xf2ce3c98 => 110
	i32 4094352644, ; 227: Microsoft.Maui.Essentials.dll => 0xf40add04 => 49
	i32 4100113165, ; 228: System.Private.Uri => 0xf462c30d => 100
	i32 4102112229, ; 229: pt/Microsoft.Maui.Controls.resources.dll => 0xf48143e5 => 22
	i32 4125707920, ; 230: ms/Microsoft.Maui.Controls.resources.dll => 0xf5e94e90 => 17
	i32 4126470640, ; 231: Microsoft.Extensions.DependencyInjection => 0xf5f4f1f0 => 40
	i32 4135137151, ; 232: InTheHand.Net.Bluetooth => 0xf6792f7f => 36
	i32 4150914736, ; 233: uk\Microsoft.Maui.Controls.resources => 0xf769eeb0 => 29
	i32 4182413190, ; 234: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll => 0xf94a8f86 => 65
	i32 4213026141, ; 235: System.Diagnostics.DiagnosticSource.dll => 0xfb1dad5d => 87
	i32 4271975918, ; 236: Microsoft.Maui.Controls.dll => 0xfea12dee => 46
	i32 4292120959 ; 237: Xamarin.AndroidX.Lifecycle.ViewModelSavedState => 0xffd4917f => 65
], align 4

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [238 x i32] [
	i32 94, ; 0
	i32 109, ; 1
	i32 33, ; 2
	i32 50, ; 3
	i32 103, ; 4
	i32 55, ; 5
	i32 73, ; 6
	i32 30, ; 7
	i32 31, ; 8
	i32 85, ; 9
	i32 2, ; 10
	i32 30, ; 11
	i32 51, ; 12
	i32 15, ; 13
	i32 62, ; 14
	i32 14, ; 15
	i32 109, ; 16
	i32 92, ; 17
	i32 34, ; 18
	i32 26, ; 19
	i32 82, ; 20
	i32 61, ; 21
	i32 114, ; 22
	i32 99, ; 23
	i32 13, ; 24
	i32 7, ; 25
	i32 45, ; 26
	i32 42, ; 27
	i32 21, ; 28
	i32 59, ; 29
	i32 19, ; 30
	i32 80, ; 31
	i32 1, ; 32
	i32 111, ; 33
	i32 16, ; 34
	i32 4, ; 35
	i32 104, ; 36
	i32 96, ; 37
	i32 89, ; 38
	i32 25, ; 39
	i32 44, ; 40
	i32 100, ; 41
	i32 88, ; 42
	i32 37, ; 43
	i32 83, ; 44
	i32 28, ; 45
	i32 62, ; 46
	i32 113, ; 47
	i32 82, ; 48
	i32 72, ; 49
	i32 41, ; 50
	i32 3, ; 51
	i32 52, ; 52
	i32 90, ; 53
	i32 64, ; 54
	i32 84, ; 55
	i32 77, ; 56
	i32 114, ; 57
	i32 16, ; 58
	i32 35, ; 59
	i32 22, ; 60
	i32 69, ; 61
	i32 20, ; 62
	i32 18, ; 63
	i32 2, ; 64
	i32 60, ; 65
	i32 91, ; 66
	i32 32, ; 67
	i32 72, ; 68
	i32 56, ; 69
	i32 0, ; 70
	i32 6, ; 71
	i32 89, ; 72
	i32 53, ; 73
	i32 45, ; 74
	i32 88, ; 75
	i32 10, ; 76
	i32 5, ; 77
	i32 108, ; 78
	i32 25, ; 79
	i32 66, ; 80
	i32 75, ; 81
	i32 58, ; 82
	i32 93, ; 83
	i32 108, ; 84
	i32 105, ; 85
	i32 76, ; 86
	i32 95, ; 87
	i32 106, ; 88
	i32 35, ; 89
	i32 54, ; 90
	i32 23, ; 91
	i32 1, ; 92
	i32 73, ; 93
	i32 42, ; 94
	i32 117, ; 95
	i32 17, ; 96
	i32 61, ; 97
	i32 37, ; 98
	i32 9, ; 99
	i32 66, ; 100
	i32 77, ; 101
	i32 76, ; 102
	i32 70, ; 103
	i32 107, ; 104
	i32 43, ; 105
	i32 36, ; 106
	i32 29, ; 107
	i32 26, ; 108
	i32 90, ; 109
	i32 8, ; 110
	i32 81, ; 111
	i32 101, ; 112
	i32 38, ; 113
	i32 5, ; 114
	i32 64, ; 115
	i32 0, ; 116
	i32 102, ; 117
	i32 63, ; 118
	i32 4, ; 119
	i32 105, ; 120
	i32 98, ; 121
	i32 86, ; 122
	i32 48, ; 123
	i32 12, ; 124
	i32 44, ; 125
	i32 43, ; 126
	i32 99, ; 127
	i32 78, ; 128
	i32 93, ; 129
	i32 14, ; 130
	i32 39, ; 131
	i32 8, ; 132
	i32 71, ; 133
	i32 97, ; 134
	i32 18, ; 135
	i32 115, ; 136
	i32 95, ; 137
	i32 112, ; 138
	i32 38, ; 139
	i32 13, ; 140
	i32 10, ; 141
	i32 86, ; 142
	i32 97, ; 143
	i32 116, ; 144
	i32 46, ; 145
	i32 11, ; 146
	i32 107, ; 147
	i32 20, ; 148
	i32 78, ; 149
	i32 102, ; 150
	i32 58, ; 151
	i32 15, ; 152
	i32 104, ; 153
	i32 113, ; 154
	i32 51, ; 155
	i32 53, ; 156
	i32 21, ; 157
	i32 47, ; 158
	i32 48, ; 159
	i32 74, ; 160
	i32 27, ; 161
	i32 50, ; 162
	i32 6, ; 163
	i32 56, ; 164
	i32 19, ; 165
	i32 74, ; 166
	i32 49, ; 167
	i32 115, ; 168
	i32 75, ; 169
	i32 98, ; 170
	i32 85, ; 171
	i32 60, ; 172
	i32 34, ; 173
	i32 67, ; 174
	i32 117, ; 175
	i32 83, ; 176
	i32 12, ; 177
	i32 68, ; 178
	i32 110, ; 179
	i32 54, ; 180
	i32 79, ; 181
	i32 7, ; 182
	i32 96, ; 183
	i32 59, ; 184
	i32 69, ; 185
	i32 24, ; 186
	i32 57, ; 187
	i32 116, ; 188
	i32 71, ; 189
	i32 3, ; 190
	i32 40, ; 191
	i32 11, ; 192
	i32 84, ; 193
	i32 118, ; 194
	i32 24, ; 195
	i32 23, ; 196
	i32 111, ; 197
	i32 31, ; 198
	i32 91, ; 199
	i32 63, ; 200
	i32 28, ; 201
	i32 68, ; 202
	i32 39, ; 203
	i32 118, ; 204
	i32 33, ; 205
	i32 67, ; 206
	i32 94, ; 207
	i32 87, ; 208
	i32 55, ; 209
	i32 81, ; 210
	i32 106, ; 211
	i32 41, ; 212
	i32 103, ; 213
	i32 32, ; 214
	i32 80, ; 215
	i32 57, ; 216
	i32 112, ; 217
	i32 70, ; 218
	i32 52, ; 219
	i32 27, ; 220
	i32 9, ; 221
	i32 79, ; 222
	i32 92, ; 223
	i32 47, ; 224
	i32 101, ; 225
	i32 110, ; 226
	i32 49, ; 227
	i32 100, ; 228
	i32 22, ; 229
	i32 17, ; 230
	i32 40, ; 231
	i32 36, ; 232
	i32 29, ; 233
	i32 65, ; 234
	i32 87, ; 235
	i32 46, ; 236
	i32 65 ; 237
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 4

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 4

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 0, ; id 0x0; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 4

; Functions

; Function attributes: "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.str.0)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 4, !tbaa !3
	ret void
}

; Strings
@.str.0 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

; Metadata
!llvm.module.flags = !{!0, !1, !7}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!"Xamarin.Android remotes/origin/release/8.0.4xx @ 82d8938cf80f6d5fa6c28529ddfbdb753d805ab4"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"min_enum_size", i32 4}
