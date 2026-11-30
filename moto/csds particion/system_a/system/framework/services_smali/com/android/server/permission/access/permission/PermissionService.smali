.class public final Lcom/android/server/permission/access/permission/PermissionService;
.super Ljava/lang/Object;
.source "PermissionService.kt"

# interfaces
.implements Lcom/android/server/pm/permission/PermissionManagerServiceInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/permission/access/permission/PermissionService$Companion;,
        Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;,
        Lcom/android/server/permission/access/permission/PermissionService$OnPermissionsChangeListeners;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPermissionService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PermissionService.kt\ncom/android/server/permission/access/permission/PermissionService\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 AccessCheckingService.kt\ncom/android/server/permission/access/AccessCheckingService\n+ 4 IndexedMapExtensions.kt\ncom/android/server/permission/access/immutable/IndexedMapExtensionsKt\n+ 5 Permission.kt\ncom/android/server/permission/access/permission/Permission\n+ 6 ArrayMapExtensions.kt\ncom/android/server/permission/access/collection/ArrayMapExtensionsKt\n+ 7 BinderExtensions.kt\ncom/android/server/permission/access/util/BinderExtensionsKt\n+ 8 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 9 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 10 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 11 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 12 ArraySetExtensions.kt\ncom/android/server/permission/access/collection/ArraySetExtensionsKt\n+ 13 SparseBooleanArrayExtensions.kt\ncom/android/server/permission/access/collection/SparseBooleanArrayExtensionsKt\n+ 14 IntReferenceMapExtensions.kt\ncom/android/server/permission/access/immutable/IntReferenceMapExtensionsKt\n+ 15 IndexedReferenceMapExtensions.kt\ncom/android/server/permission/access/immutable/IndexedReferenceMapExtensionsKt\n+ 16 IndexedSetExtensions.kt\ncom/android/server/permission/access/immutable/IndexedSetExtensionsKt\n*L\n1#1,2875:1\n337#1:2900\n339#1:2904\n340#1:2908\n341#1,3:2910\n337#1:2915\n339#1:2919\n340#1:2923\n341#1,3:2925\n2219#1,2:3242\n2221#1,2:3250\n2219#1,2:3252\n2221#1,2:3258\n2219#1,2:3260\n2221#1,2:3267\n2219#1,2:3269\n2219#1,2:3273\n2219#1,2:3275\n2221#1,2:3281\n2219#1,2:3285\n2221#1,2:3291\n2219#1,2:3294\n2221#1,2:3300\n2219#1,2:3304\n2219#1,2:3306\n2221#1,2:3312\n2221#1,2:3314\n2221#1,2:3317\n2221#1,2:3320\n2458#1,5:3374\n2458#1,5:3381\n1#2:2876\n1#2:2882\n1#2:2897\n1#2:2903\n1#2:2918\n1#2:2935\n1#2:2947\n1#2:2959\n1#2:2971\n1#2:2990\n1#2:3007\n1#2:3027\n1#2:3079\n1#2:3094\n1#2:3102\n1#2:3142\n1#2:3153\n1#2:3166\n1#2:3191\n1#2:3232\n1#2:3240\n1#2:3329\n1#2:3337\n1#2:3360\n1#2:3371\n1#2:3390\n286#3,2:2877\n286#3,2:2885\n286#3,2:2887\n286#3,2:2890\n286#3,2:2901\n286#3,2:2916\n286#3,2:2930\n286#3,2:2938\n286#3,2:2940\n292#3,5:2950\n297#3,3:2956\n300#3,2:2960\n292#3,5:2962\n297#3,3:2968\n300#3,2:2972\n286#3,2:2979\n286#3,2:2981\n286#3,2:2985\n286#3,2:2993\n292#3,8:2999\n300#3,2:3008\n292#3,5:3010\n297#3,3:3024\n300#3,2:3028\n286#3,2:3040\n286#3,2:3042\n286#3,2:3049\n286#3,2:3051\n286#3,2:3062\n292#3,8:3071\n300#3,2:3080\n292#3,5:3082\n297#3,3:3091\n300#3,2:3095\n286#3,2:3097\n286#3,2:3105\n292#3,5:3123\n297#3,3:3139\n300#3,2:3143\n292#3,8:3145\n300#3,2:3154\n292#3,5:3156\n297#3,3:3163\n300#3,2:3167\n286#3,2:3169\n286#3,2:3181\n286#3,2:3198\n286#3,2:3204\n286#3,2:3206\n286#3,2:3322\n286#3,2:3324\n286#3,2:3332\n286#3,2:3340\n286#3,2:3350\n292#3,8:3352\n300#3,2:3361\n292#3,8:3363\n300#3,2:3372\n88#4:2879\n47#4,2:2880\n50#4:2883\n89#4:2884\n88#4:2892\n47#4,2:2893\n50#4:2898\n89#4:2899\n88#4:2905\n47#4,2:2906\n50#4:2913\n89#4:2914\n88#4:2920\n47#4,2:2921\n50#4:2928\n89#4:2929\n88#4:2932\n47#4,2:2933\n50#4:2936\n89#4:2937\n88#4:2942\n47#4,2:2943\n50#4:2948\n89#4:2949\n47#4,2:2974\n50#4:2978\n88#4:2987\n47#4,2:2988\n50#4:2991\n89#4:2992\n47#4,4:2995\n47#4,2:3044\n50#4:3048\n29#4:3053\n47#4,2:3054\n30#4,4:3056\n50#4:3060\n34#4:3061\n88#4:3099\n47#4,2:3100\n50#4:3103\n89#4:3104\n47#4,4:3200\n47#4,4:3218\n93#4,4:3228\n93#4,4:3236\n47#4,2:3244\n50#4:3249\n47#4,4:3254\n47#4,2:3262\n50#4:3266\n47#4,4:3277\n47#4,4:3287\n47#4,4:3296\n47#4,4:3308\n80#4:3326\n47#4,2:3327\n50#4:3330\n81#4:3331\n80#4:3334\n47#4,2:3335\n50#4:3338\n81#4:3339\n47#4,2:3344\n50#4:3348\n36#5:2889\n39#5:2895\n36#5:2896\n48#5:2909\n63#5:2924\n36#5:2945\n33#5:2946\n42#5:2955\n42#5:2967\n153#5:2976\n33#5:2977\n87#5:2983\n63#5:2984\n78#5:3017\n63#5:3018\n57#5:3019\n48#5:3020\n66#5:3021\n63#5:3022\n78#5:3030\n63#5:3031\n114#5:3032\n63#5:3033\n57#5:3034\n48#5:3035\n87#5:3036\n63#5:3037\n57#5:3038\n48#5:3039\n36#5:3107\n141#5:3108\n132#5,13:3109\n33#5:3122\n141#5:3130\n132#5,7:3131\n66#5:3171\n63#5:3172\n66#5:3185\n63#5:3186\n45#5:3246\n33#5:3247\n36#5:3248\n33#5:3264\n36#5:3265\n57#5:3346\n48#5:3347\n40#6,2:3015\n43#6:3023\n99#6,2:3046\n52#6,4:3187\n52#6,4:3386\n99#6,2:3404\n99#6,2:3406\n23#7,5:3064\n23#7,5:3397\n12474#8,2:3069\n13404#8,2:3342\n13406#8:3349\n13330#8,2:3391\n13330#8,2:3393\n13330#8,2:3395\n12474#8,2:3402\n215#9:3087\n216#9:3090\n215#9,2:3161\n215#9:3175\n216#9:3178\n215#9:3183\n216#9:3195\n215#9:3227\n216#9:3233\n1855#10,2:3088\n1864#10,2:3128\n1866#10:3138\n1855#10:3184\n1856#10:3194\n37#11,2:3173\n37#11,2:3179\n72#12,2:3176\n72#12,2:3192\n72#12,2:3379\n65#13,2:3196\n44#14,2:3208\n44#14,4:3210\n44#14,4:3214\n47#14:3226\n44#14,2:3271\n47#14:3319\n44#15,4:3222\n44#15,2:3283\n47#15:3293\n44#16,2:3234\n47#16:3241\n44#16,2:3302\n47#16:3316\n*S KotlinDebug\n*F\n+ 1 PermissionService.kt\ncom/android/server/permission/access/permission/PermissionService\n*L\n325#1:2900\n325#1:2904\n325#1:2908\n325#1:2910,3\n330#1:2915\n330#1:2919\n330#1:2923\n330#1:2925,3\n2115#1:3242,2\n2115#1:3250,2\n2131#1:3252,2\n2131#1:3258,2\n2138#1:3260,2\n2138#1:3267,2\n2155#1:3269,2\n2158#1:3273,2\n2160#1:3275,2\n2160#1:3281,2\n2178#1:3285,2\n2178#1:3291,2\n2190#1:3294,2\n2190#1:3300,2\n2199#1:3304,2\n2202#1:3306,2\n2202#1:3312,2\n2199#1:3314,2\n2158#1:3317,2\n2155#1:3320,2\n2329#1:3374,5\n2344#1:3381,5\n184#1:2882\n311#1:2897\n325#1:2903\n330#1:2918\n339#1:2935\n360#1:2947\n381#1:2959\n411#1:2971\n623#1:2990\n815#1:3007\n844#1:3027\n1395#1:3079\n1459#1:3094\n1680#1:3102\n1867#1:3142\n1884#1:3153\n1892#1:3166\n1965#1:3191\n2102#1:3232\n2107#1:3240\n2241#1:3329\n2267#1:3337\n2305#1:3360\n2316#1:3371\n2363#1:3390\n182#1:2877,2\n206#1:2885,2\n242#1:2887,2\n295#1:2890,2\n325#1:2901,2\n330#1:2916,2\n337#1:2930,2\n350#1:2938,2\n358#1:2940,2\n381#1:2950,5\n381#1:2956,3\n381#1:2960,2\n411#1:2962,5\n411#1:2968,3\n411#1:2972,2\n491#1:2979,2\n539#1:2981,2\n618#1:2985,2\n644#1:2993,2\n815#1:2999,8\n815#1:3008,2\n844#1:3010,5\n844#1:3024,3\n844#1:3028,2\n1099#1:3040,2\n1142#1:3042,2\n1184#1:3049,2\n1206#1:3051,2\n1240#1:3062,2\n1395#1:3071,8\n1395#1:3080,2\n1459#1:3082,5\n1459#1:3091,3\n1459#1:3095,2\n1666#1:3097,2\n1765#1:3105,2\n1867#1:3123,5\n1867#1:3139,3\n1867#1:3143,2\n1884#1:3145,8\n1884#1:3154,2\n1892#1:3156,5\n1892#1:3163,3\n1892#1:3167,2\n1932#1:3169,2\n1954#1:3181,2\n2042#1:3198,2\n2052#1:3204,2\n2062#1:3206,2\n2226#1:3322,2\n2240#1:3324,2\n2256#1:3332,2\n2275#1:3340,2\n2302#1:3350,2\n2305#1:3352,8\n2305#1:3361,2\n2316#1:3363,8\n2316#1:3372,2\n184#1:2879\n184#1:2880,2\n184#1:2883\n184#1:2884\n311#1:2892\n311#1:2893,2\n311#1:2898\n311#1:2899\n325#1:2905\n325#1:2906,2\n325#1:2913\n325#1:2914\n330#1:2920\n330#1:2921,2\n330#1:2928\n330#1:2929\n339#1:2932\n339#1:2933,2\n339#1:2936\n339#1:2937\n360#1:2942\n360#1:2943,2\n360#1:2948\n360#1:2949\n458#1:2974,2\n458#1:2978\n623#1:2987\n623#1:2988,2\n623#1:2991\n623#1:2992\n653#1:2995,4\n1152#1:3044,2\n1152#1:3048\n1208#1:3053\n1208#1:3054,2\n1208#1:3056,4\n1208#1:3060\n1208#1:3061\n1680#1:3099\n1680#1:3100,2\n1680#1:3103\n1680#1:3104\n2044#1:3200,4\n2086#1:3218,4\n2102#1:3228,4\n2107#1:3236,4\n2116#1:3244,2\n2116#1:3249\n2132#1:3254,4\n2139#1:3262,2\n2139#1:3266\n2161#1:3277,4\n2179#1:3287,4\n2191#1:3296,4\n2203#1:3308,4\n2241#1:3326\n2241#1:3327,2\n2241#1:3330\n2241#1:3331\n2267#1:3334\n2267#1:3335,2\n2267#1:3338\n2267#1:3339\n2281#1:3344,2\n2281#1:3348\n245#1:2889\n313#1:2895\n314#1:2896\n326#1:2909\n331#1:2924\n361#1:2945\n362#1:2946\n386#1:2955\n415#1:2967\n460#1:2976\n460#1:2977\n599#1:2983\n599#1:2984\n864#1:3017\n864#1:3018\n864#1:3019\n864#1:3020\n896#1:3021\n896#1:3022\n935#1:3030\n935#1:3031\n936#1:3032\n936#1:3033\n944#1:3034\n944#1:3035\n953#1:3036\n953#1:3037\n1039#1:3038\n1039#1:3039\n1773#1:3107\n1780#1:3108\n1780#1:3109,13\n1788#1:3122\n1872#1:3130\n1872#1:3131,7\n1933#1:3171\n1933#1:3172\n1963#1:3185\n1963#1:3186\n2117#1:3246\n2119#1:3247\n2121#1:3248\n2141#1:3264\n2142#1:3265\n2286#1:3346\n2286#1:3347\n845#1:3015,2\n845#1:3023\n1155#1:3046,2\n1965#1:3187,4\n2363#1:3386,4\n2843#1:3404,2\n2845#1:3406,2\n1253#1:3064,5\n2492#1:3397,5\n1387#1:3069,2\n2277#1:3342,2\n2277#1:3349\n2415#1:3391,2\n2418#1:3393,2\n2450#1:3395,2\n2619#1:3402,2\n1460#1:3087\n1460#1:3090\n1893#1:3161,2\n1938#1:3175\n1938#1:3178\n1956#1:3183\n1956#1:3195\n2097#1:3227\n2097#1:3233\n1465#1:3088,2\n1870#1:3128,2\n1870#1:3138\n1961#1:3184\n1961#1:3194\n1934#1:3173,2\n1949#1:3179,2\n1944#1:3176,2\n1966#1:3192,2\n2342#1:3379,2\n2003#1:3196,2\n2083#1:3208,2\n2084#1:3210,4\n2085#1:3214,4\n2083#1:3226\n2156#1:3271,2\n2156#1:3319\n2090#1:3222,4\n2173#1:3283,2\n2173#1:3293\n2106#1:3234,2\n2106#1:3241\n2197#1:3302,2\n2197#1:3316\n*E\n"
.end annotation


# static fields
.field private static final BACKGROUND_RATIONALE_CHANGE_ID:J

.field private static final BACKUP_TIMEOUT_MILLIS:J

.field public static final Companion:Lcom/android/server/permission/access/permission/PermissionService$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final FULLER_PERMISSIONS:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final NOTIFICATIONS_PERMISSIONS:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# instance fields
.field private final context:Landroid/content/Context;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final devicePolicy:Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private handler:Landroid/os/Handler;

.field private handlerThread:Landroid/os/HandlerThread;

.field private final isDelayedPermissionBackupFinished:Landroid/util/SparseBooleanArray;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private metricsLogger:Lcom/android/internal/logging/MetricsLogger;

.field private final mountedStorageVolumes:Landroid/util/ArraySet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "storageVolumeLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private onPermissionFlagsChangedListener:Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;

.field private onPermissionsChangeListeners:Lcom/android/server/permission/access/permission/PermissionService$OnPermissionsChangeListeners;

.field private packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

.field private packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

.field private permissionControllerManager:Landroid/permission/PermissionControllerManager;

.field private platformCompat:Lcom/android/internal/compat/IPlatformCompat;

.field private final policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final service:Lcom/android/server/permission/access/AccessCheckingService;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final storageVolumeLock:Ljava/lang/Object;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final storageVolumePackageNames:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "storageVolumeLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private systemConfig:Lcom/android/server/SystemConfig;

.field private userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

.field private userManagerService:Lcom/android/server/pm/UserManagerService;

.field private virtualDeviceManagerInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lcom/android/server/permission/access/permission/PermissionService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/permission/access/permission/PermissionService$Companion;-><init>(Lcom/android/server/permission/jarjar/kotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/android/server/permission/access/permission/PermissionService;->Companion:Lcom/android/server/permission/access/permission/PermissionService$Companion;

    .line 2831
    const-class v0, Lcom/android/server/permission/access/permission/PermissionService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    .line 2839
    const-wide/32 v0, 0x8c7dff3

    sput-wide v0, Lcom/android/server/permission/access/permission/PermissionService;->BACKGROUND_RATIONALE_CHANGE_ID:J

    .line 2842
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move-object v1, v0

    .local v1, "$this$FULLER_PERMISSIONS_u24lambda_u24204":Landroid/util/ArrayMap;
    const/4 v2, 0x0

    .line 2843
    .local v2, "$i$a$-apply-PermissionService$Companion$FULLER_PERMISSIONS$1":I
    nop

    .line 2844
    nop

    .line 2843
    const-string v3, "android.permission.ACCESS_COARSE_LOCATION"

    .local v3, "key$iv":Ljava/lang/Object;
    move-object v4, v1

    .local v4, "$this$set$iv":Landroid/util/ArrayMap;
    const-string v5, "android.permission.ACCESS_FINE_LOCATION"

    .local v5, "value$iv":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 99
    .local v6, "$i$f$set":I
    invoke-virtual {v4, v3, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    nop

    .line 2845
    .end local v3    # "key$iv":Ljava/lang/Object;
    .end local v4    # "$this$set$iv":Landroid/util/ArrayMap;
    .end local v5    # "value$iv":Ljava/lang/Object;
    .end local v6    # "$i$f$set":I
    nop

    .line 2846
    nop

    .line 2845
    const-string v3, "android.permission.INTERACT_ACROSS_USERS"

    .restart local v3    # "key$iv":Ljava/lang/Object;
    .restart local v4    # "$this$set$iv":Landroid/util/ArrayMap;
    const-string v5, "android.permission.INTERACT_ACROSS_USERS_FULL"

    .restart local v5    # "value$iv":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 99
    .restart local v6    # "$i$f$set":I
    invoke-virtual {v4, v3, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    nop

    .line 2847
    .end local v3    # "key$iv":Ljava/lang/Object;
    .end local v4    # "$this$set$iv":Landroid/util/ArrayMap;
    .end local v5    # "value$iv":Ljava/lang/Object;
    .end local v6    # "$i$f$set":I
    nop

    .line 2842
    .end local v1    # "$this$FULLER_PERMISSIONS_u24lambda_u24204":Landroid/util/ArrayMap;
    .end local v2    # "$i$a$-apply-PermissionService$Companion$FULLER_PERMISSIONS$1":I
    sput-object v0, Lcom/android/server/permission/access/permission/PermissionService;->FULLER_PERMISSIONS:Landroid/util/ArrayMap;

    .line 2849
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/permission/access/collection/ArraySetExtensionsKt;->arraySetOf([Ljava/lang/Object;)Landroid/util/ArraySet;

    move-result-object v0

    sput-object v0, Lcom/android/server/permission/access/permission/PermissionService;->NOTIFICATIONS_PERMISSIONS:Landroid/util/ArraySet;

    .line 2859
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/permission/access/permission/PermissionService;->BACKUP_TIMEOUT_MILLIS:J

    return-void
.end method

.method public constructor <init>(Lcom/android/server/permission/access/AccessCheckingService;)V
    .registers 5
    .param p1, "service"    # Lcom/android/server/permission/access/AccessCheckingService;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .line 111
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    const-string/jumbo v1, "permission"

    const-string/jumbo v2, "uid"

    invoke-virtual {v0, v2, v1}, Lcom/android/server/permission/access/AccessCheckingService;->getSchemePolicy$frameworks__base__services__permission__android_common__services_permission_pre_jarjar(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/permission/access/SchemePolicy;

    move-result-object v0

    const-string/jumbo v1, "null cannot be cast to non-null type com.android.server.permission.access.permission.AppIdPermissionPolicy"

    invoke-static {v0, v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 114
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    const-string v1, "device-permission"

    invoke-virtual {v0, v2, v1}, Lcom/android/server/permission/access/AccessCheckingService;->getSchemePolicy$frameworks__base__services__permission__android_common__services_permission_pre_jarjar(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/permission/access/SchemePolicy;

    move-result-object v0

    const-string/jumbo v1, "null cannot be cast to non-null type com.android.server.permission.access.permission.DevicePermissionPolicy"

    invoke-static {v0, v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/android/server/permission/access/permission/DevicePermissionPolicy;

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->devicePolicy:Lcom/android/server/permission/access/permission/DevicePermissionPolicy;

    .line 116
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    .line 130
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->storageVolumeLock:Ljava/lang/Object;

    .line 131
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->mountedStorageVolumes:Landroid/util/ArraySet;

    .line 133
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->storageVolumePackageNames:Landroid/util/ArrayMap;

    .line 146
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->isDelayedPermissionBackupFinished:Landroid/util/SparseBooleanArray;

    .line 108
    return-void
.end method

.method public static final synthetic access$enforcePermissionTreeSize(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/GetStateScope;Landroid/content/pm/PermissionInfo;Lcom/android/server/permission/access/permission/Permission;)V
    .registers 4
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;
    .param p1, "$receiver"    # Lcom/android/server/permission/access/GetStateScope;
    .param p2, "permissionInfo"    # Landroid/content/pm/PermissionInfo;
    .param p3, "permissionTree"    # Lcom/android/server/permission/access/permission/Permission;

    .line 108
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/permission/access/permission/PermissionService;->enforcePermissionTreeSize(Lcom/android/server/permission/access/GetStateScope;Landroid/content/pm/PermissionInfo;Lcom/android/server/permission/access/permission/Permission;)V

    return-void
.end method

.method public static final synthetic access$getAndEnforcePermissionTree(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/GetStateScope;Ljava/lang/String;)Lcom/android/server/permission/access/permission/Permission;
    .registers 4
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;
    .param p1, "$receiver"    # Lcom/android/server/permission/access/GetStateScope;
    .param p2, "permissionName"    # Ljava/lang/String;

    .line 108
    invoke-direct {p0, p1, p2}, Lcom/android/server/permission/access/permission/PermissionService;->getAndEnforcePermissionTree(Lcom/android/server/permission/access/GetStateScope;Ljava/lang/String;)Lcom/android/server/permission/access/permission/Permission;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$getContext$p(Lcom/android/server/permission/access/permission/PermissionService;)Landroid/content/Context;
    .registers 2
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;

    .line 108
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    return-object v0
.end method

.method public static final synthetic access$getDevicePolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    .registers 2
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;

    .line 108
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->devicePolicy:Lcom/android/server/permission/access/permission/DevicePermissionPolicy;

    return-object v0
.end method

.method public static final synthetic access$getFULLER_PERMISSIONS$cp()Landroid/util/ArrayMap;
    .registers 1

    .line 108
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->FULLER_PERMISSIONS:Landroid/util/ArrayMap;

    return-object v0
.end method

.method public static final synthetic access$getHandler$p(Lcom/android/server/permission/access/permission/PermissionService;)Landroid/os/Handler;
    .registers 2
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;

    .line 108
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method public static final synthetic access$getLOG_TAG$cp()Ljava/lang/String;
    .registers 1

    .line 108
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getNOTIFICATIONS_PERMISSIONS$cp()Landroid/util/ArraySet;
    .registers 1

    .line 108
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->NOTIFICATIONS_PERMISSIONS:Landroid/util/ArraySet;

    return-object v0
.end method

.method public static final synthetic access$getOnPermissionFlagsChangedListener$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;
    .registers 2
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;

    .line 108
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->onPermissionFlagsChangedListener:Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;

    return-object v0
.end method

.method public static final synthetic access$getOnPermissionsChangeListeners$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/PermissionService$OnPermissionsChangeListeners;
    .registers 2
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;

    .line 108
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->onPermissionsChangeListeners:Lcom/android/server/permission/access/permission/PermissionService$OnPermissionsChangeListeners;

    return-object v0
.end method

.method public static final synthetic access$getPolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .registers 2
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;

    .line 108
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    return-object v0
.end method

.method public static final synthetic access$getService$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/AccessCheckingService;
    .registers 2
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;

    .line 108
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    return-object v0
.end method

.method public static final synthetic access$isDelayedPermissionBackupFinished$p(Lcom/android/server/permission/access/permission/PermissionService;)Landroid/util/SparseBooleanArray;
    .registers 2
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;

    .line 108
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->isDelayedPermissionBackupFinished:Landroid/util/SparseBooleanArray;

    return-object v0
.end method

.method public static final synthetic access$killUid(Lcom/android/server/permission/access/permission/PermissionService;ILjava/lang/String;)V
    .registers 3
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;
    .param p1, "uid"    # I
    .param p2, "reason"    # Ljava/lang/String;

    .line 108
    invoke-direct {p0, p1, p2}, Lcom/android/server/permission/access/permission/PermissionService;->killUid(ILjava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$setAppOpPermissionGranted(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Z)V
    .registers 6
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;
    .param p1, "$receiver"    # Lcom/android/server/permission/access/MutateStateScope;
    .param p2, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
    .param p3, "userId"    # I
    .param p4, "permissionName"    # Ljava/lang/String;
    .param p5, "isGranted"    # Z

    .line 108
    invoke-direct/range {p0 .. p5}, Lcom/android/server/permission/access/permission/PermissionService;->setAppOpPermissionGranted(Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Z)V

    return-void
.end method

.method public static final synthetic access$setRuntimePermissionGranted(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;ZZZZLjava/lang/String;)V
    .registers 11
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;
    .param p1, "$receiver"    # Lcom/android/server/permission/access/MutateStateScope;
    .param p2, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
    .param p3, "userId"    # I
    .param p4, "permissionName"    # Ljava/lang/String;
    .param p5, "deviceId"    # Ljava/lang/String;
    .param p6, "isGranted"    # Z
    .param p7, "canManageRolePermission"    # Z
    .param p8, "overridePolicyFixed"    # Z
    .param p9, "reportError"    # Z
    .param p10, "methodName"    # Ljava/lang/String;

    .line 108
    invoke-direct/range {p0 .. p10}, Lcom/android/server/permission/access/permission/PermissionService;->setRuntimePermissionGranted(Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;ZZZZLjava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$updatePermissionFlags(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;IIZZZLjava/lang/String;Ljava/lang/String;)V
    .registers 13
    .param p0, "$this"    # Lcom/android/server/permission/access/permission/PermissionService;
    .param p1, "$receiver"    # Lcom/android/server/permission/access/MutateStateScope;
    .param p2, "appId"    # I
    .param p3, "userId"    # I
    .param p4, "permissionName"    # Ljava/lang/String;
    .param p5, "deviceId"    # Ljava/lang/String;
    .param p6, "flagMask"    # I
    .param p7, "flagValues"    # I
    .param p8, "canUpdateSystemFlags"    # Z
    .param p9, "reportErrorForUnknownPermission"    # Z
    .param p10, "isPermissionRequested"    # Z
    .param p11, "methodName"    # Ljava/lang/String;
    .param p12, "packageName"    # Ljava/lang/String;

    .line 108
    invoke-direct/range {p0 .. p12}, Lcom/android/server/permission/access/permission/PermissionService;->updatePermissionFlags(Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;IIZZZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final addAllowlistedRestrictedPermissionsUnchecked(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/util/List;I)V
    .registers 12
    .param p1, "androidPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "appId"    # I
    .param p3, "permissionNames"    # Ljava/util/List;
    .param p4, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 1720
    nop

    .line 1721
    nop

    .line 1722
    nop

    .line 1723
    nop

    .line 1720
    const/4 v0, 0x2

    invoke-direct {p0, p2, v0, p4}, Lcom/android/server/permission/access/permission/PermissionService;->getAllowlistedRestrictedPermissionsUnchecked(III)Ljava/util/ArrayList;

    move-result-object v0

    .line 1725
    if-eqz v0, :cond_20

    .line 1720
    nop

    .line 1725
    nop

    .line 2876
    .local v0, "it":Ljava/util/ArrayList;
    const/4 v1, 0x0

    .line 1725
    .local v1, "$i$a$-let-PermissionService$addAllowlistedRestrictedPermissionsUnchecked$newPermissionNames$1":I
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2, p3}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    move-object v3, v2

    .line 2876
    .local v3, "$this$addAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24103_u24lambda_u24102":Landroid/util/ArraySet;
    const/4 v4, 0x0

    .line 1725
    .local v4, "$i$a$-apply-PermissionService$addAllowlistedRestrictedPermissionsUnchecked$newPermissionNames$1$1":I
    invoke-static {v3, v0}, Lcom/android/server/permission/jarjar/kotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    .end local v3    # "$this$addAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24103_u24lambda_u24102":Landroid/util/ArraySet;
    .end local v4    # "$i$a$-apply-PermissionService$addAllowlistedRestrictedPermissionsUnchecked$newPermissionNames$1$1":I
    invoke-static {v2}, Lcom/android/server/permission/jarjar/kotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 1720
    .end local v0    # "it":Ljava/util/ArrayList;
    .end local v1    # "$i$a$-let-PermissionService$addAllowlistedRestrictedPermissionsUnchecked$newPermissionNames$1":I
    if-eqz v0, :cond_20

    move-object v4, v0

    goto :goto_21

    .line 1725
    :cond_20
    move-object v4, p3

    .line 1720
    :goto_21
    nop

    .line 1719
    nop

    .line 1727
    .local v4, "newPermissionNames":Ljava/util/List;
    nop

    .line 1728
    nop

    .line 1729
    nop

    .line 1730
    nop

    .line 1731
    nop

    .line 1732
    nop

    .line 1727
    const/4 v5, 0x2

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->setAllowlistedRestrictedPermissionsUnchecked(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/util/List;II)V

    .line 1734
    return-void
.end method

.method private final calculatePermissionTreeFootprint(Lcom/android/server/permission/access/GetStateScope;Lcom/android/server/permission/access/permission/Permission;)I
    .registers 19
    .param p1, "$this$calculatePermissionTreeFootprint"    # Lcom/android/server/permission/access/GetStateScope;
    .param p2, "permissionTree"    # Lcom/android/server/permission/access/permission/Permission;

    .line 456
    const/4 v0, 0x0

    .line 457
    .local v0, "size":I
    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .local v2, "$this$calculatePermissionTreeFootprint_u24lambda_u2440":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v3, 0x0

    .line 458
    .local v3, "$i$a$-with-PermissionService$calculatePermissionTreeFootprint$1":I
    move-object/from16 v4, p1

    invoke-virtual {v2, v4}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v5

    .local v5, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v6, 0x0

    .line 47
    .local v6, "$i$f$forEachIndexed":I
    const/4 v7, 0x0

    .local v7, "index$iv":I
    invoke-virtual {v5}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v8

    :goto_12
    if-ge v7, v8, :cond_48

    .line 48
    invoke-virtual {v5, v7}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v5, v7}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/permission/access/permission/Permission;

    .local v10, "permission":Lcom/android/server/permission/access/permission/Permission;
    check-cast v9, Ljava/lang/String;

    const/4 v9, 0x0

    .line 459
    .local v9, "$i$a$-forEachIndexed-PermissionService$calculatePermissionTreeFootprint$1$1":I
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/permission/access/permission/Permission;->getAppId()I

    move-result v11

    invoke-virtual {v10}, Lcom/android/server/permission/access/permission/Permission;->getAppId()I

    move-result v12

    if-ne v11, v12, :cond_43

    .line 460
    move-object v11, v10

    .local v11, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v12, 0x0

    .line 153
    .local v12, "$i$f$getFootprint":I
    move-object v13, v11

    .local v13, "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v14, 0x0

    .line 33
    .local v14, "$i$f$getName":I
    invoke-virtual {v13}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v15

    iget-object v13, v15, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    .line 153
    .end local v13    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v14    # "$i$f$getName":I
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    invoke-virtual {v11}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/pm/PermissionInfo;->calculateFootprint()I

    move-result v14

    add-int/2addr v13, v14

    .line 460
    .end local v11    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v12    # "$i$f$getFootprint":I
    add-int/2addr v0, v13

    .line 462
    :cond_43
    nop

    .line 48
    .end local v9    # "$i$a$-forEachIndexed-PermissionService$calculatePermissionTreeFootprint$1$1":I
    .end local v10    # "permission":Lcom/android/server/permission/access/permission/Permission;
    nop

    .line 47
    add-int/lit8 v7, v7, 0x1

    goto :goto_12

    :cond_48
    nop

    .line 50
    .end local v7    # "index$iv":I
    nop

    .line 463
    .end local v5    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v6    # "$i$f$forEachIndexed":I
    nop

    .line 457
    .end local v2    # "$this$calculatePermissionTreeFootprint_u24lambda_u2440":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v3    # "$i$a$-with-PermissionService$calculatePermissionTreeFootprint$1":I
    nop

    .line 464
    return v0
.end method

.method private final dumpAppIdState(Landroid/util/IndentingPrintWriter;ILcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/immutable/IndexedSet;)V
    .registers 50
    .param p1, "$this$dumpAppIdState"    # Landroid/util/IndentingPrintWriter;
    .param p2, "appId"    # I
    .param p3, "state"    # Lcom/android/server/permission/access/AccessState;
    .param p4, "packageNames"    # Lcom/android/server/permission/access/immutable/IndexedSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/IndentingPrintWriter;",
            "I",
            "Lcom/android/server/permission/access/AccessState;",
            "Lcom/android/server/permission/access/immutable/IndexedSet<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2154
    move/from16 v0, p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "App ID: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2155
    move-object/from16 v1, p1

    .local v1, "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    move-object/from16 v3, p0

    .local v3, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/4 v4, 0x0

    .line 2219
    .local v4, "$i$f$withIndent":I
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2220
    move-object v5, v1

    .local v5, "$this$dumpAppIdState_u24lambda_u24168":Landroid/util/IndentingPrintWriter;
    const/4 v6, 0x0

    .line 2156
    .local v6, "$i$a$-withIndent-PermissionService$dumpAppIdState$1":I
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/permission/access/AccessState;->getUserStates()Lcom/android/server/permission/access/immutable/IntReferenceMap;

    move-result-object v7

    .local v7, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    const/4 v8, 0x0

    .line 44
    .local v8, "$i$f$forEachIndexed":I
    const/4 v9, 0x0

    .local v9, "index$iv":I
    invoke-virtual {v7}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->getSize()I

    move-result v10

    :goto_2c
    if-ge v9, v10, :cond_37e

    .line 45
    invoke-virtual {v7, v9}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->keyAt(I)I

    move-result v11

    .local v11, "userId":I
    invoke-virtual {v7, v9}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->valueAt(I)Lcom/android/server/permission/access/immutable/Immutable;

    move-result-object v12

    check-cast v12, Lcom/android/server/permission/access/UserState;

    .local v12, "userState":Lcom/android/server/permission/access/UserState;
    const/4 v13, 0x0

    .line 2157
    .local v13, "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "User: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v14}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2158
    move-object v14, v5

    .local v14, "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    move-object/from16 v15, p0

    .local v15, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/16 v16, 0x0

    .line 2219
    .local v16, "$i$f$withIndent":I
    invoke-virtual {v14}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2220
    move-object/from16 v17, v14

    .local v17, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    const/16 v18, 0x0

    .line 2159
    .local v18, "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1":I
    const-string v2, "Permissions:"

    move-object/from16 v19, v3

    move-object/from16 v3, v17

    .end local v17    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    .local v3, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    .local v19, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    invoke-virtual {v3, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2160
    move-object v2, v3

    .local v2, "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    move-object/from16 v17, p0

    .local v17, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/16 v20, 0x0

    .line 2219
    .local v20, "$i$f$withIndent":I
    invoke-virtual {v2}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2220
    move-object/from16 v21, v2

    .local v21, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    const/16 v22, 0x0

    .line 2161
    .local v22, "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$1":I
    move/from16 v23, v4

    .end local v4    # "$i$f$withIndent":I
    .local v23, "$i$f$withIndent":I
    invoke-virtual {v12}, Lcom/android/server/permission/access/UserState;->getAppIdPermissionFlags()Lcom/android/server/permission/access/immutable/IntReferenceMap;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->get(I)Lcom/android/server/permission/access/immutable/Immutable;

    move-result-object v4

    check-cast v4, Lcom/android/server/permission/access/immutable/IndexedMap;

    move-object/from16 v24, v5

    .end local v5    # "$this$dumpAppIdState_u24lambda_u24168":Landroid/util/IndentingPrintWriter;
    .local v24, "$this$dumpAppIdState_u24lambda_u24168":Landroid/util/IndentingPrintWriter;
    const-string v5, ", flags="

    move/from16 v25, v6

    .end local v6    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1":I
    .local v25, "$i$a$-withIndent-PermissionService$dumpAppIdState$1":I
    const-string v6, ": granted="

    if-eqz v4, :cond_f6

    .local v4, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/16 v26, 0x0

    .line 47
    .local v26, "$i$f$forEachIndexed":I
    const/16 v27, 0x0

    move-object/from16 v28, v7

    .end local v7    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    .local v27, "index$iv":I
    .local v28, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    invoke-virtual {v4}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v7

    move/from16 v29, v8

    move/from16 v8, v27

    .end local v27    # "index$iv":I
    .local v8, "index$iv":I
    .local v29, "$i$f$forEachIndexed":I
    :goto_92
    if-ge v8, v7, :cond_ec

    .line 48
    invoke-virtual {v4, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v27

    invoke-virtual {v4, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v30

    check-cast v30, Ljava/lang/Number;

    move-object/from16 v31, v4

    .end local v4    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v31, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-virtual/range {v30 .. v30}, Ljava/lang/Number;->intValue()I

    move-result v4

    .local v4, "flags":I
    check-cast v27, Ljava/lang/String;

    .local v27, "permissionName":Ljava/lang/String;
    move-object/from16 v30, v27

    .end local v27    # "permissionName":Ljava/lang/String;
    .local v30, "permissionName":Ljava/lang/String;
    const/16 v27, 0x0

    .line 2165
    .local v27, "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$1$1":I
    move/from16 v32, v7

    sget-object v7, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v7, v4}, Lcom/android/server/permission/access/permission/PermissionFlags;->isPermissionGranted(I)Z

    move-result v7

    .line 2166
    .local v7, "isGranted":Z
    nop

    .line 2167
    nop

    .line 2168
    move/from16 v33, v10

    sget-object v10, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v10, v4}, Lcom/android/server/permission/access/permission/PermissionFlags;->toString(I)Ljava/lang/String;

    move-result-object v10

    move/from16 v34, v4

    .end local v4    # "flags":I
    .local v34, "flags":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v35, v11

    move-object/from16 v11, v30

    .end local v30    # "permissionName":Ljava/lang/String;
    .local v11, "permissionName":Ljava/lang/String;
    .local v35, "userId":I
    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2166
    move-object/from16 v10, v21

    .end local v21    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    .local v10, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    invoke-virtual {v10, v4}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2170
    nop

    .line 48
    .end local v7    # "isGranted":Z
    .end local v11    # "permissionName":Ljava/lang/String;
    .end local v27    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$1$1":I
    .end local v34    # "flags":I
    nop

    .line 47
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v4, v31

    move/from16 v7, v32

    move/from16 v10, v33

    move/from16 v11, v35

    goto :goto_92

    .end local v10    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    .end local v31    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v35    # "userId":I
    .local v4, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v11, "userId":I
    .restart local v21    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    :cond_ec
    move-object/from16 v31, v4

    move/from16 v33, v10

    move/from16 v35, v11

    move-object/from16 v10, v21

    .line 50
    .end local v4    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v8    # "index$iv":I
    .end local v11    # "userId":I
    .end local v21    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    .restart local v10    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    .restart local v31    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v35    # "userId":I
    nop

    .end local v26    # "$i$f$forEachIndexed":I
    .end local v31    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    goto :goto_100

    .line 2161
    .end local v10    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    .end local v28    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    .end local v29    # "$i$f$forEachIndexed":I
    .end local v35    # "userId":I
    .local v7, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    .local v8, "$i$f$forEachIndexed":I
    .restart local v11    # "userId":I
    .restart local v21    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    :cond_f6
    move-object/from16 v28, v7

    move/from16 v29, v8

    move/from16 v33, v10

    move/from16 v35, v11

    move-object/from16 v10, v21

    .line 2171
    .end local v7    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    .end local v8    # "$i$f$forEachIndexed":I
    .end local v11    # "userId":I
    .end local v21    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    .restart local v10    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    .restart local v28    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    .restart local v29    # "$i$f$forEachIndexed":I
    .restart local v35    # "userId":I
    :goto_100
    nop

    .line 2220
    .end local v10    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24156":Landroid/util/IndentingPrintWriter;
    .end local v22    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$1":I
    nop

    .line 2221
    invoke-virtual {v2}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2222
    nop

    .line 2173
    .end local v2    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    .end local v17    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v20    # "$i$f$withIndent":I
    invoke-virtual {v12}, Lcom/android/server/permission/access/UserState;->getAppIdDevicePermissionFlags()Lcom/android/server/permission/access/immutable/IntReferenceMap;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->get(I)Lcom/android/server/permission/access/immutable/Immutable;

    move-result-object v2

    check-cast v2, Lcom/android/server/permission/access/immutable/IndexedReferenceMap;

    if-eqz v2, :cond_1e6

    .local v2, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    const/4 v4, 0x0

    .line 44
    .local v4, "$i$f$forEachIndexed":I
    const/4 v7, 0x0

    .local v7, "index$iv":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/immutable/IndexedReferenceMap;->getSize()I

    move-result v8

    :goto_118
    if-ge v7, v8, :cond_1de

    .line 45
    invoke-virtual {v2, v7}, Lcom/android/server/permission/access/immutable/IndexedReferenceMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v2, v7}, Lcom/android/server/permission/access/immutable/IndexedReferenceMap;->valueAt(I)Lcom/android/server/permission/access/immutable/Immutable;

    move-result-object v11

    check-cast v11, Lcom/android/server/permission/access/immutable/IndexedMap;

    .local v11, "devicePermissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    check-cast v10, Ljava/lang/String;

    .local v10, "deviceId":Ljava/lang/String;
    const/16 v17, 0x0

    .line 2177
    .local v17, "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$2":I
    move-object/from16 v20, v2

    .end local v2    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    .local v20, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v4

    .end local v4    # "$i$f$forEachIndexed":I
    .local v21, "$i$f$forEachIndexed":I
    const-string v4, "Permissions (Device "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "):"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2178
    move-object v2, v3

    .local v2, "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    move-object/from16 v4, p0

    .local v4, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/16 v22, 0x0

    .line 2219
    .local v22, "$i$f$withIndent":I
    invoke-virtual {v2}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2220
    move-object/from16 v26, v2

    .local v26, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24159_u24lambda_u24158":Landroid/util/IndentingPrintWriter;
    const/16 v27, 0x0

    .line 2179
    .local v27, "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$2$1":I
    move-object/from16 v30, v11

    .local v30, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/16 v31, 0x0

    .line 47
    .local v31, "$i$f$forEachIndexed":I
    const/16 v32, 0x0

    move-object/from16 v34, v4

    .end local v4    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .local v32, "index$iv":I
    .local v34, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    invoke-virtual/range {v30 .. v30}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v4

    move/from16 v36, v8

    move/from16 v8, v32

    .end local v32    # "index$iv":I
    .local v8, "index$iv":I
    :goto_161
    if-ge v8, v4, :cond_1bf

    .line 48
    move/from16 v32, v4

    move-object/from16 v4, v30

    .end local v30    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v4, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-virtual {v4, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v30

    invoke-virtual {v4, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v37

    check-cast v37, Ljava/lang/Number;

    move-object/from16 v38, v4

    .end local v4    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v38, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-virtual/range {v37 .. v37}, Ljava/lang/Number;->intValue()I

    move-result v4

    move-object/from16 v37, v10

    .end local v10    # "deviceId":Ljava/lang/String;
    .local v4, "flags":I
    .local v37, "deviceId":Ljava/lang/String;
    move-object/from16 v10, v30

    check-cast v10, Ljava/lang/String;

    .local v10, "permissionName":Ljava/lang/String;
    const/16 v30, 0x0

    .line 2180
    .local v30, "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$2$1$1":I
    move-object/from16 v39, v11

    .end local v11    # "devicePermissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v39, "devicePermissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    sget-object v11, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v11, v4}, Lcom/android/server/permission/access/permission/PermissionFlags;->isPermissionGranted(I)Z

    move-result v11

    .line 2181
    .local v11, "isGranted":Z
    nop

    .line 2182
    nop

    .line 2183
    move/from16 v40, v13

    .end local v13    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    .local v40, "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    sget-object v13, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v13, v4}, Lcom/android/server/permission/access/permission/PermissionFlags;->toString(I)Ljava/lang/String;

    move-result-object v13

    move/from16 v41, v4

    .end local v4    # "flags":I
    .local v41, "flags":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2181
    move-object/from16 v13, v26

    .end local v26    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24159_u24lambda_u24158":Landroid/util/IndentingPrintWriter;
    .local v13, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24159_u24lambda_u24158":Landroid/util/IndentingPrintWriter;
    invoke-virtual {v13, v4}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2185
    nop

    .line 48
    .end local v10    # "permissionName":Ljava/lang/String;
    .end local v11    # "isGranted":Z
    .end local v30    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$2$1$1":I
    .end local v41    # "flags":I
    nop

    .line 47
    add-int/lit8 v8, v8, 0x1

    move/from16 v4, v32

    move-object/from16 v10, v37

    move-object/from16 v30, v38

    move-object/from16 v11, v39

    move/from16 v13, v40

    goto :goto_161

    .end local v37    # "deviceId":Ljava/lang/String;
    .end local v38    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v39    # "devicePermissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v40    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    .local v10, "deviceId":Ljava/lang/String;
    .local v11, "devicePermissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v13, "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    .restart local v26    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24159_u24lambda_u24158":Landroid/util/IndentingPrintWriter;
    .local v30, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    :cond_1bf
    move-object/from16 v37, v10

    move-object/from16 v39, v11

    move/from16 v40, v13

    move-object/from16 v13, v26

    move-object/from16 v38, v30

    .line 50
    .end local v8    # "index$iv":I
    .end local v10    # "deviceId":Ljava/lang/String;
    .end local v11    # "devicePermissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v26    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24159_u24lambda_u24158":Landroid/util/IndentingPrintWriter;
    .end local v30    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v13, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24159_u24lambda_u24158":Landroid/util/IndentingPrintWriter;
    .restart local v37    # "deviceId":Ljava/lang/String;
    .restart local v38    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v39    # "devicePermissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v40    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    nop

    .line 2186
    .end local v31    # "$i$f$forEachIndexed":I
    .end local v38    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    nop

    .line 2220
    .end local v13    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24159_u24lambda_u24158":Landroid/util/IndentingPrintWriter;
    .end local v27    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$2$1":I
    nop

    .line 2221
    invoke-virtual {v2}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2222
    nop

    .line 2187
    .end local v2    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    .end local v22    # "$i$f$withIndent":I
    .end local v34    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    nop

    .line 45
    .end local v17    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$2":I
    .end local v37    # "deviceId":Ljava/lang/String;
    .end local v39    # "devicePermissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    nop

    .line 44
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v2, v20

    move/from16 v4, v21

    move/from16 v8, v36

    move/from16 v13, v40

    goto/16 :goto_118

    .end local v20    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    .end local v21    # "$i$f$forEachIndexed":I
    .end local v40    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    .local v2, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    .local v4, "$i$f$forEachIndexed":I
    .local v13, "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    :cond_1de
    move-object/from16 v20, v2

    move/from16 v21, v4

    move/from16 v40, v13

    .line 47
    .end local v2    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    .end local v4    # "$i$f$forEachIndexed":I
    .end local v7    # "index$iv":I
    .end local v13    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    .restart local v20    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    .restart local v21    # "$i$f$forEachIndexed":I
    .restart local v40    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    nop

    .end local v20    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    .end local v21    # "$i$f$forEachIndexed":I
    goto :goto_1e8

    .line 2173
    .end local v40    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    .restart local v13    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    :cond_1e6
    move/from16 v40, v13

    .line 2189
    .end local v13    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    .restart local v40    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    :goto_1e8
    const-string v2, "App ops:"

    invoke-virtual {v3, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2190
    move-object v4, v3

    .local v4, "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    move-object/from16 v5, p0

    .local v5, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/4 v6, 0x0

    .line 2219
    .local v6, "$i$f$withIndent":I
    invoke-virtual {v4}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2220
    move-object v7, v4

    .local v7, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24161":Landroid/util/IndentingPrintWriter;
    const/4 v8, 0x0

    .line 2191
    .local v8, "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$3":I
    invoke-virtual {v12}, Lcom/android/server/permission/access/UserState;->getAppIdAppOpModes()Lcom/android/server/permission/access/immutable/IntReferenceMap;

    move-result-object v10

    invoke-virtual {v10, v0}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->get(I)Lcom/android/server/permission/access/immutable/Immutable;

    move-result-object v10

    check-cast v10, Lcom/android/server/permission/access/immutable/IndexedMap;

    const-string v11, ": mode="

    if-eqz v10, :cond_257

    .local v10, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v13, 0x0

    .line 47
    .local v13, "$i$f$forEachIndexed":I
    const/16 v17, 0x0

    .local v17, "index$iv":I
    invoke-virtual {v10}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v0

    move-object/from16 v20, v5

    move/from16 v5, v17

    .end local v17    # "index$iv":I
    .local v5, "index$iv":I
    .local v20, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    :goto_20f
    if-ge v5, v0, :cond_251

    .line 48
    invoke-virtual {v10, v5}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v17

    invoke-virtual {v10, v5}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/Number;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->intValue()I

    move-result v21

    .local v21, "appOpMode":I
    check-cast v17, Ljava/lang/String;

    .local v17, "appOpName":Ljava/lang/String;
    move-object/from16 v22, v17

    .end local v17    # "appOpName":Ljava/lang/String;
    .local v22, "appOpName":Ljava/lang/String;
    const/16 v17, 0x0

    .line 2193
    .local v17, "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$3$1":I
    move/from16 v26, v0

    invoke-static/range {v21 .. v21}, Landroid/app/AppOpsManager;->modeToName(I)Ljava/lang/String;

    move-result-object v0

    move/from16 v27, v6

    .end local v6    # "$i$f$withIndent":I
    .local v27, "$i$f$withIndent":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v30, v8

    move-object/from16 v8, v22

    .end local v22    # "appOpName":Ljava/lang/String;
    .local v8, "appOpName":Ljava/lang/String;
    .local v30, "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$3":I
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2194
    nop

    .line 48
    .end local v8    # "appOpName":Ljava/lang/String;
    .end local v17    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$3$1":I
    .end local v21    # "appOpMode":I
    nop

    .line 47
    add-int/lit8 v5, v5, 0x1

    move/from16 v0, v26

    move/from16 v6, v27

    move/from16 v8, v30

    goto :goto_20f

    .end local v27    # "$i$f$withIndent":I
    .end local v30    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$3":I
    .restart local v6    # "$i$f$withIndent":I
    .local v8, "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$3":I
    :cond_251
    move/from16 v27, v6

    move/from16 v30, v8

    .line 50
    .end local v5    # "index$iv":I
    .end local v6    # "$i$f$withIndent":I
    .end local v8    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$3":I
    .restart local v27    # "$i$f$withIndent":I
    .restart local v30    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$3":I
    nop

    .end local v10    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v13    # "$i$f$forEachIndexed":I
    goto :goto_25d

    .line 2191
    .end local v20    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v27    # "$i$f$withIndent":I
    .end local v30    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$3":I
    .local v5, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local v6    # "$i$f$withIndent":I
    .restart local v8    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$3":I
    :cond_257
    move-object/from16 v20, v5

    move/from16 v27, v6

    move/from16 v30, v8

    .line 2195
    .end local v5    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v6    # "$i$f$withIndent":I
    .end local v8    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$3":I
    .restart local v20    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local v27    # "$i$f$withIndent":I
    .restart local v30    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$3":I
    :goto_25d
    nop

    .line 2220
    .end local v7    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24161":Landroid/util/IndentingPrintWriter;
    .end local v30    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$3":I
    nop

    .line 2221
    invoke-virtual {v4}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2222
    nop

    .line 2197
    .end local v4    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    .end local v20    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v27    # "$i$f$withIndent":I
    if-eqz p4, :cond_35e

    move-object/from16 v0, p4

    .local v0, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedSet;
    const/4 v4, 0x0

    .line 44
    .local v4, "$i$f$forEachIndexed":I
    const/4 v5, 0x0

    .local v5, "index$iv":I
    invoke-virtual {v0}, Lcom/android/server/permission/access/immutable/IndexedSet;->getSize()I

    move-result v6

    :goto_26d
    if-ge v5, v6, :cond_356

    .line 45
    invoke-virtual {v0, v5}, Lcom/android/server/permission/access/immutable/IndexedSet;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .local v7, "packageName":Ljava/lang/String;
    const/4 v8, 0x0

    .line 2198
    .local v8, "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$4":I
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Package: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2199
    move-object v10, v3

    .local v10, "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    move-object/from16 v13, p0

    .local v13, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/16 v17, 0x0

    .line 2219
    .local v17, "$i$f$withIndent":I
    invoke-virtual {v10}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2220
    move-object/from16 v20, v10

    .local v20, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164":Landroid/util/IndentingPrintWriter;
    const/16 v21, 0x0

    .line 2200
    .local v21, "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$4$1":I
    move-object/from16 v22, v0

    .end local v0    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedSet;
    .local v22, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedSet;
    invoke-virtual {v12}, Lcom/android/server/permission/access/UserState;->getPackageVersions()Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v26, v3

    .end local v3    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    .local v26, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v27, v4

    .end local v4    # "$i$f$forEachIndexed":I
    .local v27, "$i$f$forEachIndexed":I
    const-string/jumbo v4, "version="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, v20

    .end local v20    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164":Landroid/util/IndentingPrintWriter;
    .local v3, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164":Landroid/util/IndentingPrintWriter;
    invoke-virtual {v3, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2201
    invoke-virtual {v3, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2202
    move-object v0, v3

    .local v0, "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    move-object/from16 v4, p0

    .local v4, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/16 v20, 0x0

    .line 2219
    .local v20, "$i$f$withIndent":I
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2220
    move-object/from16 v30, v0

    .local v30, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164_u24lambda_u24163":Landroid/util/IndentingPrintWriter;
    const/16 v31, 0x0

    .line 2203
    .local v31, "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$4$1$1":I
    move-object/from16 v32, v2

    invoke-virtual {v12}, Lcom/android/server/permission/access/UserState;->getPackageAppOpModes()Lcom/android/server/permission/access/immutable/IndexedReferenceMap;

    move-result-object v2

    invoke-virtual {v2, v7}, Lcom/android/server/permission/access/immutable/IndexedReferenceMap;->get(Ljava/lang/Object;)Lcom/android/server/permission/access/immutable/Immutable;

    move-result-object v2

    check-cast v2, Lcom/android/server/permission/access/immutable/IndexedMap;

    if-eqz v2, :cond_332

    .local v2, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/16 v34, 0x0

    .line 47
    .local v34, "$i$f$forEachIndexed":I
    const/16 v36, 0x0

    move-object/from16 v37, v3

    .end local v3    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164":Landroid/util/IndentingPrintWriter;
    .local v36, "index$iv":I
    .local v37, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164":Landroid/util/IndentingPrintWriter;
    invoke-virtual {v2}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v3

    move-object/from16 v38, v4

    move/from16 v4, v36

    .end local v36    # "index$iv":I
    .local v4, "index$iv":I
    .local v38, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    :goto_2e6
    if-ge v4, v3, :cond_32a

    .line 48
    invoke-virtual {v2, v4}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v36

    invoke-virtual {v2, v4}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v39

    check-cast v39, Ljava/lang/Number;

    invoke-virtual/range {v39 .. v39}, Ljava/lang/Number;->intValue()I

    move-result v39

    move-object/from16 v41, v2

    .end local v2    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v39, "appOpMode":I
    .local v41, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    move-object/from16 v2, v36

    check-cast v2, Ljava/lang/String;

    .local v2, "appOpName":Ljava/lang/String;
    const/16 v36, 0x0

    .line 2207
    .local v36, "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$4$1$1$1":I
    move/from16 v42, v3

    invoke-static/range {v39 .. v39}, Landroid/app/AppOpsManager;->modeToName(I)Ljava/lang/String;

    move-result-object v3

    .line 2208
    .local v3, "modeName":Ljava/lang/String;
    move/from16 v43, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v44, v2

    move-object/from16 v2, v30

    .end local v30    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164_u24lambda_u24163":Landroid/util/IndentingPrintWriter;
    .local v2, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164_u24lambda_u24163":Landroid/util/IndentingPrintWriter;
    .local v44, "appOpName":Ljava/lang/String;
    invoke-virtual {v2, v6}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2209
    nop

    .line 48
    .end local v3    # "modeName":Ljava/lang/String;
    .end local v36    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$4$1$1$1":I
    .end local v39    # "appOpMode":I
    .end local v44    # "appOpName":Ljava/lang/String;
    nop

    .line 47
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v2, v41

    move/from16 v3, v42

    move/from16 v6, v43

    goto :goto_2e6

    .end local v41    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v2, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v30    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164_u24lambda_u24163":Landroid/util/IndentingPrintWriter;
    :cond_32a
    move-object/from16 v41, v2

    move/from16 v43, v6

    move-object/from16 v2, v30

    .line 50
    .end local v4    # "index$iv":I
    .end local v30    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164_u24lambda_u24163":Landroid/util/IndentingPrintWriter;
    .local v2, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164_u24lambda_u24163":Landroid/util/IndentingPrintWriter;
    .restart local v41    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    nop

    .end local v34    # "$i$f$forEachIndexed":I
    .end local v41    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    goto :goto_33a

    .line 2203
    .end local v2    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164_u24lambda_u24163":Landroid/util/IndentingPrintWriter;
    .end local v37    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164":Landroid/util/IndentingPrintWriter;
    .end local v38    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .local v3, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164":Landroid/util/IndentingPrintWriter;
    .local v4, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local v30    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164_u24lambda_u24163":Landroid/util/IndentingPrintWriter;
    :cond_332
    move-object/from16 v37, v3

    move-object/from16 v38, v4

    move/from16 v43, v6

    move-object/from16 v2, v30

    .line 2210
    .end local v3    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164":Landroid/util/IndentingPrintWriter;
    .end local v4    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v30    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164_u24lambda_u24163":Landroid/util/IndentingPrintWriter;
    .restart local v2    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164_u24lambda_u24163":Landroid/util/IndentingPrintWriter;
    .restart local v37    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164":Landroid/util/IndentingPrintWriter;
    .restart local v38    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    :goto_33a
    nop

    .line 2220
    .end local v2    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164_u24lambda_u24163":Landroid/util/IndentingPrintWriter;
    .end local v31    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$4$1$1":I
    nop

    .line 2221
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2222
    nop

    .line 2211
    .end local v0    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    .end local v20    # "$i$f$withIndent":I
    .end local v38    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    nop

    .line 2220
    .end local v21    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1$4$1":I
    .end local v37    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166_u24lambda_u24165_u24lambda_u24164":Landroid/util/IndentingPrintWriter;
    nop

    .line 2221
    invoke-virtual {v10}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2222
    nop

    .line 2212
    .end local v10    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    .end local v13    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v17    # "$i$f$withIndent":I
    nop

    .line 45
    .end local v7    # "packageName":Ljava/lang/String;
    .end local v8    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1$1$4":I
    nop

    .line 44
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, v22

    move-object/from16 v3, v26

    move/from16 v4, v27

    move-object/from16 v2, v32

    move/from16 v6, v43

    goto/16 :goto_26d

    .end local v22    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedSet;
    .end local v26    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    .end local v27    # "$i$f$forEachIndexed":I
    .local v0, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedSet;
    .local v3, "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    .local v4, "$i$f$forEachIndexed":I
    :cond_356
    move-object/from16 v22, v0

    move-object/from16 v26, v3

    move/from16 v27, v4

    .line 47
    .end local v0    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedSet;
    .end local v3    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    .end local v4    # "$i$f$forEachIndexed":I
    .end local v5    # "index$iv":I
    .restart local v22    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedSet;
    .restart local v26    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    .restart local v27    # "$i$f$forEachIndexed":I
    nop

    .end local v22    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedSet;
    .end local v27    # "$i$f$forEachIndexed":I
    goto :goto_360

    .line 2197
    .end local v26    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    .restart local v3    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    :cond_35e
    move-object/from16 v26, v3

    .line 2213
    .end local v3    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    .restart local v26    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    :goto_360
    nop

    .line 2220
    .end local v18    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1$1$1":I
    .end local v26    # "$this$dumpAppIdState_u24lambda_u24168_u24lambda_u24167_u24lambda_u24166":Landroid/util/IndentingPrintWriter;
    nop

    .line 2221
    invoke-virtual {v14}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2222
    nop

    .line 2214
    .end local v14    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    .end local v15    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v16    # "$i$f$withIndent":I
    nop

    .line 45
    .end local v12    # "userState":Lcom/android/server/permission/access/UserState;
    .end local v35    # "userId":I
    .end local v40    # "$i$a$-forEachIndexed-PermissionService$dumpAppIdState$1$1":I
    nop

    .line 44
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v2, p1

    move/from16 v0, p2

    move-object/from16 v3, v19

    move/from16 v4, v23

    move-object/from16 v5, v24

    move/from16 v6, v25

    move-object/from16 v7, v28

    move/from16 v8, v29

    move/from16 v10, v33

    goto/16 :goto_2c

    .end local v19    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v23    # "$i$f$withIndent":I
    .end local v24    # "$this$dumpAppIdState_u24lambda_u24168":Landroid/util/IndentingPrintWriter;
    .end local v25    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1":I
    .end local v28    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    .end local v29    # "$i$f$forEachIndexed":I
    .local v3, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .local v4, "$i$f$withIndent":I
    .local v5, "$this$dumpAppIdState_u24lambda_u24168":Landroid/util/IndentingPrintWriter;
    .local v6, "$i$a$-withIndent-PermissionService$dumpAppIdState$1":I
    .local v7, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    .local v8, "$i$f$forEachIndexed":I
    :cond_37e
    nop

    .line 47
    .end local v9    # "index$iv":I
    nop

    .line 2215
    .end local v7    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    .end local v8    # "$i$f$forEachIndexed":I
    nop

    .line 2220
    .end local v5    # "$this$dumpAppIdState_u24lambda_u24168":Landroid/util/IndentingPrintWriter;
    .end local v6    # "$i$a$-withIndent-PermissionService$dumpAppIdState$1":I
    nop

    .line 2221
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2222
    nop

    .line 2216
    .end local v1    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    .end local v3    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v4    # "$i$f$withIndent":I
    return-void
.end method

.method private final dumpSystemState(Landroid/util/IndentingPrintWriter;Lcom/android/server/permission/access/AccessState;)V
    .registers 24
    .param p1, "$this$dumpSystemState"    # Landroid/util/IndentingPrintWriter;
    .param p2, "state"    # Lcom/android/server/permission/access/AccessState;

    .line 2114
    move-object/from16 v0, p1

    const-string v1, "Permissions:"

    invoke-virtual {v0, v1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2115
    move-object/from16 v1, p1

    .local v1, "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    move-object/from16 v2, p0

    .local v2, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/4 v3, 0x0

    .line 2219
    .local v3, "$i$f$withIndent":I
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2220
    move-object v4, v1

    .local v4, "$this$dumpSystemState_u24lambda_u24150":Landroid/util/IndentingPrintWriter;
    const/4 v5, 0x0

    .line 2116
    .local v5, "$i$a$-withIndent-PermissionService$dumpSystemState$1":I
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/permission/access/AccessState;->getSystemState()Lcom/android/server/permission/access/SystemState;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/permission/access/SystemState;->getPermissions()Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v6

    .local v6, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v7, 0x0

    .line 47
    .local v7, "$i$f$forEachIndexed":I
    const/4 v8, 0x0

    .local v8, "index$iv":I
    invoke-virtual {v6}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v9

    :goto_1f
    const-string v10, ", appId="

    if-ge v8, v9, :cond_cc

    .line 48
    invoke-virtual {v6, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v6, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/permission/access/permission/Permission;

    .local v12, "permission":Lcom/android/server/permission/access/permission/Permission;
    check-cast v11, Ljava/lang/String;

    const/4 v11, 0x0

    .line 2117
    .local v11, "$i$a$-forEachIndexed-PermissionService$dumpSystemState$1$1":I
    move-object v13, v12

    .local v13, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v14, 0x0

    .line 45
    .local v14, "$i$f$getProtectionLevel":I
    invoke-virtual {v13}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v15

    iget v13, v15, Landroid/content/pm/PermissionInfo;->protectionLevel:I

    .line 2117
    .end local v13    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v14    # "$i$f$getProtectionLevel":I
    invoke-static {v13}, Landroid/content/pm/PermissionInfo;->protectionToString(I)Ljava/lang/String;

    move-result-object v13

    .line 2118
    .local v13, "protectionLevel":Ljava/lang/String;
    nop

    .line 2119
    move-object v14, v12

    .local v14, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v15, 0x0

    .line 33
    .local v15, "$i$f$getName":I
    move-object/from16 v16, v2

    .end local v2    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .local v16, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    invoke-virtual {v14}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    .line 2120
    .end local v14    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v15    # "$i$f$getName":I
    sget-object v14, Lcom/android/server/permission/access/permission/Permission;->Companion:Lcom/android/server/permission/access/permission/Permission$Companion;

    invoke-virtual {v12}, Lcom/android/server/permission/access/permission/Permission;->getType()I

    move-result v15

    invoke-virtual {v14, v15}, Lcom/android/server/permission/access/permission/Permission$Companion;->typeToString(I)Ljava/lang/String;

    move-result-object v14

    .line 2121
    move-object v15, v12

    .local v15, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/16 v17, 0x0

    .line 36
    .local v17, "$i$f$getPackageName":I
    move/from16 v18, v3

    .end local v3    # "$i$f$withIndent":I
    .local v18, "$i$f$withIndent":I
    invoke-virtual {v15}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/PermissionInfo;->packageName:Ljava/lang/String;

    .line 2122
    .end local v15    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v17    # "$i$f$getPackageName":I
    invoke-virtual {v12}, Lcom/android/server/permission/access/permission/Permission;->getAppId()I

    move-result v15

    .line 2123
    invoke-virtual {v12}, Lcom/android/server/permission/access/permission/Permission;->getGids()[I

    move-result-object v17

    move/from16 v19, v5

    .end local v5    # "$i$a$-withIndent-PermissionService$dumpSystemState$1":I
    .local v19, "$i$a$-withIndent-PermissionService$dumpSystemState$1":I
    invoke-static/range {v17 .. v17}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v17, v6

    .end local v6    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v17, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const-string/jumbo v6, "toString(...)"

    invoke-static {v5, v6}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2124
    nop

    .line 2125
    invoke-virtual {v12}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/PermissionInfo;->flags:I

    invoke-static {v6}, Landroid/content/pm/PermissionInfo;->flagsToString(I)Ljava/lang/String;

    move-result-object v6

    move/from16 v20, v7

    .end local v7    # "$i$f$forEachIndexed":I
    .local v20, "$i$f$forEachIndexed":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": type="

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", packageName="

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", gids="

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", protectionLevel=["

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "], flags="

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2118
    invoke-virtual {v4, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2127
    nop

    .line 48
    .end local v11    # "$i$a$-forEachIndexed-PermissionService$dumpSystemState$1$1":I
    .end local v12    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local v13    # "protectionLevel":Ljava/lang/String;
    nop

    .line 47
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, v16

    move-object/from16 v6, v17

    move/from16 v3, v18

    move/from16 v5, v19

    move/from16 v7, v20

    goto/16 :goto_1f

    .end local v16    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v18    # "$i$f$withIndent":I
    .end local v19    # "$i$a$-withIndent-PermissionService$dumpSystemState$1":I
    .end local v20    # "$i$f$forEachIndexed":I
    .restart local v2    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local v3    # "$i$f$withIndent":I
    .restart local v5    # "$i$a$-withIndent-PermissionService$dumpSystemState$1":I
    .restart local v6    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v7    # "$i$f$forEachIndexed":I
    :cond_cc
    move-object/from16 v16, v2

    move/from16 v18, v3

    move/from16 v19, v5

    move-object/from16 v17, v6

    move/from16 v20, v7

    .line 50
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v3    # "$i$f$withIndent":I
    .end local v5    # "$i$a$-withIndent-PermissionService$dumpSystemState$1":I
    .end local v6    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v7    # "$i$f$forEachIndexed":I
    .end local v8    # "index$iv":I
    .restart local v16    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v18    # "$i$f$withIndent":I
    .restart local v19    # "$i$a$-withIndent-PermissionService$dumpSystemState$1":I
    .restart local v20    # "$i$f$forEachIndexed":I
    nop

    .line 2128
    .end local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v20    # "$i$f$forEachIndexed":I
    nop

    .line 2220
    .end local v4    # "$this$dumpSystemState_u24lambda_u24150":Landroid/util/IndentingPrintWriter;
    .end local v19    # "$i$a$-withIndent-PermissionService$dumpSystemState$1":I
    nop

    .line 2221
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2222
    nop

    .line 2130
    .end local v1    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    .end local v16    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v18    # "$i$f$withIndent":I
    const-string v1, "Permission groups:"

    invoke-virtual {v0, v1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2131
    move-object/from16 v1, p1

    .restart local v1    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    move-object/from16 v2, p0

    .restart local v2    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/4 v3, 0x0

    .line 2219
    .restart local v3    # "$i$f$withIndent":I
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2220
    move-object v4, v1

    .local v4, "$this$dumpSystemState_u24lambda_u24152":Landroid/util/IndentingPrintWriter;
    const/4 v5, 0x0

    .line 2132
    .local v5, "$i$a$-withIndent-PermissionService$dumpSystemState$2":I
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/permission/access/AccessState;->getSystemState()Lcom/android/server/permission/access/SystemState;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/permission/access/SystemState;->getPermissionGroups()Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v6

    .restart local v6    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v7, 0x0

    .line 47
    .restart local v7    # "$i$f$forEachIndexed":I
    const/4 v8, 0x0

    .restart local v8    # "index$iv":I
    invoke-virtual {v6}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v9

    :goto_fa
    const-string v11, ": packageName="

    if-ge v8, v9, :cond_12d

    .line 48
    invoke-virtual {v6, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v6, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/content/pm/PermissionGroupInfo;

    .local v13, "permissionGroup":Landroid/content/pm/PermissionGroupInfo;
    check-cast v12, Ljava/lang/String;

    const/4 v12, 0x0

    .line 2133
    .local v12, "$i$a$-forEachIndexed-PermissionService$dumpSystemState$2$1":I
    iget-object v14, v13, Landroid/content/pm/PermissionGroupInfo;->name:Ljava/lang/String;

    iget-object v15, v13, Landroid/content/pm/PermissionGroupInfo;->packageName:Ljava/lang/String;

    move-object/from16 v16, v2

    .end local v2    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local v16    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2134
    nop

    .line 48
    .end local v12    # "$i$a$-forEachIndexed-PermissionService$dumpSystemState$2$1":I
    .end local v13    # "permissionGroup":Landroid/content/pm/PermissionGroupInfo;
    nop

    .line 47
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, v16

    goto :goto_fa

    .end local v16    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local v2    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    :cond_12d
    move-object/from16 v16, v2

    .line 50
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v8    # "index$iv":I
    .restart local v16    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    nop

    .line 2135
    .end local v6    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v7    # "$i$f$forEachIndexed":I
    nop

    .line 2220
    .end local v4    # "$this$dumpSystemState_u24lambda_u24152":Landroid/util/IndentingPrintWriter;
    .end local v5    # "$i$a$-withIndent-PermissionService$dumpSystemState$2":I
    nop

    .line 2221
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2222
    nop

    .line 2137
    .end local v1    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    .end local v3    # "$i$f$withIndent":I
    .end local v16    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const-string v1, "Permission trees:"

    invoke-virtual {v0, v1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2138
    move-object/from16 v1, p1

    .restart local v1    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    move-object/from16 v2, p0

    .restart local v2    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/4 v3, 0x0

    .line 2219
    .restart local v3    # "$i$f$withIndent":I
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2220
    move-object v4, v1

    .local v4, "$this$dumpSystemState_u24lambda_u24154":Landroid/util/IndentingPrintWriter;
    const/4 v5, 0x0

    .line 2139
    .local v5, "$i$a$-withIndent-PermissionService$dumpSystemState$3":I
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/permission/access/AccessState;->getSystemState()Lcom/android/server/permission/access/SystemState;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/permission/access/SystemState;->getPermissionTrees()Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v6

    .restart local v6    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v7, 0x0

    .line 47
    .restart local v7    # "$i$f$forEachIndexed":I
    const/4 v8, 0x0

    .restart local v8    # "index$iv":I
    invoke-virtual {v6}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v9

    :goto_153
    if-ge v8, v9, :cond_19d

    .line 48
    invoke-virtual {v6, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v6, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/server/permission/access/permission/Permission;

    .local v13, "permissionTree":Lcom/android/server/permission/access/permission/Permission;
    check-cast v12, Ljava/lang/String;

    const/4 v12, 0x0

    .line 2140
    .local v12, "$i$a$-forEachIndexed-PermissionService$dumpSystemState$3$1":I
    nop

    .line 2141
    move-object v14, v13

    .restart local v14    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v15, 0x0

    .line 33
    .local v15, "$i$f$getName":I
    invoke-virtual {v14}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    .line 2142
    .end local v14    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v15    # "$i$f$getName":I
    nop

    .restart local v14    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v15, 0x0

    .line 36
    .local v15, "$i$f$getPackageName":I
    move-object/from16 v16, v2

    .end local v2    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local v16    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    invoke-virtual {v14}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PermissionInfo;->packageName:Ljava/lang/String;

    .line 2143
    .end local v14    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v15    # "$i$f$getPackageName":I
    invoke-virtual {v13}, Lcom/android/server/permission/access/permission/Permission;->getAppId()I

    move-result v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2140
    invoke-virtual {v4, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2145
    nop

    .line 48
    .end local v12    # "$i$a$-forEachIndexed-PermissionService$dumpSystemState$3$1":I
    .end local v13    # "permissionTree":Lcom/android/server/permission/access/permission/Permission;
    nop

    .line 47
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p1

    move-object/from16 v2, v16

    goto :goto_153

    .end local v16    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local v2    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    :cond_19d
    nop

    .line 50
    .end local v8    # "index$iv":I
    nop

    .line 2146
    .end local v6    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v7    # "$i$f$forEachIndexed":I
    nop

    .line 2220
    .end local v4    # "$this$dumpSystemState_u24lambda_u24154":Landroid/util/IndentingPrintWriter;
    .end local v5    # "$i$a$-withIndent-PermissionService$dumpSystemState$3":I
    nop

    .line 2221
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 2222
    nop

    .line 2147
    .end local v1    # "$this$withIndent$iv":Landroid/util/IndentingPrintWriter;
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v3    # "$i$f$withIndent":I
    return-void
.end method

.method private final varargs enforceCallingOrSelfAnyPermission(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 23
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "permissionNames"    # [Ljava/lang/String;

    .line 2619
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .local v1, "$this$any$iv":[Ljava/lang/Object;
    const/4 v2, 0x0

    .line 3402
    .local v2, "$i$f$any":I
    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_8
    if-ge v5, v3, :cond_23

    aget-object v6, v1, v5

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    .local v7, "permissionName":Ljava/lang/String;
    const/4 v8, 0x0

    .line 2620
    .local v8, "$i$a$-any-PermissionService$enforceCallingOrSelfAnyPermission$hasAnyPermission$1":I
    move-object/from16 v9, p0

    iget-object v10, v9, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    invoke-virtual {v10, v7}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v10

    const/4 v11, 0x1

    if-nez v10, :cond_1b

    move v7, v11

    goto :goto_1c

    :cond_1b
    move v7, v4

    .line 3402
    .end local v7    # "permissionName":Ljava/lang/String;
    .end local v8    # "$i$a$-any-PermissionService$enforceCallingOrSelfAnyPermission$hasAnyPermission$1":I
    :goto_1c
    if-eqz v7, :cond_20

    move v4, v11

    goto :goto_25

    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_20
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 3403
    :cond_23
    move-object/from16 v9, p0

    .line 2619
    .end local v1    # "$this$any$iv":[Ljava/lang/Object;
    .end local v2    # "$i$f$any":I
    :goto_25
    nop

    .line 2618
    move v1, v4

    .line 2623
    .local v1, "hasAnyPermission":Z
    if-nez v1, :cond_6f

    .line 2624
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object v3, v2

    .local v3, "$this$enforceCallingOrSelfAnyPermission_u24lambda_u24203":Ljava/lang/StringBuilder;
    const/4 v4, 0x0

    .line 2625
    .local v4, "$i$a$-buildString-PermissionService$enforceCallingOrSelfAnyPermission$exceptionMessage$1":I
    if-eqz v0, :cond_3a

    .line 2626
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2627
    const-string v5, ": "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2629
    :cond_3a
    const-string v5, "Neither user "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2630
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2631
    const-string v5, " nor current process has any of "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2632
    const/16 v18, 0x7c

    const/16 v19, 0x0

    const-string v12, ", "

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v10, p2

    move-object v11, v3

    invoke-static/range {v10 .. v19}, Lcom/android/server/permission/jarjar/kotlin/collections/ArraysKt;->joinTo$default([Ljava/lang/Object;Ljava/lang/Appendable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lcom/android/server/permission/jarjar/kotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/Appendable;

    .line 2633
    nop

    .line 2624
    .end local v3    # "$this$enforceCallingOrSelfAnyPermission_u24lambda_u24203":Ljava/lang/StringBuilder;
    .end local v4    # "$i$a$-buildString-PermissionService$enforceCallingOrSelfAnyPermission$exceptionMessage$1":I
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toString(...)"

    invoke-static {v2, v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2634
    .local v2, "exceptionMessage":Ljava/lang/String;
    new-instance v3, Ljava/lang/SecurityException;

    invoke-direct {v3, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 2636
    .end local v2    # "exceptionMessage":Ljava/lang/String;
    :cond_6f
    return-void
.end method

.method private final enforceCallingOrSelfCrossUserPermission(IZZLjava/lang/String;)V
    .registers 13
    .param p1, "userId"    # I
    .param p2, "enforceFullPermission"    # Z
    .param p3, "enforceShellRestriction"    # Z
    .param p4, "message"    # Ljava/lang/String;

    .line 2559
    if-ltz p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    if-eqz v0, :cond_a4

    .line 2560
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 2561
    .local v0, "callingUid":I
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 2562
    .local v1, "callingUserId":I
    const-string/jumbo v2, "toString(...)"

    const-string v3, ": "

    if-eq p1, v1, :cond_5e

    .line 2564
    if-eqz p2, :cond_1b

    .line 2565
    const-string v4, "android.permission.INTERACT_ACROSS_USERS_FULL"

    goto :goto_1d

    .line 2567
    :cond_1b
    const-string v4, "android.permission.INTERACT_ACROSS_USERS"

    .line 2564
    :goto_1d
    nop

    .line 2563
    nop

    .line 2569
    .local v4, "permissionName":Ljava/lang/String;
    nop

    .line 2570
    iget-object v5, p0, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    invoke-virtual {v5, v4}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_5e

    .line 2573
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object v6, v5

    .local v6, "$this$enforceCallingOrSelfCrossUserPermission_u24lambda_u24200":Ljava/lang/StringBuilder;
    const/4 v7, 0x0

    .line 2574
    .local v7, "$i$a$-buildString-PermissionService$enforceCallingOrSelfCrossUserPermission$exceptionMessage$1":I
    if-eqz p4, :cond_37

    .line 2575
    invoke-virtual {v6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2576
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2578
    :cond_37
    const-string v3, "Neither user "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2579
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2580
    const-string v3, " nor current process has "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2581
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2582
    const-string v3, " to access user "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2583
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2584
    nop

    .line 2573
    .end local v6    # "$this$enforceCallingOrSelfCrossUserPermission_u24lambda_u24200":Ljava/lang/StringBuilder;
    .end local v7    # "$i$a$-buildString-PermissionService$enforceCallingOrSelfCrossUserPermission$exceptionMessage$1":I
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v3

    .line 2585
    .local v2, "exceptionMessage":Ljava/lang/String;
    new-instance v3, Ljava/lang/SecurityException;

    invoke-direct {v3, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 2588
    .end local v2    # "exceptionMessage":Ljava/lang/String;
    .end local v4    # "permissionName":Ljava/lang/String;
    :cond_5e
    if-eqz p3, :cond_a3

    invoke-direct {p0, v0}, Lcom/android/server/permission/access/permission/PermissionService;->isShellUid(I)Z

    move-result v4

    if-eqz v4, :cond_a3

    .line 2590
    iget-object v4, p0, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    if-nez v4, :cond_71

    const-string/jumbo v4, "userManagerInternal"

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 2591
    :cond_71
    nop

    .line 2592
    nop

    .line 2590
    const-string/jumbo v5, "no_debugging_features"

    invoke-virtual {v4, v5, p1}, Lcom/android/server/pm/UserManagerInternal;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v4

    .line 2589
    nop

    .line 2594
    .local v4, "isShellRestricted":Z
    if-eqz v4, :cond_a3

    .line 2595
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object v6, v5

    .local v6, "$this$enforceCallingOrSelfCrossUserPermission_u24lambda_u24201":Ljava/lang/StringBuilder;
    const/4 v7, 0x0

    .line 2596
    .local v7, "$i$a$-buildString-PermissionService$enforceCallingOrSelfCrossUserPermission$exceptionMessage$2":I
    if-eqz p4, :cond_8c

    .line 2597
    invoke-virtual {v6, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2598
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2600
    :cond_8c
    const-string v3, "Shell is disallowed to access user "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2601
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2602
    nop

    .line 2595
    .end local v6    # "$this$enforceCallingOrSelfCrossUserPermission_u24lambda_u24201":Ljava/lang/StringBuilder;
    .end local v7    # "$i$a$-buildString-PermissionService$enforceCallingOrSelfCrossUserPermission$exceptionMessage$2":I
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v3

    .line 2603
    .restart local v2    # "exceptionMessage":Ljava/lang/String;
    new-instance v3, Ljava/lang/SecurityException;

    invoke-direct {v3, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 2606
    .end local v2    # "exceptionMessage":Ljava/lang/String;
    .end local v4    # "isShellRestricted":Z
    :cond_a3
    return-void

    .line 2876
    .end local v0    # "callingUid":I
    .end local v1    # "callingUserId":I
    :cond_a4
    const/4 v0, 0x0

    .line 2559
    .local v0, "$i$a$-require-PermissionService$enforceCallingOrSelfCrossUserPermission$1":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "userId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " is invalid"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .end local v0    # "$i$a$-require-PermissionService$enforceCallingOrSelfCrossUserPermission$1":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private final enforcePermissionTreeSize(Lcom/android/server/permission/access/GetStateScope;Landroid/content/pm/PermissionInfo;Lcom/android/server/permission/access/permission/Permission;)V
    .registers 7
    .param p1, "$this$enforcePermissionTreeSize"    # Lcom/android/server/permission/access/GetStateScope;
    .param p2, "permissionInfo"    # Landroid/content/pm/PermissionInfo;
    .param p3, "permissionTree"    # Lcom/android/server/permission/access/permission/Permission;

    .line 444
    invoke-virtual {p3}, Lcom/android/server/permission/access/permission/Permission;->getAppId()I

    move-result v0

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_20

    .line 445
    invoke-direct {p0, p1, p3}, Lcom/android/server/permission/access/permission/PermissionService;->calculatePermissionTreeFootprint(Lcom/android/server/permission/access/GetStateScope;Lcom/android/server/permission/access/permission/Permission;)I

    move-result v0

    .line 446
    .local v0, "permissionTreeFootprint":I
    nop

    .line 447
    invoke-virtual {p2}, Landroid/content/pm/PermissionInfo;->calculateFootprint()I

    move-result v1

    add-int/2addr v1, v0

    .line 448
    const v2, 0x8000

    if-gt v1, v2, :cond_18

    goto :goto_20

    .line 450
    :cond_18
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Permission tree size cap exceeded"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 453
    .end local v0    # "permissionTreeFootprint":I
    :cond_20
    :goto_20
    return-void
.end method

.method private final enforceRestrictedPermission(Ljava/lang/String;)Z
    .registers 11
    .param p1, "permissionName"    # Ljava/lang/String;

    .line 1765
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v1, 0x0

    .line 286
    .local v1, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v2, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_14

    const-string/jumbo v3, "state"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v4

    :cond_14
    invoke-direct {v2, v3}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v2, "$this$enforceRestrictedPermission_u24lambda_u24106":Lcom/android/server/permission/access/GetStateScope;
    const/4 v3, 0x0

    .line 1765
    .local v3, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$enforceRestrictedPermission$permission$1":I
    iget-object v5, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v5, "$this$enforceRestrictedPermission_u24lambda_u24106_u24lambda_u24105":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v6, 0x0

    .line 1765
    .local v6, "$i$a$-with-PermissionService$enforceRestrictedPermission$permission$1$1":I
    invoke-virtual {v5, v2}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v7

    invoke-virtual {v7, p1}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/permission/access/permission/Permission;

    .line 287
    .end local v2    # "$this$enforceRestrictedPermission_u24lambda_u24106":Lcom/android/server/permission/access/GetStateScope;
    .end local v3    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$enforceRestrictedPermission$permission$1":I
    .end local v5    # "$this$enforceRestrictedPermission_u24lambda_u24106_u24lambda_u24105":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v6    # "$i$a$-with-PermissionService$enforceRestrictedPermission$permission$1$1":I
    nop

    .line 1765
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v1    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    move-object v0, v7

    .line 1766
    .local v0, "permission":Lcom/android/server/permission/access/permission/Permission;
    const/4 v1, 0x0

    if-nez v0, :cond_47

    .line 1767
    sget-object v2, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "permission definition for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " does not exist"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1768
    return v1

    .line 1771
    :cond_47
    nop

    .line 1772
    iget-object v2, p0, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v2, :cond_53

    const-string/jumbo v2, "packageManagerLocal"

    invoke-static {v2}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v4

    :cond_53
    invoke-interface {v2}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v2

    move-object v3, v2

    .local v3, "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    const/4 v5, 0x0

    .line 1773
    .local v5, "$i$a$-use-PermissionService$enforceRestrictedPermission$1":I
    move-object v6, v0

    .local v6, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v7, 0x0

    .line 36
    .local v7, "$i$f$getPackageName":I
    :try_start_5b
    invoke-virtual {v6}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v8

    iget-object v8, v8, Landroid/content/pm/PermissionInfo;->packageName:Ljava/lang/String;

    .line 1773
    .end local v6    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v7    # "$i$f$getPackageName":I
    invoke-interface {v3, v8}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v6
    :try_end_65
    .catchall {:try_start_5b .. :try_end_65} :catchall_d7

    .line 1772
    .end local v3    # "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .end local v5    # "$i$a$-use-PermissionService$enforceRestrictedPermission$1":I
    invoke-static {v2, v4}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    if-nez v6, :cond_6b

    .line 1776
    return v1

    .line 1780
    :cond_6b
    move-object v2, v0

    .local v2, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 141
    .local v3, "$i$f$isHardOrSoftRestricted":I
    move-object v4, v2

    .local v4, "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v5, 0x0

    .line 132
    .local v5, "$i$f$isHardRestricted":I
    invoke-virtual {v4}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/PermissionInfo;->flags:I

    const/4 v7, 0x4

    invoke-static {v6, v7}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v4

    .end local v4    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v5    # "$i$f$isHardRestricted":I
    const/4 v5, 0x1

    if-nez v4, :cond_90

    .line 141
    move-object v4, v2

    .restart local v4    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v6, 0x0

    .line 138
    .local v6, "$i$f$isSoftRestricted":I
    invoke-virtual {v4}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v7

    iget v7, v7, Landroid/content/pm/PermissionInfo;->flags:I

    const/16 v8, 0x8

    invoke-static {v7, v8}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v4

    .end local v4    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v6    # "$i$f$isSoftRestricted":I
    if-eqz v4, :cond_8e

    goto :goto_90

    :cond_8e
    move v4, v1

    goto :goto_91

    :cond_90
    :goto_90
    move v4, v5

    .line 141
    :goto_91
    nop

    .end local v2    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$isHardOrSoftRestricted":I
    if-eqz v4, :cond_a6

    .line 1780
    move-object v2, v0

    .restart local v2    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 144
    .local v3, "$i$f$isImmutablyRestricted":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/PermissionInfo;->flags:I

    const/16 v6, 0x10

    invoke-static {v4, v6}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v2

    .end local v2    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$isImmutablyRestricted":I
    if-eqz v2, :cond_a6

    move v1, v5

    goto :goto_a7

    :cond_a6
    nop

    .line 1779
    :goto_a7
    nop

    .line 1781
    .local v1, "isImmutablyRestrictedPermission":Z
    nop

    .line 1782
    if-eqz v1, :cond_d6

    .line 1783
    iget-object v2, p0, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    .line 1784
    nop

    .line 1783
    const-string v3, "android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-virtual {v2, v3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_b7

    goto :goto_d6

    .line 1787
    :cond_b7
    new-instance v2, Ljava/lang/SecurityException;

    .line 1788
    move-object v3, v0

    .local v3, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v4, 0x0

    .line 33
    .local v4, "$i$f$getName":I
    invoke-virtual {v3}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v5

    iget-object v3, v5, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    .end local v3    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v4    # "$i$f$getName":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot modify allowlist of an immutably restricted permission: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1787
    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1792
    :cond_d6
    :goto_d6
    return v5

    .line 1772
    .end local v1    # "isImmutablyRestrictedPermission":Z
    :catchall_d7
    move-exception v1

    .end local v0    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "permissionName":Ljava/lang/String;
    :try_start_d8
    throw v1
    :try_end_d9
    .catchall {:try_start_d8 .. :try_end_d9} :catchall_d9

    .restart local v0    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "permissionName":Ljava/lang/String;
    :catchall_d9
    move-exception v3

    invoke-static {v2, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private final filtered(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;II)Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .registers 5
    .param p1, "$this$filtered"    # Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .param p2, "callingUid"    # I
    .param p3, "userId"    # I

    .line 2544
    invoke-static {p3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->filtered(ILandroid/os/UserHandle;)Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v0

    return-object v0
.end method

.method private final generatePermissionGroupInfo(Landroid/content/pm/PermissionGroupInfo;I)Landroid/content/pm/PermissionGroupInfo;
    .registers 7
    .param p1, "$this$generatePermissionGroupInfo"    # Landroid/content/pm/PermissionGroupInfo;
    .param p2, "flags"    # I

    .line 222
    new-instance v0, Landroid/content/pm/PermissionGroupInfo;

    invoke-direct {v0, p1}, Landroid/content/pm/PermissionGroupInfo;-><init>(Landroid/content/pm/PermissionGroupInfo;)V

    move-object v1, v0

    .local v1, "$this$generatePermissionGroupInfo_u24lambda_u248":Landroid/content/pm/PermissionGroupInfo;
    const/4 v2, 0x0

    .line 223
    .local v2, "$i$a$-apply-PermissionService$generatePermissionGroupInfo$1":I
    const/16 v3, 0x80

    invoke-static {p2, v3}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v3

    if-nez v3, :cond_12

    .line 224
    const/4 v3, 0x0

    iput-object v3, v1, Landroid/content/pm/PermissionGroupInfo;->metaData:Landroid/os/Bundle;

    .line 226
    :cond_12
    nop

    .line 222
    .end local v1    # "$this$generatePermissionGroupInfo_u24lambda_u248":Landroid/content/pm/PermissionGroupInfo;
    .end local v2    # "$i$a$-apply-PermissionService$generatePermissionGroupInfo$1":I
    nop

    .line 226
    return-object v0
.end method

.method private final generatePermissionInfo(Lcom/android/server/permission/access/permission/Permission;II)Landroid/content/pm/PermissionInfo;
    .registers 9
    .param p1, "$this$generatePermissionInfo"    # Lcom/android/server/permission/access/permission/Permission;
    .param p2, "flags"    # I
    .param p3, "targetSdkVersion"    # I

    .line 268
    new-instance v0, Landroid/content/pm/PermissionInfo;

    invoke-virtual {p1}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/pm/PermissionInfo;-><init>(Landroid/content/pm/PermissionInfo;)V

    move-object v1, v0

    .local v1, "$this$generatePermissionInfo_u24lambda_u2412":Landroid/content/pm/PermissionInfo;
    const/4 v2, 0x0

    .line 271
    .local v2, "$i$a$-apply-PermissionService$generatePermissionInfo$1":I
    iget v3, v1, Landroid/content/pm/PermissionInfo;->flags:I

    const/high16 v4, 0x40000000    # 2.0f

    or-int/2addr v3, v4

    iput v3, v1, Landroid/content/pm/PermissionInfo;->flags:I

    .line 272
    const/16 v3, 0x80

    invoke-static {p2, v3}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v3

    if-nez v3, :cond_1d

    .line 273
    const/4 v3, 0x0

    iput-object v3, v1, Landroid/content/pm/PermissionInfo;->metaData:Landroid/os/Bundle;

    .line 275
    :cond_1d
    const/16 v3, 0x1a

    if-ge p3, v3, :cond_2a

    .line 276
    invoke-virtual {v1}, Landroid/content/pm/PermissionInfo;->getProtection()I

    move-result v3

    .line 278
    .local v3, "protection":I
    const/4 v4, 0x2

    if-eq v3, v4, :cond_2a

    .line 279
    iput v3, v1, Landroid/content/pm/PermissionInfo;->protectionLevel:I

    .line 282
    .end local v3    # "protection":I
    :cond_2a
    nop

    .line 268
    .end local v1    # "$this$generatePermissionInfo_u24lambda_u2412":Landroid/content/pm/PermissionInfo;
    .end local v2    # "$i$a$-apply-PermissionService$generatePermissionInfo$1":I
    nop

    .line 282
    return-object v0
.end method

.method static synthetic generatePermissionInfo$default(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/permission/Permission;IIILjava/lang/Object;)Landroid/content/pm/PermissionInfo;
    .registers 6

    .line 263
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_6

    .line 265
    const/16 p3, 0x2710

    .line 263
    :cond_6
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/permission/access/permission/PermissionService;->generatePermissionInfo(Lcom/android/server/permission/access/permission/Permission;II)Landroid/content/pm/PermissionInfo;

    move-result-object p0

    return-object p0
.end method

.method private final getAllAppIdPackageNames(Lcom/android/server/permission/access/AccessState;)Lcom/android/server/permission/access/immutable/IndexedMap;
    .registers 20
    .param p1, "state"    # Lcom/android/server/permission/access/AccessState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/permission/access/AccessState;",
            ")",
            "Lcom/android/server/permission/access/immutable/IndexedMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/server/permission/access/immutable/MutableIndexedSet<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 2080
    new-instance v0, Lcom/android/server/permission/access/immutable/MutableIndexedSet;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v1}, Lcom/android/server/permission/access/immutable/MutableIndexedSet;-><init>(Landroid/util/ArraySet;ILcom/android/server/permission/jarjar/kotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v3, v0

    .line 2082
    .local v3, "appIds":Lcom/android/server/permission/access/immutable/MutableIndexedSet;
    move-object/from16 v4, p0

    iget-object v0, v4, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v0, :cond_15

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_15
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v5

    move-object v0, v5

    .line 2876
    .local v0, "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v6, 0x0

    .line 2082
    .local v6, "$i$a$-use-PermissionService$getAllAppIdPackageNames$packageStates$1":I
    :try_start_1b
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v7
    :try_end_1f
    .catchall {:try_start_1b .. :try_end_1f} :catchall_19f

    .end local v0    # "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v6    # "$i$a$-use-PermissionService$getAllAppIdPackageNames$packageStates$1":I
    invoke-static {v5, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    move-object v0, v7

    .line 2083
    .local v0, "packageStates":Ljava/util/Map;
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/permission/access/AccessState;->getUserStates()Lcom/android/server/permission/access/immutable/IntReferenceMap;

    move-result-object v5

    .local v5, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    const/4 v6, 0x0

    .line 44
    .local v6, "$i$f$forEachIndexed":I
    const/4 v7, 0x0

    .local v7, "index$iv":I
    invoke-virtual {v5}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->getSize()I

    move-result v8

    :goto_2d
    if-ge v7, v8, :cond_103

    .line 45
    invoke-virtual {v5, v7}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->keyAt(I)I

    invoke-virtual {v5, v7}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->valueAt(I)Lcom/android/server/permission/access/immutable/Immutable;

    move-result-object v9

    check-cast v9, Lcom/android/server/permission/access/UserState;

    .local v9, "userState":Lcom/android/server/permission/access/UserState;
    const/4 v10, 0x0

    .line 2084
    .local v10, "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$1":I
    invoke-virtual {v9}, Lcom/android/server/permission/access/UserState;->getAppIdPermissionFlags()Lcom/android/server/permission/access/immutable/IntReferenceMap;

    move-result-object v11

    .local v11, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    const/4 v12, 0x0

    .line 44
    .local v12, "$i$f$forEachIndexed":I
    const/4 v13, 0x0

    .local v13, "index$iv":I
    invoke-virtual {v11}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->getSize()I

    move-result v14

    :goto_43
    if-ge v13, v14, :cond_5d

    .line 45
    invoke-virtual {v11, v13}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->keyAt(I)I

    move-result v15

    .local v15, "appId":I
    invoke-virtual {v11, v13}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->valueAt(I)Lcom/android/server/permission/access/immutable/Immutable;

    move-result-object v16

    check-cast v16, Lcom/android/server/permission/access/immutable/IndexedMap;

    const/16 v16, 0x0

    .line 2084
    .local v16, "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$1$1":I
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/android/server/permission/access/immutable/MutableIndexedSet;->add(Ljava/lang/Object;)Z

    .line 45
    .end local v15    # "appId":I
    .end local v16    # "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$1$1":I
    nop

    .line 44
    add-int/lit8 v13, v13, 0x1

    const/4 v1, 0x0

    goto :goto_43

    :cond_5d
    nop

    .line 47
    .end local v13    # "index$iv":I
    nop

    .line 2085
    .end local v11    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    .end local v12    # "$i$f$forEachIndexed":I
    invoke-virtual {v9}, Lcom/android/server/permission/access/UserState;->getAppIdAppOpModes()Lcom/android/server/permission/access/immutable/IntReferenceMap;

    move-result-object v1

    .local v1, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    const/4 v11, 0x0

    .line 44
    .local v11, "$i$f$forEachIndexed":I
    const/4 v12, 0x0

    .local v12, "index$iv":I
    invoke-virtual {v1}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->getSize()I

    move-result v13

    :goto_69
    if-ge v12, v13, :cond_82

    .line 45
    invoke-virtual {v1, v12}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->keyAt(I)I

    move-result v14

    .local v14, "appId":I
    invoke-virtual {v1, v12}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->valueAt(I)Lcom/android/server/permission/access/immutable/Immutable;

    move-result-object v15

    check-cast v15, Lcom/android/server/permission/access/immutable/IndexedMap;

    const/4 v15, 0x0

    .line 2085
    .local v15, "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$1$2":I
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/android/server/permission/access/immutable/MutableIndexedSet;->add(Ljava/lang/Object;)Z

    .line 45
    .end local v14    # "appId":I
    .end local v15    # "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$1$2":I
    nop

    .line 44
    add-int/lit8 v12, v12, 0x1

    const/4 v2, 0x1

    goto :goto_69

    :cond_82
    nop

    .line 47
    .end local v12    # "index$iv":I
    nop

    .line 2086
    .end local v1    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    .end local v11    # "$i$f$forEachIndexed":I
    invoke-virtual {v9}, Lcom/android/server/permission/access/UserState;->getPackageVersions()Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v1

    .local v1, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v2, 0x0

    .line 47
    .local v2, "$i$f$forEachIndexed":I
    const/4 v11, 0x0

    .local v11, "index$iv":I
    invoke-virtual {v1}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v12

    :goto_8e
    if-ge v11, v12, :cond_be

    .line 48
    invoke-virtual {v1, v11}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v1, v11}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    check-cast v13, Ljava/lang/String;

    .local v13, "packageName":Ljava/lang/String;
    const/4 v14, 0x0

    .line 2087
    .local v14, "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$1$3":I
    invoke-interface {v0, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/server/pm/pkg/PackageState;

    if-eqz v15, :cond_b6

    invoke-interface {v15}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v15

    .line 2088
    .local v15, "appId":I
    move-object/from16 v17, v1

    .end local v1    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v17, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/android/server/permission/access/immutable/MutableIndexedSet;->add(Ljava/lang/Object;)Z

    .line 2089
    goto :goto_b8

    .line 2087
    .end local v15    # "appId":I
    .end local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v1    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    :cond_b6
    move-object/from16 v17, v1

    .line 48
    .end local v1    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v13    # "packageName":Ljava/lang/String;
    .end local v14    # "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$1$3":I
    .restart local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    :goto_b8
    nop

    .line 47
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, v17

    goto :goto_8e

    .end local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v1    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    :cond_be
    move-object/from16 v17, v1

    .line 50
    .end local v1    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v11    # "index$iv":I
    .restart local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    nop

    .line 2090
    .end local v2    # "$i$f$forEachIndexed":I
    .end local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-virtual {v9}, Lcom/android/server/permission/access/UserState;->getPackageAppOpModes()Lcom/android/server/permission/access/immutable/IndexedReferenceMap;

    move-result-object v1

    .local v1, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    const/4 v2, 0x0

    .line 44
    .restart local v2    # "$i$f$forEachIndexed":I
    const/4 v11, 0x0

    .restart local v11    # "index$iv":I
    invoke-virtual {v1}, Lcom/android/server/permission/access/immutable/IndexedReferenceMap;->getSize()I

    move-result v12

    :goto_cb
    if-ge v11, v12, :cond_f8

    .line 45
    invoke-virtual {v1, v11}, Lcom/android/server/permission/access/immutable/IndexedReferenceMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v1, v11}, Lcom/android/server/permission/access/immutable/IndexedReferenceMap;->valueAt(I)Lcom/android/server/permission/access/immutable/Immutable;

    move-result-object v14

    check-cast v14, Lcom/android/server/permission/access/immutable/IndexedMap;

    check-cast v13, Ljava/lang/String;

    .restart local v13    # "packageName":Ljava/lang/String;
    const/4 v14, 0x0

    .line 2091
    .local v14, "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$1$4":I
    invoke-interface {v0, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/server/pm/pkg/PackageState;

    if-eqz v15, :cond_f0

    invoke-interface {v15}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v15

    .line 2092
    .restart local v15    # "appId":I
    move-object/from16 v17, v1

    .end local v1    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    .local v17, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/android/server/permission/access/immutable/MutableIndexedSet;->add(Ljava/lang/Object;)Z

    .line 2093
    goto :goto_f2

    .line 2091
    .end local v15    # "appId":I
    .end local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    .restart local v1    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    :cond_f0
    move-object/from16 v17, v1

    .line 45
    .end local v1    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    .end local v13    # "packageName":Ljava/lang/String;
    .end local v14    # "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$1$4":I
    .restart local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    :goto_f2
    nop

    .line 44
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, v17

    goto :goto_cb

    .end local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    .restart local v1    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    :cond_f8
    move-object/from16 v17, v1

    .line 47
    .end local v1    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    .end local v11    # "index$iv":I
    .restart local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    nop

    .line 2094
    .end local v2    # "$i$f$forEachIndexed":I
    .end local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedReferenceMap;
    nop

    .line 45
    .end local v9    # "userState":Lcom/android/server/permission/access/UserState;
    .end local v10    # "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$1":I
    nop

    .line 44
    add-int/lit8 v7, v7, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    goto/16 :goto_2d

    :cond_103
    nop

    .line 47
    .end local v7    # "index$iv":I
    nop

    .line 2096
    .end local v5    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IntReferenceMap;
    .end local v6    # "$i$f$forEachIndexed":I
    new-instance v1, Lcom/android/server/permission/access/immutable/MutableIndexedMap;

    const/4 v2, 0x0

    const/4 v5, 0x1

    invoke-direct {v1, v2, v5, v2}, Lcom/android/server/permission/access/immutable/MutableIndexedMap;-><init>(Landroid/util/ArrayMap;ILcom/android/server/permission/jarjar/kotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 2097
    .local v1, "appIdPackageNames":Lcom/android/server/permission/access/immutable/MutableIndexedMap;
    move-object v2, v0

    .local v2, "$this$forEach$iv":Ljava/util/Map;
    const/4 v5, 0x0

    .line 3227
    .local v5, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_116
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_164

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .local v7, "element$iv":Ljava/util/Map$Entry;
    const/4 v8, 0x0

    .line 2097
    .local v8, "$i$a$-forEach-PermissionService$getAllAppIdPackageNames$2":I
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/pm/pkg/PackageState;

    .line 2098
    .local v9, "packageState":Lcom/android/server/pm/pkg/PackageState;
    invoke-interface {v9}, Lcom/android/server/pm/pkg/PackageState;->isApex()Z

    move-result v10

    if-eqz v10, :cond_132

    .line 2099
    move-object/from16 v17, v0

    goto :goto_161

    .line 2101
    :cond_132
    nop

    .line 2102
    invoke-interface {v9}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .local v10, "key$iv":Ljava/lang/Object;
    move-object v11, v1

    .local v11, "$this$getOrPut$iv":Lcom/android/server/permission/access/immutable/MutableIndexedMap;
    const/4 v12, 0x0

    .line 93
    .local v12, "$i$f$getOrPut":I
    invoke-virtual {v11, v10}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_147

    .local v13, "it$iv":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 94
    .local v14, "$i$a$-let-IndexedMapExtensionsKt$getOrPut$1$iv":I
    move-object/from16 v17, v0

    goto :goto_157

    .line 96
    .end local v13    # "it$iv":Ljava/lang/Object;
    .end local v14    # "$i$a$-let-IndexedMapExtensionsKt$getOrPut$1$iv":I
    :cond_147
    const/4 v13, 0x0

    .line 2102
    .local v13, "$i$a$-getOrPut-PermissionService$getAllAppIdPackageNames$2$1":I
    new-instance v14, Lcom/android/server/permission/access/immutable/MutableIndexedSet;

    move-object/from16 v17, v0

    const/4 v0, 0x1

    const/4 v15, 0x0

    .end local v0    # "packageStates":Ljava/util/Map;
    .local v17, "packageStates":Ljava/util/Map;
    invoke-direct {v14, v15, v0, v15}, Lcom/android/server/permission/access/immutable/MutableIndexedSet;-><init>(Landroid/util/ArraySet;ILcom/android/server/permission/jarjar/kotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 96
    .end local v13    # "$i$a$-getOrPut-PermissionService$getAllAppIdPackageNames$2$1":I
    move-object v0, v14

    .line 3232
    .local v0, "it$iv":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 96
    .local v13, "$i$a$-also-IndexedMapExtensionsKt$getOrPut$2$iv":I
    invoke-virtual {v11, v10, v0}, Lcom/android/server/permission/access/immutable/MutableIndexedMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v13, v14

    .end local v0    # "it$iv":Ljava/lang/Object;
    .end local v10    # "key$iv":Ljava/lang/Object;
    .end local v11    # "$this$getOrPut$iv":Lcom/android/server/permission/access/immutable/MutableIndexedMap;
    .end local v12    # "$i$f$getOrPut":I
    .end local v13    # "$i$a$-also-IndexedMapExtensionsKt$getOrPut$2$iv":I
    :goto_157
    check-cast v13, Lcom/android/server/permission/access/immutable/MutableIndexedSet;

    .line 2103
    invoke-interface {v9}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/android/server/permission/access/immutable/MutableIndexedSet;->add(Ljava/lang/Object;)Z

    .line 2104
    nop

    .line 3227
    .end local v8    # "$i$a$-forEach-PermissionService$getAllAppIdPackageNames$2":I
    .end local v9    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    :goto_161
    move-object/from16 v0, v17

    .end local v7    # "element$iv":Ljava/util/Map$Entry;
    goto :goto_116

    .line 3233
    .end local v17    # "packageStates":Ljava/util/Map;
    .local v0, "packageStates":Ljava/util/Map;
    :cond_164
    move-object/from16 v17, v0

    .line 2106
    .end local v0    # "packageStates":Ljava/util/Map;
    .end local v2    # "$this$forEach$iv":Ljava/util/Map;
    .end local v5    # "$i$f$forEach":I
    .restart local v17    # "packageStates":Ljava/util/Map;
    move-object v0, v3

    .local v0, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedSet;
    const/4 v2, 0x0

    .line 44
    .local v2, "$i$f$forEachIndexed":I
    const/4 v5, 0x0

    .local v5, "index$iv":I
    invoke-virtual {v0}, Lcom/android/server/permission/access/immutable/IndexedSet;->getSize()I

    move-result v6

    :goto_16d
    if-ge v5, v6, :cond_19c

    .line 45
    invoke-virtual {v0, v5}, Lcom/android/server/permission/access/immutable/IndexedSet;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .local v7, "appId":I
    const/4 v8, 0x0

    .line 2107
    .local v8, "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$3":I
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .local v9, "key$iv":Ljava/lang/Object;
    move-object v10, v1

    .local v10, "$this$getOrPut$iv":Lcom/android/server/permission/access/immutable/MutableIndexedMap;
    const/4 v11, 0x0

    .line 93
    .local v11, "$i$f$getOrPut":I
    invoke-virtual {v10, v9}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-eqz v12, :cond_18a

    .local v12, "it$iv":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 94
    .local v13, "$i$a$-let-IndexedMapExtensionsKt$getOrPut$1$iv":I
    const/4 v14, 0x0

    const/4 v15, 0x1

    goto :goto_197

    .line 96
    .end local v12    # "it$iv":Ljava/lang/Object;
    .end local v13    # "$i$a$-let-IndexedMapExtensionsKt$getOrPut$1$iv":I
    :cond_18a
    const/4 v12, 0x0

    .line 2107
    .local v12, "$i$a$-getOrPut-PermissionService$getAllAppIdPackageNames$3$1":I
    new-instance v13, Lcom/android/server/permission/access/immutable/MutableIndexedSet;

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-direct {v13, v14, v15, v14}, Lcom/android/server/permission/access/immutable/MutableIndexedSet;-><init>(Landroid/util/ArraySet;ILcom/android/server/permission/jarjar/kotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 96
    .end local v12    # "$i$a$-getOrPut-PermissionService$getAllAppIdPackageNames$3$1":I
    move-object v12, v13

    .line 3240
    .local v12, "it$iv":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 96
    .local v13, "$i$a$-also-IndexedMapExtensionsKt$getOrPut$2$iv":I
    invoke-virtual {v10, v9, v12}, Lcom/android/server/permission/access/immutable/MutableIndexedMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2108
    .end local v9    # "key$iv":Ljava/lang/Object;
    .end local v10    # "$this$getOrPut$iv":Lcom/android/server/permission/access/immutable/MutableIndexedMap;
    .end local v11    # "$i$f$getOrPut":I
    .end local v12    # "it$iv":Ljava/lang/Object;
    .end local v13    # "$i$a$-also-IndexedMapExtensionsKt$getOrPut$2$iv":I
    :goto_197
    nop

    .line 45
    .end local v7    # "appId":I
    .end local v8    # "$i$a$-forEachIndexed-PermissionService$getAllAppIdPackageNames$3":I
    nop

    .line 44
    add-int/lit8 v5, v5, 0x1

    goto :goto_16d

    :cond_19c
    nop

    .line 47
    .end local v5    # "index$iv":I
    nop

    .line 2110
    .end local v0    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedSet;
    .end local v2    # "$i$f$forEachIndexed":I
    return-object v1

    .line 2082
    .end local v1    # "appIdPackageNames":Lcom/android/server/permission/access/immutable/MutableIndexedMap;
    .end local v17    # "packageStates":Ljava/util/Map;
    :catchall_19f
    move-exception v0

    move-object v1, v0

    .end local v3    # "appIds":Lcom/android/server/permission/access/immutable/MutableIndexedSet;
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "state":Lcom/android/server/permission/access/AccessState;
    :try_start_1a1
    throw v1
    :try_end_1a2
    .catchall {:try_start_1a1 .. :try_end_1a2} :catchall_1a2

    .restart local v3    # "appIds":Lcom/android/server/permission/access/immutable/MutableIndexedSet;
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "state":Lcom/android/server/permission/access/AccessState;
    :catchall_1a2
    move-exception v0

    move-object v2, v0

    invoke-static {v5, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private final getAllowlistedRestrictedPermissionsUnchecked(III)Ljava/util/ArrayList;
    .registers 25
    .param p1, "appId"    # I
    .param p2, "allowlistedFlags"    # I
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1666
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-object v2, v0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v2, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v3, 0x0

    .line 286
    .local v3, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v4, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v2}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v5

    const/4 v6, 0x0

    if-nez v5, :cond_18

    const-string/jumbo v5, "state"

    invoke-static {v5}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v6

    :cond_18
    invoke-direct {v4, v5}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v4, "$this$getAllowlistedRestrictedPermissionsUnchecked_u24lambda_u2499":Lcom/android/server/permission/access/GetStateScope;
    const/4 v5, 0x0

    .line 1666
    .local v5, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getAllowlistedRestrictedPermissionsUnchecked$permissionFlags$1":I
    iget-object v7, v0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v7, "$this$getAllowlistedRestrictedPermissionsUnchecked_u24lambda_u2499_u24lambda_u2498":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v8, 0x0

    .line 1666
    .local v8, "$i$a$-with-PermissionService$getAllowlistedRestrictedPermissionsUnchecked$permissionFlags$1$1":I
    move/from16 v9, p1

    move/from16 v10, p3

    invoke-virtual {v7, v4, v9, v10}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getUidPermissionFlags(Lcom/android/server/permission/access/GetStateScope;II)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v7

    .line 287
    .end local v4    # "$this$getAllowlistedRestrictedPermissionsUnchecked_u24lambda_u2499":Lcom/android/server/permission/access/GetStateScope;
    .end local v5    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getAllowlistedRestrictedPermissionsUnchecked$permissionFlags$1":I
    .end local v7    # "$this$getAllowlistedRestrictedPermissionsUnchecked_u24lambda_u2499_u24lambda_u2498":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v8    # "$i$a$-with-PermissionService$getAllowlistedRestrictedPermissionsUnchecked$permissionFlags$1$1":I
    nop

    .line 1666
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v3    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    if-nez v7, :cond_2b

    .line 1667
    return-object v6

    .line 1666
    :cond_2b
    nop

    .line 1665
    move-object v2, v7

    .line 1669
    .local v2, "permissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v3, 0x0

    .line 1670
    .local v3, "queryFlags":I
    const/4 v4, 0x1

    invoke-static {v1, v4}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v4

    if-eqz v4, :cond_38

    .line 1671
    const/high16 v4, 0x10000

    or-int/2addr v3, v4

    .line 1673
    :cond_38
    const/4 v4, 0x4

    invoke-static {v1, v4}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v4

    if-eqz v4, :cond_42

    .line 1674
    const/high16 v4, 0x20000

    or-int/2addr v3, v4

    .line 1676
    :cond_42
    const/4 v4, 0x2

    invoke-static {v1, v4}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v4

    if-eqz v4, :cond_4d

    .line 1677
    const v4, 0x8000

    or-int/2addr v3, v4

    .line 1680
    :cond_4d
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .local v4, "destination$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v7, 0x0

    .line 88
    .local v7, "$i$f$mapNotNullIndexedTo":I
    move-object v8, v5

    .local v8, "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v11, 0x0

    .line 47
    .local v11, "$i$f$forEachIndexed":I
    const/4 v12, 0x0

    .local v12, "index$iv$iv":I
    invoke-virtual {v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v13

    :goto_5b
    if-ge v12, v13, :cond_90

    .line 48
    invoke-virtual {v8, v12}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v14

    .local v14, "key$iv":Ljava/lang/Object;
    invoke-virtual {v8, v12}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v15

    .local v15, "value$iv":Ljava/lang/Object;
    move/from16 v16, v12

    .local v16, "index$iv":I
    const/16 v17, 0x0

    .line 88
    .local v17, "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    move-object/from16 v18, v15

    check-cast v18, Ljava/lang/Number;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->intValue()I

    move-result v6

    .local v6, "flags":I
    move-object/from16 v18, v14

    check-cast v18, Ljava/lang/String;

    .local v18, "permissionName":Ljava/lang/String;
    const/16 v19, 0x0

    .line 1681
    .local v19, "$i$a$-mapNotNullIndexedTo-PermissionService$getAllowlistedRestrictedPermissionsUnchecked$1":I
    invoke-static {v6, v3}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasAnyBit(II)Z

    move-result v20

    if-eqz v20, :cond_7e

    goto :goto_80

    :cond_7e
    const/16 v18, 0x0

    .line 88
    .end local v6    # "flags":I
    .end local v18    # "permissionName":Ljava/lang/String;
    .end local v19    # "$i$a$-mapNotNullIndexedTo-PermissionService$getAllowlistedRestrictedPermissionsUnchecked$1":I
    :goto_80
    nop

    nop

    if-eqz v18, :cond_8b

    move-object/from16 v6, v18

    .line 3102
    .local v6, "it$iv":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 88
    .local v18, "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv":I
    invoke-interface {v4, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 48
    .end local v6    # "it$iv":Ljava/lang/Object;
    .end local v14    # "key$iv":Ljava/lang/Object;
    .end local v15    # "value$iv":Ljava/lang/Object;
    .end local v16    # "index$iv":I
    .end local v17    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    .end local v18    # "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv":I
    :cond_8b
    nop

    .line 47
    add-int/lit8 v12, v12, 0x1

    const/4 v6, 0x0

    goto :goto_5b

    :cond_90
    nop

    .line 50
    .end local v12    # "index$iv$iv":I
    nop

    .line 89
    .end local v8    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v11    # "$i$f$forEachIndexed":I
    nop

    .line 1680
    .end local v4    # "destination$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v7    # "$i$f$mapNotNullIndexedTo":I
    return-object v4
.end method

.method private final getAndEnforcePermissionTree(Lcom/android/server/permission/access/GetStateScope;Ljava/lang/String;)Lcom/android/server/permission/access/permission/Permission;
    .registers 8
    .param p1, "$this$getAndEnforcePermissionTree"    # Lcom/android/server/permission/access/GetStateScope;
    .param p2, "permissionName"    # Ljava/lang/String;

    .line 427
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 428
    .local v0, "callingUid":I
    iget-object v1, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v1, "$this$getAndEnforcePermissionTree_u24lambda_u2438":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v2, 0x0

    .line 428
    .local v2, "$i$a$-with-PermissionService$getAndEnforcePermissionTree$permissionTree$1":I
    invoke-virtual {v1, p1, p2}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->findPermissionTree(Lcom/android/server/permission/access/GetStateScope;Ljava/lang/String;)Lcom/android/server/permission/access/permission/Permission;

    move-result-object v1

    .line 429
    .end local v2    # "$i$a$-with-PermissionService$getAndEnforcePermissionTree$permissionTree$1":I
    .local v1, "permissionTree":Lcom/android/server/permission/access/permission/Permission;
    if-eqz v1, :cond_18

    invoke-virtual {v1}, Lcom/android/server/permission/access/permission/Permission;->getAppId()I

    move-result v2

    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v3

    if-ne v2, v3, :cond_18

    .line 430
    return-object v1

    .line 433
    :cond_18
    new-instance v2, Ljava/lang/SecurityException;

    .line 434
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Calling UID "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " is not allowed to add to or remove from the permission tree"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 433
    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private final getPackageState(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;
    .registers 4
    .param p1, "$this$getPackageState"    # Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .param p2, "packageName"    # Ljava/lang/String;

    .line 2518
    invoke-interface {p1}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/pkg/PackageState;

    return-object v0
.end method

.method private final getPermissionFlagsWithPolicy(Lcom/android/server/permission/access/GetStateScope;IILjava/lang/String;Ljava/lang/String;)I
    .registers 14
    .param p1, "$this$getPermissionFlagsWithPolicy"    # Lcom/android/server/permission/access/GetStateScope;
    .param p2, "appId"    # I
    .param p3, "userId"    # I
    .param p4, "permissionName"    # Ljava/lang/String;
    .param p5, "deviceId"    # Ljava/lang/String;

    .line 1610
    nop

    .line 1611
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/permission/flags/Flags;->deviceAwarePermissionApisEnabled()Z

    move-result v0

    if-eqz v0, :cond_44

    .line 1612
    const-string v0, "default:0"

    invoke-static {p5, v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_44

    .line 1616
    :cond_10
    sget-object v0, Landroid/permission/PermissionManager;->DEVICE_AWARE_PERMISSIONS:Ljava/util/Set;

    invoke-interface {v0, p4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    .line 1618
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    .line 1619
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is not device aware permission,  get the flags for default device."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1617
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1622
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v0, "$this$getPermissionFlagsWithPolicy_u24lambda_u2493":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v1, 0x0

    .line 1622
    .local v1, "$i$a$-with-PermissionService$getPermissionFlagsWithPolicy$2":I
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissionFlags(Lcom/android/server/permission/access/GetStateScope;IILjava/lang/String;)I

    move-result v0

    .end local v0    # "$this$getPermissionFlagsWithPolicy_u24lambda_u2493":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v1    # "$i$a$-with-PermissionService$getPermissionFlagsWithPolicy$2":I
    return v0

    .line 1624
    :cond_36
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->devicePolicy:Lcom/android/server/permission/access/permission/DevicePermissionPolicy;

    .line 2876
    .local v0, "$this$getPermissionFlagsWithPolicy_u24lambda_u2494":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    const/4 v7, 0x0

    .line 1624
    .local v7, "$i$a$-with-PermissionService$getPermissionFlagsWithPolicy$3":I
    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move-object v4, p5

    move v5, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/permission/access/permission/DevicePermissionPolicy;->getPermissionFlags(Lcom/android/server/permission/access/GetStateScope;ILjava/lang/String;ILjava/lang/String;)I

    move-result v0

    .end local v0    # "$this$getPermissionFlagsWithPolicy_u24lambda_u2494":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    .end local v7    # "$i$a$-with-PermissionService$getPermissionFlagsWithPolicy$3":I
    goto :goto_4b

    .line 1614
    :cond_44
    :goto_44
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v0, "$this$getPermissionFlagsWithPolicy_u24lambda_u2492":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v1, 0x0

    .line 1614
    .local v1, "$i$a$-with-PermissionService$getPermissionFlagsWithPolicy$1":I
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissionFlags(Lcom/android/server/permission/access/GetStateScope;IILjava/lang/String;)I

    move-result v0

    .line 1610
    .end local v0    # "$this$getPermissionFlagsWithPolicy_u24lambda_u2492":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v1    # "$i$a$-with-PermissionService$getPermissionFlagsWithPolicy$1":I
    :goto_4b
    return v0
.end method

.method private final isPackageVisibleToUid(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;I)Z
    .registers 5
    .param p1, "$this$isPackageVisibleToUid"    # Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "uid"    # I

    .line 2531
    invoke-static {p3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/server/permission/access/permission/PermissionService;->isPackageVisibleToUid(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;II)Z

    move-result v0

    return v0
.end method

.method private final isPackageVisibleToUid(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;II)Z
    .registers 9
    .param p1, "$this$isPackageVisibleToUid"    # Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "userId"    # I
    .param p4, "uid"    # I

    .line 2538
    invoke-direct {p0, p1, p4, p3}, Lcom/android/server/permission/access/permission/PermissionService;->filtered(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;II)Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v0

    move-object v1, v0

    .line 2876
    .local v1, "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    const/4 v2, 0x0

    .line 2538
    .local v2, "$i$a$-use-PermissionService$isPackageVisibleToUid$1":I
    :try_start_6
    invoke-interface {v1, p2}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v3
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_14

    if-eqz v3, :cond_e

    const/4 v3, 0x1

    goto :goto_f

    :cond_e
    const/4 v3, 0x0

    .end local v1    # "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .end local v2    # "$i$a$-use-PermissionService$isPackageVisibleToUid$1":I
    :goto_f
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return v3

    :catchall_14
    move-exception v1

    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "$this$isPackageVisibleToUid":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local p2    # "packageName":Ljava/lang/String;
    .end local p3    # "userId":I
    .end local p4    # "uid":I
    :try_start_15
    throw v1
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_16

    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "$this$isPackageVisibleToUid":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local p2    # "packageName":Ljava/lang/String;
    .restart local p3    # "userId":I
    .restart local p4    # "uid":I
    :catchall_16
    move-exception v2

    invoke-static {v0, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private final isPermissionGranted(Lcom/android/server/permission/access/GetStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;)Z
    .registers 18
    .param p1, "$this$isPermissionGranted"    # Lcom/android/server/permission/access/GetStateScope;
    .param p2, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
    .param p3, "userId"    # I
    .param p4, "permissionName"    # Ljava/lang/String;
    .param p5, "deviceId"    # Ljava/lang/String;

    .line 559
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v7

    .line 562
    .local v7, "appId":I
    invoke-interface {p2, p3}, Lcom/android/server/pm/pkg/PackageState;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserState;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageUserState;->isInstantApp()Z

    move-result v8

    .line 563
    .local v8, "isInstantApp":Z
    move-object v0, p0

    move-object v1, p1

    move v2, v7

    move v3, p3

    move v4, v8

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->isSinglePermissionGranted(Lcom/android/server/permission/access/GetStateScope;IIZLjava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v9, 0x1

    if-eqz v0, :cond_1d

    .line 564
    return v9

    .line 567
    :cond_1d
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->FULLER_PERMISSIONS:Landroid/util/ArrayMap;

    move-object/from16 v10, p4

    invoke-virtual {v0, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    .line 568
    .local v11, "fullerPermissionName":Ljava/lang/String;
    nop

    .line 569
    if-eqz v11, :cond_40

    .line 570
    nop

    .line 571
    nop

    .line 572
    nop

    .line 573
    nop

    .line 574
    nop

    .line 575
    nop

    .line 570
    move-object v0, p0

    move-object v1, p1

    move v2, v7

    move v3, p3

    move v4, v8

    move-object v5, v11

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->isSinglePermissionGranted(Lcom/android/server/permission/access/GetStateScope;IIZLjava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 578
    return v9

    .line 581
    :cond_40
    const/4 v0, 0x0

    return v0
.end method

.method private final isRootOrSystemOrShellUid(I)Z
    .registers 3
    .param p1, "uid"    # I

    .line 2478
    invoke-direct {p0, p1}, Lcom/android/server/permission/access/permission/PermissionService;->isRootOrSystemUid(I)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-direct {p0, p1}, Lcom/android/server/permission/access/permission/PermissionService;->isShellUid(I)Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method private final isRootOrSystemUid(I)Z
    .registers 3
    .param p1, "uid"    # I

    .line 2468
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    sparse-switch v0, :sswitch_data_c

    .line 2471
    const/4 v0, 0x0

    goto :goto_a

    .line 2470
    :sswitch_9
    const/4 v0, 0x1

    .line 2472
    :goto_a
    return v0

    nop

    :sswitch_data_c
    .sparse-switch
        0x0 -> :sswitch_9
        0x3e8 -> :sswitch_9
    .end sparse-switch
.end method

.method private final isShellUid(I)Z
    .registers 4
    .param p1, "uid"    # I

    .line 2475
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    const/16 v1, 0x7d0

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private final isSinglePermissionGranted(Lcom/android/server/permission/access/GetStateScope;IIZLjava/lang/String;Ljava/lang/String;)Z
    .registers 15
    .param p1, "$this$isSinglePermissionGranted"    # Lcom/android/server/permission/access/GetStateScope;
    .param p2, "appId"    # I
    .param p3, "userId"    # I
    .param p4, "isInstantApp"    # Z
    .param p5, "permissionName"    # Ljava/lang/String;
    .param p6, "deviceId"    # Ljava/lang/String;

    .line 592
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p5

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/android/server/permission/access/permission/PermissionService;->getPermissionFlagsWithPolicy(Lcom/android/server/permission/access/GetStateScope;IILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 593
    .local v0, "flags":I
    sget-object v1, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v1, v0}, Lcom/android/server/permission/access/permission/PermissionFlags;->isPermissionGranted(I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_14

    .line 594
    return v2

    .line 597
    :cond_14
    if-eqz p4, :cond_3c

    .line 598
    iget-object v1, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v1, "$this$isSinglePermissionGranted_u24lambda_u2444":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v3, 0x0

    .line 598
    .local v3, "$i$a$-with-PermissionService$isSinglePermissionGranted$permission$1":I
    invoke-virtual {v1, p1}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v4

    invoke-virtual {v4, p5}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/permission/access/permission/Permission;

    .end local v1    # "$this$isSinglePermissionGranted_u24lambda_u2444":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v3    # "$i$a$-with-PermissionService$isSinglePermissionGranted$permission$1":I
    if-nez v4, :cond_26

    return v2

    :cond_26
    move-object v1, v4

    .line 599
    .local v1, "permission":Lcom/android/server/permission/access/permission/Permission;
    move-object v3, v1

    .local v3, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v4, 0x0

    .line 87
    .local v4, "$i$f$isInstant":I
    move-object v5, v3

    .local v5, "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v6, 0x0

    .line 63
    .local v6, "$i$f$getProtectionFlags":I
    invoke-virtual {v5}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/pm/PermissionInfo;->getProtectionFlags()I

    move-result v5

    .line 87
    .end local v5    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v6    # "$i$f$getProtectionFlags":I
    const/16 v6, 0x1000

    invoke-static {v5, v6}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v3

    .line 599
    .end local v3    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v4    # "$i$f$isInstant":I
    if-nez v3, :cond_3c

    .line 600
    return v2

    .line 604
    .end local v1    # "permission":Lcom/android/server/permission/access/permission/Permission;
    :cond_3c
    const/4 v1, 0x1

    return v1
.end method

.method private final isSystemUidPermissionGranted(ILjava/lang/String;)Z
    .registers 8
    .param p1, "uid"    # I
    .param p2, "permissionName"    # Ljava/lang/String;

    .line 510
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->systemConfig:Lcom/android/server/SystemConfig;

    if-nez v0, :cond_b

    const-string/jumbo v0, "systemConfig"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_b
    invoke-virtual {v0}, Lcom/android/server/SystemConfig;->getSystemPermissions()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/ArraySet;

    const/4 v1, 0x0

    if-nez v0, :cond_19

    return v1

    .line 511
    .local v0, "uidPermissions":Landroid/util/ArraySet;
    :cond_19
    invoke-virtual {v0, p2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_21

    .line 512
    return v3

    .line 515
    :cond_21
    sget-object v2, Lcom/android/server/permission/access/permission/PermissionService;->FULLER_PERMISSIONS:Landroid/util/ArrayMap;

    invoke-virtual {v2, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 516
    .local v2, "fullerPermissionName":Ljava/lang/String;
    if-eqz v2, :cond_32

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_32

    .line 517
    return v3

    .line 520
    :cond_32
    return v1
.end method

.method private final isUidInstantApp(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;I)Z
    .registers 4
    .param p1, "$this$isUidInstantApp"    # Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .param p2, "uid"    # I

    .line 2525
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v0, :cond_b

    const-string/jumbo v0, "packageManagerInternal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_b
    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManagerInternal;->getInstantAppPackageName(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    return v0
.end method

.method private final killUid(ILjava/lang/String;)V
    .registers 12
    .param p1, "uid"    # I
    .param p2, "reason"    # Ljava/lang/String;

    .line 2488
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v0

    .line 2489
    .local v0, "activityManager":Landroid/app/IActivityManager;
    if-eqz v0, :cond_2c

    .line 2490
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v1

    .line 2491
    .local v1, "appId":I
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v2

    .local v2, "userId":I
    const-class v3, Landroid/os/Binder;

    .line 2492
    nop

    .local v3, "$this$withClearedCallingIdentity$iv":Ljava/lang/Class;
    const/4 v4, 0x0

    .line 23
    .local v4, "$i$f$withClearedCallingIdentity":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5

    .line 24
    .local v5, "token$iv":J
    nop

    .line 25
    const/4 v7, 0x0

    .line 2493
    .local v7, "$i$a$-withClearedCallingIdentity-PermissionService$killUid$1":I
    nop

    .line 2494
    :try_start_19
    invoke-interface {v0, v1, v2, p2}, Landroid/app/IActivityManager;->killUidForPermissionChange(IILjava/lang/String;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_1c} :catch_1f
    .catchall {:try_start_19 .. :try_end_1c} :catchall_1d

    goto :goto_20

    .line 27
    .end local v7    # "$i$a$-withClearedCallingIdentity-PermissionService$killUid$1":I
    :catchall_1d
    move-exception v7

    goto :goto_28

    .line 2495
    .restart local v7    # "$i$a$-withClearedCallingIdentity-PermissionService$killUid$1":I
    :catch_1f
    move-exception v8

    .line 2498
    :goto_20
    nop

    .end local v7    # "$i$a$-withClearedCallingIdentity-PermissionService$killUid$1":I
    :try_start_21
    sget-object v7, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_23
    .catchall {:try_start_21 .. :try_end_23} :catchall_1d

    .line 25
    nop

    .line 27
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 25
    goto :goto_2c

    .line 27
    :goto_28
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v7

    .line 2500
    .end local v1    # "appId":I
    .end local v2    # "userId":I
    .end local v3    # "$this$withClearedCallingIdentity$iv":Ljava/lang/Class;
    .end local v4    # "$i$f$withClearedCallingIdentity":I
    .end local v5    # "token$iv":J
    :cond_2c
    :goto_2c
    return-void
.end method

.method private final setAllowlistedRestrictedPermissions(Ljava/lang/String;Ljava/util/List;IIZ)Z
    .registers 22
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permissionNames"    # Ljava/util/List;
    .param p3, "allowlistedFlags"    # I
    .param p4, "userId"    # I
    .param p5, "isAddingPermission"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IIZ)Z"
        }
    .end annotation

    .line 1802
    move-object/from16 v7, p0

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->bitCount(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v8, 0x1

    if-ne v0, v8, :cond_c

    move v0, v8

    goto :goto_d

    :cond_c
    move v0, v1

    :goto_d
    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkArgument(Z)V

    .line 1805
    iget-object v0, v7, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    .line 1806
    nop

    .line 1805
    const-string v2, "android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1d

    move v0, v8

    goto :goto_1e

    :cond_1d
    move v0, v1

    .line 1804
    :goto_1e
    move v9, v0

    .line 1809
    .local v9, "isCallerPrivileged":Z
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v10

    .line 1811
    .local v10, "callingUid":I
    iget-object v0, v7, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    const/4 v2, 0x0

    if-nez v0, :cond_2f

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_2f
    move/from16 v11, p4

    invoke-direct {v7, v0, v10, v11}, Lcom/android/server/permission/access/permission/PermissionService;->withFilteredSnapshot(Lcom/android/server/pm/PackageManagerLocal;II)Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v3

    move-object v0, v3

    .local v0, "snapshot":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    const/4 v4, 0x0

    .line 1812
    .local v4, "$i$a$-use-PermissionService$setAllowlistedRestrictedPermissions$packageState$1":I
    :try_start_37
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v5
    :try_end_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_a6

    move-object/from16 v12, p1

    :try_start_3d
    invoke-interface {v5, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/pkg/PackageState;
    :try_end_43
    .catchall {:try_start_3d .. :try_end_43} :catchall_a1

    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .end local v4    # "$i$a$-use-PermissionService$setAllowlistedRestrictedPermissions$packageState$1":I
    if-nez v5, :cond_49

    invoke-static {v3, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return v1

    .line 1811
    :cond_49
    invoke-static {v3, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 1810
    move-object v0, v5

    .line 1814
    .local v0, "packageState":Lcom/android/server/pm/pkg/PackageState;
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v3

    if-nez v3, :cond_54

    return v1

    :cond_54
    move-object v13, v3

    .line 1817
    .local v13, "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    iget-object v1, v7, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v1, :cond_60

    const-string/jumbo v1, "packageManagerInternal"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_61

    :cond_60
    move-object v2, v1

    :goto_61
    invoke-virtual {v2, v13, v10}, Landroid/content/pm/PackageManagerInternal;->isCallerInstallerOfRecord(Lcom/android/server/pm/pkg/AndroidPackage;I)Z

    move-result v1

    .line 1816
    move v14, v1

    .line 1819
    .local v14, "isCallerInstallerOnRecord":Z
    const/4 v1, 0x4

    move/from16 v15, p3

    invoke-static {v15, v1}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v1

    if-eqz v1, :cond_8b

    .line 1820
    if-nez v9, :cond_73

    if-eqz v14, :cond_74

    :cond_73
    goto :goto_7d

    .line 1821
    :cond_74
    new-instance v1, Ljava/lang/SecurityException;

    .line 1822
    nop

    .line 1821
    const-string v2, "Modifying upgrade allowlist requires being installer on record or android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1826
    :goto_7d
    if-eqz p5, :cond_81

    if-eqz v9, :cond_82

    :cond_81
    goto :goto_8b

    .line 1827
    :cond_82
    new-instance v1, Ljava/lang/SecurityException;

    .line 1828
    nop

    .line 1827
    const-string v2, "Adding to upgrade allowlist requiresandroid.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1834
    :cond_8b
    :goto_8b
    nop

    .line 1835
    nop

    .line 1836
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v3

    .line 1837
    nop

    .line 1838
    nop

    .line 1839
    nop

    .line 1834
    move-object/from16 v1, p0

    move-object v2, v13

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->setAllowlistedRestrictedPermissionsUnchecked(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/util/List;II)V

    .line 1842
    return v8

    .line 1811
    .end local v0    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v13    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v14    # "isCallerInstallerOnRecord":Z
    :catchall_a1
    move-exception v0

    :goto_a2
    move/from16 v15, p3

    move-object v1, v0

    goto :goto_aa

    :catchall_a6
    move-exception v0

    move-object/from16 v12, p1

    goto :goto_a2

    .end local v9    # "isCallerPrivileged":Z
    .end local v10    # "callingUid":I
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permissionNames":Ljava/util/List;
    .end local p3    # "allowlistedFlags":I
    .end local p4    # "userId":I
    .end local p5    # "isAddingPermission":Z
    :goto_aa
    :try_start_aa
    throw v1
    :try_end_ab
    .catchall {:try_start_aa .. :try_end_ab} :catchall_ab

    .restart local v9    # "isCallerPrivileged":Z
    .restart local v10    # "callingUid":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permissionNames":Ljava/util/List;
    .restart local p3    # "allowlistedFlags":I
    .restart local p4    # "userId":I
    .restart local p5    # "isAddingPermission":Z
    :catchall_ab
    move-exception v0

    move-object v2, v0

    invoke-static {v3, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private final setAllowlistedRestrictedPermissionsUnchecked(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/util/List;II)V
    .registers 36
    .param p1, "androidPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
    .param p2, "appId"    # I
    .param p3, "permissionNames"    # Ljava/util/List;
    .param p4, "allowlistedFlags"    # I
    .param p5, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II)V"
        }
    .end annotation

    .line 1856
    move/from16 v1, p4

    const/4 v0, 0x0

    .line 1857
    .local v0, "exemptMask":I
    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 1858
    const/high16 v3, 0x10000

    or-int/2addr v0, v3

    .line 1860
    :cond_d
    const/4 v3, 0x4

    invoke-static {v1, v3}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v4

    if-eqz v4, :cond_17

    .line 1861
    const/high16 v4, 0x20000

    or-int/2addr v0, v4

    .line 1863
    :cond_17
    const/4 v4, 0x2

    invoke-static {v1, v4}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v4

    if-eqz v4, :cond_24

    .line 1864
    const v4, 0x8000

    or-int/2addr v0, v4

    move v11, v0

    goto :goto_25

    .line 1863
    :cond_24
    move v11, v0

    .line 1867
    .end local v0    # "exemptMask":I
    .local v11, "exemptMask":I
    :goto_25
    move-object/from16 v12, p0

    iget-object v13, v12, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v13, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v14, 0x0

    .line 292
    .local v14, "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 293
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->stateLock:Ljava/lang/Object;
    invoke-static {v13}, Lcom/android/server/permission/access/AccessCheckingService;->access$getStateLock$p(Lcom/android/server/permission/access/AccessCheckingService;)Ljava/lang/Object;

    move-result-object v15

    monitor-enter v15

    const/4 v0, 0x0

    .line 294
    .local v0, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :try_start_31
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v13}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v4

    if-nez v4, :cond_44

    const-string/jumbo v4, "state"

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    goto :goto_44

    .line 293
    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :catchall_3f
    move-exception v0

    move-object/from16 v2, p3

    goto/16 :goto_140

    .line 294
    .restart local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_44
    :goto_44
    move-object v9, v4

    .line 295
    .local v9, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    invoke-virtual {v9}, Lcom/android/server/permission/access/AccessState;->toMutable()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v4

    move-object v8, v4

    .line 296
    .local v8, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    new-instance v4, Lcom/android/server/permission/access/MutateStateScope;

    invoke-direct {v4, v9, v8}, Lcom/android/server/permission/access/MutateStateScope;-><init>(Lcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/MutableAccessState;)V

    move-object v7, v4

    .local v7, "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    const/16 v16, 0x0

    .line 1868
    .local v16, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1":I
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    invoke-static/range {p0 .. p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getPolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    move-result-object v4

    move-object v6, v4

    .local v6, "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/16 v17, 0x0

    .line 1869
    .local v17, "$i$a$-with-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1$1":I
    invoke-virtual {v6, v7}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v4

    move-object v5, v4

    .line 1870
    .local v5, "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v4

    move-object/from16 v18, v4

    .local v18, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 3128
    .local v19, "$i$f$forEachIndexed":I
    const/4 v4, 0x0

    .line 3129
    .local v4, "index$iv":I
    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_6b
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_113

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v21, v10

    .local v21, "item$iv":Ljava/lang/Object;
    add-int/lit8 v22, v4, 0x1

    .end local v4    # "index$iv":I
    .local v22, "index$iv":I
    if-gez v4, :cond_7e

    invoke-static {}, Lcom/android/server/permission/jarjar/kotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_7e
    move-object/from16 v4, v21

    check-cast v4, Ljava/lang/String;

    .local v4, "requestedPermission":Ljava/lang/String;
    const/16 v23, 0x0

    .line 1871
    .local v23, "$i$a$-forEachIndexed-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1$1$1":I
    invoke-virtual {v5, v4}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/permission/access/permission/Permission;

    move-object/from16 v24, v10

    .line 1872
    .local v24, "permission":Lcom/android/server/permission/access/permission/Permission;
    if-eqz v24, :cond_f4

    move-object/from16 v10, v24

    .local v10, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/16 v25, 0x0

    .line 141
    .local v25, "$i$f$isHardOrSoftRestricted":I
    move-object/from16 v26, v10

    .local v26, "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/16 v27, 0x0

    .line 132
    .local v27, "$i$f$isHardRestricted":I
    invoke-virtual/range {v26 .. v26}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/PermissionInfo;->flags:I

    invoke-static {v2, v3}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v2

    .end local v26    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v27    # "$i$f$isHardRestricted":I
    const/16 v26, 0x0

    if-nez v2, :cond_bb

    .line 141
    move-object v2, v10

    .local v2, "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/16 v27, 0x0

    .line 138
    .local v27, "$i$f$isSoftRestricted":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v3

    iget v3, v3, Landroid/content/pm/PermissionInfo;->flags:I

    move/from16 v28, v0

    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .local v28, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    const/16 v0, 0x8

    invoke-static {v3, v0}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0
    :try_end_b5
    .catchall {:try_start_31 .. :try_end_b5} :catchall_3f

    .end local v2    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v27    # "$i$f$isSoftRestricted":I
    if-eqz v0, :cond_b8

    goto :goto_bd

    :cond_b8
    move/from16 v0, v26

    goto :goto_be

    .line 132
    .end local v28    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .restart local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_bb
    move/from16 v28, v0

    .line 138
    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .restart local v28    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :goto_bd
    const/4 v0, 0x1

    .line 141
    :goto_be
    nop

    .line 1872
    .end local v10    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v25    # "$i$f$isHardOrSoftRestricted":I
    if-nez v0, :cond_ce

    move-object/from16 v2, p3

    move-object/from16 v27, v4

    move-object v3, v5

    move-object/from16 v25, v6

    move-object/from16 v26, v7

    move-object v0, v8

    move-object/from16 v29, v9

    goto :goto_102

    .line 1876
    :cond_ce
    move-object/from16 v2, p3

    :try_start_d0
    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d8

    move v10, v11

    goto :goto_da

    :cond_d8
    move/from16 v10, v26

    .line 1877
    .local v10, "exemptFlags":I
    :goto_da
    move-object v0, v4

    .end local v4    # "requestedPermission":Ljava/lang/String;
    .local v0, "requestedPermission":Ljava/lang/String;
    move-object v4, v6

    move-object v3, v5

    .end local v5    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v3, "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    move-object v5, v7

    move-object/from16 v25, v6

    .end local v6    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .local v25, "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    move/from16 v6, p2

    move-object/from16 v26, v7

    .end local v7    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    .local v26, "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    move/from16 v7, p5

    move-object/from16 v27, v0

    move-object v0, v8

    .end local v8    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v0, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v27, "requestedPermission":Ljava/lang/String;
    move-object/from16 v8, v24

    move-object/from16 v29, v9

    .end local v9    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .local v29, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    move v9, v11

    invoke-virtual/range {v4 .. v10}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->updatePermissionExemptFlags(Lcom/android/server/permission/access/MutateStateScope;IILcom/android/server/permission/access/permission/Permission;II)V

    .line 1878
    goto :goto_103

    .line 293
    .end local v0    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v3    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v10    # "exemptFlags":I
    .end local v16    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1":I
    .end local v17    # "$i$a$-with-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1$1":I
    .end local v18    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$forEachIndexed":I
    .end local v21    # "item$iv":Ljava/lang/Object;
    .end local v22    # "index$iv":I
    .end local v23    # "$i$a$-forEachIndexed-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1$1$1":I
    .end local v24    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local v25    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v26    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    .end local v27    # "requestedPermission":Ljava/lang/String;
    .end local v28    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v29    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    :catchall_f2
    move-exception v0

    goto :goto_140

    .line 1872
    .local v0, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .restart local v4    # "requestedPermission":Ljava/lang/String;
    .restart local v5    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v6    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .restart local v7    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    .restart local v8    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v9    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .restart local v16    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1":I
    .restart local v17    # "$i$a$-with-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1$1":I
    .restart local v18    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v19    # "$i$f$forEachIndexed":I
    .restart local v21    # "item$iv":Ljava/lang/Object;
    .restart local v22    # "index$iv":I
    .restart local v23    # "$i$a$-forEachIndexed-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1$1$1":I
    .restart local v24    # "permission":Lcom/android/server/permission/access/permission/Permission;
    :cond_f4
    move-object/from16 v2, p3

    move/from16 v28, v0

    move-object/from16 v27, v4

    move-object v3, v5

    move-object/from16 v25, v6

    move-object/from16 v26, v7

    move-object v0, v8

    move-object/from16 v29, v9

    .line 1873
    .end local v4    # "requestedPermission":Ljava/lang/String;
    .end local v5    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v6    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v7    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    .end local v8    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v9    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .local v0, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v3    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v25    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .restart local v26    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    .restart local v27    # "requestedPermission":Ljava/lang/String;
    .restart local v28    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .restart local v29    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    :goto_102
    nop

    .line 3129
    .end local v23    # "$i$a$-forEachIndexed-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1$1$1":I
    .end local v24    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local v27    # "requestedPermission":Ljava/lang/String;
    :goto_103
    move-object v8, v0

    move-object v5, v3

    move/from16 v4, v22

    move-object/from16 v6, v25

    move-object/from16 v7, v26

    move/from16 v0, v28

    move-object/from16 v9, v29

    const/4 v2, 0x1

    const/4 v3, 0x4

    .end local v21    # "item$iv":Ljava/lang/Object;
    goto/16 :goto_6b

    .line 3138
    .end local v3    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v22    # "index$iv":I
    .end local v25    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v26    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    .end local v28    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v29    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .local v0, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .local v4, "index$iv":I
    .restart local v5    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v6    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .restart local v7    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    .restart local v8    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v9    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    :cond_113
    move-object/from16 v2, p3

    move/from16 v28, v0

    move-object v3, v5

    move-object/from16 v25, v6

    move-object/from16 v26, v7

    move-object v0, v8

    move-object/from16 v29, v9

    .line 1879
    .end local v4    # "index$iv":I
    .end local v5    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v6    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v7    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    .end local v8    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v9    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .end local v18    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$forEachIndexed":I
    .local v0, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v3    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v25    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .restart local v26    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    .restart local v28    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .restart local v29    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    nop

    .line 1868
    .end local v3    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v17    # "$i$a$-with-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1$1":I
    .end local v25    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111_u24lambda_u24110":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    nop

    .line 1880
    nop

    .line 296
    .end local v16    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$setAllowlistedRestrictedPermissionsUnchecked$1":I
    .end local v26    # "$this$setAllowlistedRestrictedPermissionsUnchecked_u24lambda_u24111":Lcom/android/server/permission/access/MutateStateScope;
    nop

    .line 297
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->persistence:Lcom/android/server/permission/access/AccessPersistence;
    invoke-static {v13}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPersistence$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPersistence;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/android/server/permission/access/AccessPersistence;->write(Lcom/android/server/permission/access/AccessState;)V

    .line 298
    invoke-static {v13, v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$setState$p(Lcom/android/server/permission/access/AccessCheckingService;Lcom/android/server/permission/access/AccessState;)V

    .line 299
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->policy:Lcom/android/server/permission/access/AccessPolicy;
    invoke-static {v13}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPolicy$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPolicy;

    move-result-object v3

    .line 3142
    .local v3, "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    const/4 v4, 0x0

    .line 299
    .local v4, "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    new-instance v5, Lcom/android/server/permission/access/GetStateScope;

    invoke-direct {v5, v0}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    invoke-virtual {v3, v5}, Lcom/android/server/permission/access/AccessPolicy;->onStateMutated(Lcom/android/server/permission/access/GetStateScope;)V

    .line 300
    .end local v3    # "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    .end local v4    # "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    nop

    .end local v0    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v28    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v29    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_13d
    .catchall {:try_start_d0 .. :try_end_13d} :catchall_f2

    .line 293
    monitor-exit v15

    .line 301
    nop

    .line 1881
    .end local v13    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v14    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    return-void

    .line 293
    .restart local v13    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v14    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :goto_140
    monitor-exit v15

    throw v0
.end method

.method private final setAppOpPermissionGranted(Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Z)V
    .registers 14
    .param p1, "$this$setAppOpPermissionGranted"    # Lcom/android/server/permission/access/MutateStateScope;
    .param p2, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
    .param p3, "userId"    # I
    .param p4, "permissionName"    # Ljava/lang/String;
    .param p5, "isGranted"    # Z

    .line 1062
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    const-string/jumbo v1, "uid"

    const-string v2, "app-op"

    invoke-virtual {v0, v1, v2}, Lcom/android/server/permission/access/AccessCheckingService;->getSchemePolicy$frameworks__base__services__permission__android_common__services_permission_pre_jarjar(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/permission/access/SchemePolicy;

    move-result-object v0

    const-string/jumbo v1, "null cannot be cast to non-null type com.android.server.permission.access.appop.AppIdAppOpPolicy"

    invoke-static {v0, v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/android/server/permission/access/appop/AppIdAppOpPolicy;

    .line 1061
    nop

    .line 1063
    .local v0, "appOpPolicy":Lcom/android/server/permission/access/appop/AppIdAppOpPolicy;
    invoke-static {p4}, Landroid/app/AppOpsManager;->permissionToOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1064
    .local v5, "appOpName":Ljava/lang/String;
    if-eqz p5, :cond_20

    const/4 v1, 0x0

    :goto_1e
    move v6, v1

    goto :goto_22

    :cond_20
    const/4 v1, 0x2

    goto :goto_1e

    .line 1065
    .local v6, "mode":I
    :goto_22
    move-object v1, v0

    .line 2876
    .local v1, "$this$setAppOpPermissionGranted_u24lambda_u2463":Lcom/android/server/permission/access/appop/AppIdAppOpPolicy;
    const/4 v7, 0x0

    .line 1065
    .local v7, "$i$a$-with-PermissionService$setAppOpPermissionGranted$1":I
    invoke-interface {p2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v3

    move-object v2, p1

    move v4, p3

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/permission/access/appop/AppIdAppOpPolicy;->setAppOpMode(Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;I)Z

    .line 1066
    .end local v1    # "$this$setAppOpPermissionGranted_u24lambda_u2463":Lcom/android/server/permission/access/appop/AppIdAppOpPolicy;
    .end local v7    # "$i$a$-with-PermissionService$setAppOpPermissionGranted$1":I
    return-void
.end method

.method private final setPermissionFlagsWithPolicy(Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;I)Z
    .registers 16
    .param p1, "$this$setPermissionFlagsWithPolicy"    # Lcom/android/server/permission/access/MutateStateScope;
    .param p2, "appId"    # I
    .param p3, "userId"    # I
    .param p4, "permissionName"    # Ljava/lang/String;
    .param p5, "deviceId"    # Ljava/lang/String;
    .param p6, "flags"    # I

    .line 1635
    nop

    .line 1636
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/permission/flags/Flags;->deviceAwarePermissionApisEnabled()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 1637
    const-string v0, "default:0"

    invoke-static {p5, v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_4b

    .line 1641
    :cond_10
    sget-object v0, Landroid/permission/PermissionManager;->DEVICE_AWARE_PERMISSIONS:Ljava/util/Set;

    invoke-interface {v0, p4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3c

    .line 1643
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    .line 1644
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is not device aware permission,  set the flags for default device."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1642
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1647
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v0, "$this$setPermissionFlagsWithPolicy_u24lambda_u2496":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v1, 0x0

    .line 1647
    .local v1, "$i$a$-with-PermissionService$setPermissionFlagsWithPolicy$2":I
    move-object v2, v0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    move v7, p6

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->setPermissionFlags(Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;I)Z

    move-result v0

    .end local v0    # "$this$setPermissionFlagsWithPolicy_u24lambda_u2496":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v1    # "$i$a$-with-PermissionService$setPermissionFlagsWithPolicy$2":I
    return v0

    .line 1650
    :cond_3c
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->devicePolicy:Lcom/android/server/permission/access/permission/DevicePermissionPolicy;

    .local v0, "$this$setPermissionFlagsWithPolicy_u24lambda_u2497":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    const/4 v8, 0x0

    .line 1651
    .local v8, "$i$a$-with-PermissionService$setPermissionFlagsWithPolicy$3":I
    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move-object v4, p5

    move v5, p3

    move-object v6, p4

    move v7, p6

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/permission/access/permission/DevicePermissionPolicy;->setPermissionFlags(Lcom/android/server/permission/access/MutateStateScope;ILjava/lang/String;ILjava/lang/String;I)Z

    move-result v0

    .line 1650
    .end local v0    # "$this$setPermissionFlagsWithPolicy_u24lambda_u2497":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    .end local v8    # "$i$a$-with-PermissionService$setPermissionFlagsWithPolicy$3":I
    goto :goto_58

    .line 1639
    :cond_4b
    :goto_4b
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v0, "$this$setPermissionFlagsWithPolicy_u24lambda_u2495":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v7, 0x0

    .line 1639
    .local v7, "$i$a$-with-PermissionService$setPermissionFlagsWithPolicy$1":I
    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p6

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->setPermissionFlags(Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;I)Z

    move-result v0

    .line 1635
    .end local v0    # "$this$setPermissionFlagsWithPolicy_u24lambda_u2495":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v7    # "$i$a$-with-PermissionService$setPermissionFlagsWithPolicy$1":I
    :goto_58
    return v0
.end method

.method private final setRequestedPermissionStates(Lcom/android/server/pm/pkg/PackageState;ILandroid/util/ArrayMap;)V
    .registers 36
    .param p1, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
    .param p2, "userId"    # I
    .param p3, "permissionStates"    # Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/pkg/PackageState;",
            "I",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 844
    const/4 v0, 0x1

    move-object/from16 v14, p0

    iget-object v15, v14, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v15, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/16 v16, 0x0

    .line 292
    .local v16, "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 293
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->stateLock:Ljava/lang/Object;
    invoke-static {v15}, Lcom/android/server/permission/access/AccessCheckingService;->access$getStateLock$p(Lcom/android/server/permission/access/AccessCheckingService;)Ljava/lang/Object;

    move-result-object v17

    monitor-enter v17

    const/16 v18, 0x0

    .line 294
    .local v18, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :try_start_f
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v15}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v1

    if-nez v1, :cond_20

    const-string/jumbo v1, "state"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    goto :goto_20

    .line 293
    .end local v18    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :catchall_1d
    move-exception v0

    goto/16 :goto_20e

    .line 294
    .restart local v18    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_20
    :goto_20
    move-object v13, v1

    .line 295
    .local v13, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    invoke-virtual {v13}, Lcom/android/server/permission/access/AccessState;->toMutable()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v1

    move-object v12, v1

    .line 296
    .local v12, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    new-instance v1, Lcom/android/server/permission/access/MutateStateScope;

    invoke-direct {v1, v13, v12}, Lcom/android/server/permission/access/MutateStateScope;-><init>(Lcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/MutableAccessState;)V

    move-object v11, v1

    .local v11, "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    const/16 v19, 0x0

    .line 845
    .local v19, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$setRequestedPermissionStates$1":I
    move-object/from16 v10, p3

    .local v10, "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    const/16 v20, 0x0

    .line 40
    .local v20, "$i$f$forEachIndexed":I
    const/4 v1, 0x0

    .local v1, "index$iv":I
    invoke-virtual {v10}, Landroid/util/ArrayMap;->size()I

    move-result v9

    move v8, v1

    .end local v1    # "index$iv":I
    .local v8, "index$iv":I
    :goto_38
    if-ge v8, v9, :cond_1e2

    .line 41
    invoke-virtual {v10, v8}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v10, v8}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    check-cast v1, Ljava/lang/String;

    .local v1, "permissionName":Ljava/lang/String;
    move v7, v2

    .local v7, "permissionState":I
    move-object v6, v1

    .end local v1    # "permissionName":Ljava/lang/String;
    .local v6, "permissionName":Ljava/lang/String;
    const/16 v21, 0x0

    .line 846
    .local v21, "$i$a$-forEachIndexed-PermissionService$setRequestedPermissionStates$1$1":I
    packed-switch v7, :pswitch_data_210

    .line 851
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;
    invoke-static {}, Lcom/android/server/permission/access/permission/PermissionService;->access$getLOG_TAG$cp()Ljava/lang/String;

    move-result-object v1

    .line 853
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setRequestedPermissionStates: Unknown permission state "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " for permission "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 850
    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 855
    move/from16 v25, v8

    move/from16 v26, v9

    move-object/from16 v27, v10

    move-object/from16 v28, v11

    move-object/from16 v31, v12

    move-object/from16 v24, v13

    goto/16 :goto_1d3

    .line 858
    :pswitch_80
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9f

    .line 859
    move/from16 v25, v8

    move/from16 v26, v9

    move-object/from16 v27, v10

    move-object/from16 v28, v11

    move-object/from16 v31, v12

    move-object/from16 v24, v13

    goto/16 :goto_1d3

    .line 862
    :cond_9f
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    invoke-static/range {p0 .. p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getPolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    move-result-object v1

    .line 2876
    .local v1, "$this$setRequestedPermissionStates_u24lambda_u2460_u24lambda_u2459_u24lambda_u2458":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v2, 0x0

    .line 862
    .local v2, "$i$a$-with-PermissionService$setRequestedPermissionStates$1$1$permission$1":I
    invoke-virtual {v1, v11}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v3

    invoke-virtual {v3, v6}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/permission/access/permission/Permission;

    .end local v1    # "$this$setRequestedPermissionStates_u24lambda_u2460_u24lambda_u2459_u24lambda_u2458":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v2    # "$i$a$-with-PermissionService$setRequestedPermissionStates$1$1$permission$1":I
    if-nez v3, :cond_be

    move/from16 v25, v8

    move/from16 v26, v9

    move-object/from16 v27, v10

    move-object/from16 v28, v11

    move-object/from16 v31, v12

    move-object/from16 v24, v13

    goto/16 :goto_1d3

    .line 861
    :cond_be
    move-object/from16 v22, v3

    .line 863
    .local v22, "permission":Lcom/android/server/permission/access/permission/Permission;
    nop

    .line 864
    move-object/from16 v1, v22

    .local v1, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v2, 0x0

    .line 78
    .local v2, "$i$f$isDevelopment":I
    move-object v3, v1

    .local v3, "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v4, 0x0

    .line 63
    .local v4, "$i$f$getProtectionFlags":I
    invoke-virtual {v3}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/pm/PermissionInfo;->getProtectionFlags()I

    move-result v5

    .line 78
    .end local v3    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v4    # "$i$f$getProtectionFlags":I
    const/16 v3, 0x20

    invoke-static {v5, v3}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v3

    .line 864
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v2    # "$i$f$isDevelopment":I
    if-nez v3, :cond_15a

    move-object/from16 v1, v22

    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v2, 0x0

    .line 57
    .local v2, "$i$f$isRuntime":I
    move-object v3, v1

    .restart local v3    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v4, 0x0

    .line 48
    .local v4, "$i$f$getProtection":I
    invoke-virtual {v3}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/pm/PermissionInfo;->getProtection()I

    move-result v5

    .line 57
    .end local v3    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v4    # "$i$f$getProtection":I
    if-ne v5, v0, :cond_e7

    move v1, v0

    goto :goto_e8

    :cond_e7
    const/4 v1, 0x0

    .line 864
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v2    # "$i$f$isRuntime":I
    :goto_e8
    if-eqz v1, :cond_ee

    move-object/from16 v23, v6

    goto/16 :goto_15c

    .line 896
    :cond_ee
    move-object/from16 v1, v22

    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v2, 0x0

    .line 66
    .local v2, "$i$f$isAppOp":I
    move-object v4, v1

    .local v4, "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v5, 0x0

    .line 63
    .local v5, "$i$f$getProtectionFlags":I
    invoke-virtual {v4}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Landroid/content/pm/PermissionInfo;->getProtectionFlags()I

    move-result v3

    .line 66
    .end local v4    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v5    # "$i$f$getProtectionFlags":I
    const/16 v4, 0x40

    invoke-static {v3, v4}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v3

    .line 896
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v2    # "$i$f$isAppOp":I
    if-eqz v3, :cond_148

    .line 898
    sget-object v1, Lcom/android/server/pm/PackageInstallerService;->INSTALLER_CHANGEABLE_APP_OP_PERMISSIONS:Ljava/util/Set;

    .line 897
    invoke-interface {v1, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_136

    .line 899
    nop

    .line 900
    nop

    .line 901
    nop

    .line 902
    nop

    .line 903
    nop

    .line 904
    if-ne v7, v0, :cond_115

    move/from16 v24, v0

    goto :goto_117

    :cond_115
    const/16 v24, 0x0

    .line 899
    :goto_117
    move-object/from16 v1, p0

    move-object v2, v11

    move-object/from16 v3, p1

    move/from16 v4, p2

    move-object v5, v6

    move-object/from16 v23, v6

    .end local v6    # "permissionName":Ljava/lang/String;
    .local v23, "permissionName":Ljava/lang/String;
    move/from16 v6, v24

    # invokes: Lcom/android/server/permission/access/permission/PermissionService;->setAppOpPermissionGranted(Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Z)V
    invoke-static/range {v1 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->access$setAppOpPermissionGranted(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Z)V

    move/from16 v29, v7

    move/from16 v25, v8

    move/from16 v26, v9

    move-object/from16 v27, v10

    move-object/from16 v28, v11

    move-object/from16 v31, v12

    move-object/from16 v24, v13

    goto/16 :goto_1d2

    .line 897
    .end local v23    # "permissionName":Ljava/lang/String;
    .restart local v6    # "permissionName":Ljava/lang/String;
    :cond_136
    move-object/from16 v23, v6

    .end local v6    # "permissionName":Ljava/lang/String;
    .restart local v23    # "permissionName":Ljava/lang/String;
    move/from16 v29, v7

    move/from16 v25, v8

    move/from16 v26, v9

    move-object/from16 v27, v10

    move-object/from16 v28, v11

    move-object/from16 v31, v12

    move-object/from16 v24, v13

    goto/16 :goto_1d2

    .line 896
    .end local v23    # "permissionName":Ljava/lang/String;
    .restart local v6    # "permissionName":Ljava/lang/String;
    :cond_148
    move-object/from16 v23, v6

    .end local v6    # "permissionName":Ljava/lang/String;
    .restart local v23    # "permissionName":Ljava/lang/String;
    move/from16 v29, v7

    move/from16 v25, v8

    move/from16 v26, v9

    move-object/from16 v27, v10

    move-object/from16 v28, v11

    move-object/from16 v31, v12

    move-object/from16 v24, v13

    goto/16 :goto_1d2

    .line 864
    .end local v23    # "permissionName":Ljava/lang/String;
    .restart local v6    # "permissionName":Ljava/lang/String;
    :cond_15a
    move-object/from16 v23, v6

    .line 865
    .end local v6    # "permissionName":Ljava/lang/String;
    .restart local v23    # "permissionName":Ljava/lang/String;
    :goto_15c
    nop

    .line 866
    nop

    .line 867
    if-ne v7, v0, :cond_1c4

    .line 869
    nop

    .line 870
    nop

    .line 871
    nop

    .line 872
    nop

    .line 873
    const-string v6, "default:0"

    .line 874
    nop

    .line 875
    nop

    .line 876
    nop

    .line 877
    nop

    .line 878
    const-string/jumbo v24, "setRequestedPermissionStates"

    .line 869
    const/16 v25, 0x1

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v1, p0

    move-object v2, v11

    move-object/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, v23

    move/from16 v29, v7

    .end local v7    # "permissionState":I
    .local v29, "permissionState":I
    move/from16 v7, v25

    move/from16 v25, v8

    .end local v8    # "index$iv":I
    .local v25, "index$iv":I
    move/from16 v8, v26

    move/from16 v26, v9

    move/from16 v9, v27

    move-object/from16 v27, v10

    .end local v10    # "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    .local v27, "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    move/from16 v10, v28

    move-object/from16 v28, v11

    .end local v11    # "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    .local v28, "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    move-object/from16 v11, v24

    # invokes: Lcom/android/server/permission/access/permission/PermissionService;->setRuntimePermissionGranted(Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;ZZZZLjava/lang/String;)V
    invoke-static/range {v1 .. v11}, Lcom/android/server/permission/access/permission/PermissionService;->access$setRuntimePermissionGranted(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;ZZZZLjava/lang/String;)V

    .line 880
    nop

    .line 881
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v3

    .line 882
    nop

    .line 883
    nop

    .line 884
    const-string v6, "default:0"

    .line 885
    nop

    .line 887
    nop

    .line 888
    nop

    .line 889
    nop

    .line 890
    nop

    .line 891
    const-string/jumbo v24, "setRequestedPermissionStates"

    .line 892
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v30

    .line 880
    const/16 v7, 0x48

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, v28

    move/from16 v4, p2

    move-object/from16 v5, v23

    move-object/from16 v31, v12

    .end local v12    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v31, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    move-object/from16 v12, v24

    move-object/from16 v24, v13

    .end local v13    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .local v24, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    move-object/from16 v13, v30

    # invokes: Lcom/android/server/permission/access/permission/PermissionService;->updatePermissionFlags(Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;IIZZZLjava/lang/String;Ljava/lang/String;)V
    invoke-static/range {v1 .. v13}, Lcom/android/server/permission/access/permission/PermissionService;->access$updatePermissionFlags(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;IIZZZLjava/lang/String;Ljava/lang/String;)V

    goto :goto_1d2

    .line 867
    .end local v24    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .end local v25    # "index$iv":I
    .end local v27    # "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    .end local v28    # "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    .end local v29    # "permissionState":I
    .end local v31    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v7    # "permissionState":I
    .restart local v8    # "index$iv":I
    .restart local v10    # "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    .restart local v11    # "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    .restart local v12    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v13    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    :cond_1c4
    move/from16 v29, v7

    move/from16 v25, v8

    move/from16 v26, v9

    move-object/from16 v27, v10

    move-object/from16 v28, v11

    move-object/from16 v31, v12

    move-object/from16 v24, v13

    .line 908
    .end local v7    # "permissionState":I
    .end local v8    # "index$iv":I
    .end local v10    # "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    .end local v11    # "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    .end local v12    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v13    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .restart local v24    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .restart local v25    # "index$iv":I
    .restart local v27    # "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    .restart local v28    # "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    .restart local v29    # "permissionState":I
    .restart local v31    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    :goto_1d2
    nop

    .line 41
    .end local v21    # "$i$a$-forEachIndexed-PermissionService$setRequestedPermissionStates$1$1":I
    .end local v22    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local v23    # "permissionName":Ljava/lang/String;
    .end local v29    # "permissionState":I
    :goto_1d3
    nop

    .line 40
    add-int/lit8 v8, v25, 0x1

    move-object/from16 v13, v24

    move/from16 v9, v26

    move-object/from16 v10, v27

    move-object/from16 v11, v28

    move-object/from16 v12, v31

    .end local v25    # "index$iv":I
    .restart local v8    # "index$iv":I
    goto/16 :goto_38

    .end local v24    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .end local v27    # "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    .end local v28    # "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    .end local v31    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v10    # "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    .restart local v11    # "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    .restart local v12    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v13    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    :cond_1e2
    move/from16 v25, v8

    move-object/from16 v27, v10

    move-object/from16 v28, v11

    move-object/from16 v31, v12

    move-object/from16 v24, v13

    .line 43
    .end local v8    # "index$iv":I
    .end local v10    # "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    .end local v11    # "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    .end local v12    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v13    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .restart local v24    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .restart local v27    # "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    .restart local v28    # "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    .restart local v31    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    nop

    .line 909
    .end local v20    # "$i$f$forEachIndexed":I
    .end local v27    # "$this$forEachIndexed$iv":Landroid/util/ArrayMap;
    nop

    .line 296
    .end local v19    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$setRequestedPermissionStates$1":I
    .end local v28    # "$this$setRequestedPermissionStates_u24lambda_u2460":Lcom/android/server/permission/access/MutateStateScope;
    nop

    .line 297
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->persistence:Lcom/android/server/permission/access/AccessPersistence;
    invoke-static {v15}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPersistence$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPersistence;

    move-result-object v0

    move-object/from16 v1, v31

    .end local v31    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v1, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    invoke-virtual {v0, v1}, Lcom/android/server/permission/access/AccessPersistence;->write(Lcom/android/server/permission/access/AccessState;)V

    .line 298
    invoke-static {v15, v1}, Lcom/android/server/permission/access/AccessCheckingService;->access$setState$p(Lcom/android/server/permission/access/AccessCheckingService;Lcom/android/server/permission/access/AccessState;)V

    .line 299
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->policy:Lcom/android/server/permission/access/AccessPolicy;
    invoke-static {v15}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPolicy$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPolicy;

    move-result-object v0

    .line 3027
    .local v0, "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    const/4 v2, 0x0

    .line 299
    .local v2, "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    new-instance v3, Lcom/android/server/permission/access/GetStateScope;

    invoke-direct {v3, v1}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    invoke-virtual {v0, v3}, Lcom/android/server/permission/access/AccessPolicy;->onStateMutated(Lcom/android/server/permission/access/GetStateScope;)V

    .line 300
    .end local v0    # "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    .end local v2    # "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    nop

    .end local v1    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v18    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v24    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_20b
    .catchall {:try_start_f .. :try_end_20b} :catchall_1d

    .line 293
    monitor-exit v17

    .line 301
    nop

    .line 910
    .end local v15    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v16    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    return-void

    .line 293
    .restart local v15    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v16    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :goto_20e
    monitor-exit v17

    throw v0

    :pswitch_data_210
    .packed-switch 0x1
        :pswitch_80
        :pswitch_80
    .end packed-switch
.end method

.method private final setRuntimePermissionGranted(Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;ZZZZLjava/lang/String;)V
    .registers 30
    .param p1, "$this$setRuntimePermissionGranted"    # Lcom/android/server/permission/access/MutateStateScope;
    .param p2, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
    .param p3, "userId"    # I
    .param p4, "permissionName"    # Ljava/lang/String;
    .param p5, "deviceId"    # Ljava/lang/String;
    .param p6, "isGranted"    # Z
    .param p7, "canManageRolePermission"    # Z
    .param p8, "overridePolicyFixed"    # Z
    .param p9, "reportError"    # Z
    .param p10, "methodName"    # Ljava/lang/String;

    .line 924
    move-object/from16 v7, p0

    move-object/from16 v8, p4

    move/from16 v9, p6

    move-object/from16 v10, p10

    iget-object v0, v7, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v0, "$this$setRuntimePermissionGranted_u24lambda_u2461":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v1, 0x0

    .line 924
    .local v1, "$i$a$-with-PermissionService$setRuntimePermissionGranted$permission$1":I
    move-object/from16 v11, p1

    invoke-virtual {v0, v11}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v2

    invoke-virtual {v2, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/android/server/permission/access/permission/Permission;

    .line 925
    .end local v0    # "$this$setRuntimePermissionGranted_u24lambda_u2461":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v1    # "$i$a$-with-PermissionService$setRuntimePermissionGranted$permission$1":I
    .local v12, "permission":Lcom/android/server/permission/access/permission/Permission;
    if-nez v12, :cond_34

    .line 926
    if-nez p9, :cond_1d

    .line 929
    return-void

    .line 927
    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown permission "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 932
    :cond_34
    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v0

    .line 933
    .local v13, "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v14

    .line 934
    .local v14, "packageName":Ljava/lang/String;
    nop

    .line 935
    move-object v0, v12

    .local v0, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v1, 0x0

    .line 78
    .local v1, "$i$f$isDevelopment":I
    move-object v2, v0

    .local v2, "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 63
    .local v3, "$i$f$getProtectionFlags":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/pm/PermissionInfo;->getProtectionFlags()I

    move-result v2

    .line 78
    .end local v2    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$getProtectionFlags":I
    const/16 v3, 0x20

    invoke-static {v2, v3}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0

    .line 935
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v1    # "$i$f$isDevelopment":I
    const-string v6, " to package "

    const-string v5, "Permission "

    const/4 v4, 0x1

    if-nez v0, :cond_110

    .line 936
    move-object v0, v12

    .restart local v0    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v1, 0x0

    .line 114
    .local v1, "$i$f$isRole":I
    move-object v2, v0

    .restart local v2    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 63
    .restart local v3    # "$i$f$getProtectionFlags":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/content/pm/PermissionInfo;->getProtectionFlags()I

    move-result v2

    .line 114
    .end local v2    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$getProtectionFlags":I
    const/high16 v3, 0x4000000

    invoke-static {v2, v3}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0

    .line 936
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v1    # "$i$f$isRole":I
    if-eqz v0, :cond_8d

    .line 937
    if-nez p7, :cond_110

    .line 938
    if-nez p9, :cond_73

    .line 941
    return-void

    .line 939
    :cond_73
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is managed by role"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 944
    :cond_8d
    move-object v0, v12

    .restart local v0    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v1, 0x0

    .line 57
    .local v1, "$i$f$isRuntime":I
    move-object v2, v0

    .restart local v2    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 48
    .local v3, "$i$f$getProtection":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/content/pm/PermissionInfo;->getProtection()I

    move-result v2

    .line 57
    .end local v2    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$getProtection":I
    if-ne v2, v4, :cond_9d

    move v0, v4

    goto :goto_9e

    :cond_9d
    const/4 v0, 0x0

    .line 944
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v1    # "$i$f$isRuntime":I
    :goto_9e
    if-eqz v0, :cond_eb

    .line 945
    invoke-interface {v13}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    const/16 v1, 0x17

    if-ge v0, v1, :cond_a9

    .line 948
    return-void

    .line 950
    :cond_a9
    nop

    .line 951
    if-eqz v9, :cond_110

    .line 952
    invoke-interface/range {p2 .. p3}, Lcom/android/server/pm/pkg/PackageState;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserState;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageUserState;->isInstantApp()Z

    move-result v0

    if-eqz v0, :cond_110

    .line 953
    move-object v0, v12

    .restart local v0    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v1, 0x0

    .line 87
    .local v1, "$i$f$isInstant":I
    move-object v2, v0

    .restart local v2    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 63
    .local v3, "$i$f$getProtectionFlags":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/content/pm/PermissionInfo;->getProtectionFlags()I

    move-result v2

    .line 87
    .end local v2    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$getProtectionFlags":I
    const/16 v3, 0x1000

    invoke-static {v2, v3}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0

    .line 953
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v1    # "$i$f$isInstant":I
    if-nez v0, :cond_110

    .line 955
    if-nez p9, :cond_cd

    .line 961
    return-void

    .line 956
    :cond_cd
    new-instance v0, Ljava/lang/SecurityException;

    .line 957
    nop

    .line 958
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot grant non-instant permission "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 956
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 965
    :cond_eb
    if-nez p9, :cond_ee

    .line 971
    return-void

    .line 966
    :cond_ee
    new-instance v0, Ljava/lang/SecurityException;

    .line 967
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " requested by package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is not a changeable permission type"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 966
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 975
    :cond_110
    invoke-interface/range {p2 .. p2}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v16

    .line 976
    .local v16, "appId":I
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    move/from16 v3, p3

    move v15, v4

    move-object/from16 v4, p4

    move-object v15, v5

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/permission/access/permission/PermissionService;->getPermissionFlagsWithPolicy(Lcom/android/server/permission/access/GetStateScope;IILjava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 978
    .local v5, "oldFlags":I
    invoke-interface {v13}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_151

    if-nez v5, :cond_151

    .line 979
    if-eqz p9, :cond_150

    .line 981
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    .line 982
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " isn\'t requested by package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 980
    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 985
    :cond_150
    return-void

    .line 988
    :cond_151
    const/16 v0, 0x100

    invoke-static {v5, v0}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0

    const-string v1, " for package "

    if-eqz v0, :cond_17e

    .line 989
    if-eqz p9, :cond_17d

    .line 991
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    .line 992
    nop

    .line 993
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": Cannot change system fixed permission "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 990
    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 996
    :cond_17d
    return-void

    .line 999
    :cond_17e
    const/16 v0, 0x80

    invoke-static {v5, v0}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0

    if-eqz v0, :cond_1ab

    if-nez p8, :cond_1ab

    .line 1000
    if-eqz p9, :cond_1aa

    .line 1002
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    .line 1003
    nop

    .line 1004
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": Cannot change policy fixed permission "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1001
    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1007
    :cond_1aa
    return-void

    .line 1010
    :cond_1ab
    if-eqz v9, :cond_1d8

    const/high16 v0, 0x40000

    invoke-static {v5, v0}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0

    if-eqz v0, :cond_1d8

    .line 1011
    if-eqz p9, :cond_1d7

    .line 1013
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    .line 1014
    nop

    .line 1015
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": Cannot grant hard-restricted non-exempt permission "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1012
    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1018
    :cond_1d7
    return-void

    .line 1021
    :cond_1d8
    if-eqz v9, :cond_205

    const/high16 v0, 0x80000

    invoke-static {v5, v0}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0

    if-eqz v0, :cond_205

    .line 1022
    if-eqz p9, :cond_204

    .line 1024
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    .line 1025
    nop

    .line 1026
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": Cannot grant soft-restricted non-exempt permission "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1023
    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1029
    :cond_204
    return-void

    .line 1032
    :cond_205
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v0, v5, v9}, Lcom/android/server/permission/access/permission/PermissionFlags;->updateRuntimePermissionGranted(IZ)I

    move-result v15

    .line 1033
    .local v15, "newFlags":I
    if-ne v5, v15, :cond_20e

    .line 1034
    return-void

    .line 1037
    :cond_20e
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v18, v5

    .end local v5    # "oldFlags":I
    .local v18, "oldFlags":I
    move-object/from16 v5, p5

    move v6, v15

    invoke-direct/range {v0 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->setPermissionFlagsWithPolicy(Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;I)Z

    .line 1039
    move-object v0, v12

    .restart local v0    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v1, 0x0

    .line 57
    .local v1, "$i$f$isRuntime":I
    move-object v2, v0

    .restart local v2    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 48
    .local v3, "$i$f$getProtection":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/pm/PermissionInfo;->getProtection()I

    move-result v2

    .line 57
    .end local v2    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$getProtection":I
    const/4 v3, 0x1

    if-ne v2, v3, :cond_232

    move/from16 v17, v3

    goto :goto_234

    :cond_232
    const/16 v17, 0x0

    .line 1039
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v1    # "$i$f$isRuntime":I
    :goto_234
    if-eqz v17, :cond_25f

    .line 1041
    if-eqz v9, :cond_23b

    .line 1042
    const/16 v0, 0x4db

    goto :goto_23d

    .line 1044
    :cond_23b
    const/16 v0, 0x4dd

    .line 1041
    :goto_23d
    nop

    .line 1040
    nop

    .line 1047
    .local v0, "action":I
    new-instance v1, Landroid/metrics/LogMaker;

    invoke-direct {v1, v0}, Landroid/metrics/LogMaker;-><init>(I)V

    move-object v2, v1

    .local v2, "$this$setRuntimePermissionGranted_u24lambda_u2462":Landroid/metrics/LogMaker;
    const/4 v3, 0x0

    .line 1048
    .local v3, "$i$a$-apply-PermissionService$setRuntimePermissionGranted$log$1":I
    invoke-virtual {v2, v14}, Landroid/metrics/LogMaker;->setPackageName(Ljava/lang/String;)Landroid/metrics/LogMaker;

    .line 1049
    const/16 v4, 0x4d9

    invoke-virtual {v2, v4, v8}, Landroid/metrics/LogMaker;->addTaggedData(ILjava/lang/Object;)Landroid/metrics/LogMaker;

    .line 1050
    nop

    .line 1047
    .end local v2    # "$this$setRuntimePermissionGranted_u24lambda_u2462":Landroid/metrics/LogMaker;
    .end local v3    # "$i$a$-apply-PermissionService$setRuntimePermissionGranted$log$1":I
    nop

    .line 1046
    nop

    .line 1051
    .local v1, "log":Landroid/metrics/LogMaker;
    iget-object v2, v7, Lcom/android/server/permission/access/permission/PermissionService;->metricsLogger:Lcom/android/internal/logging/MetricsLogger;

    if-nez v2, :cond_25c

    const-string/jumbo v2, "metricsLogger"

    invoke-static {v2}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_25c
    invoke-virtual {v2, v1}, Lcom/android/internal/logging/MetricsLogger;->write(Landroid/metrics/LogMaker;)V

    .line 1053
    .end local v0    # "action":I
    .end local v1    # "log":Landroid/metrics/LogMaker;
    :cond_25f
    return-void
.end method

.method private final setRuntimePermissionGranted(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V
    .registers 40
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .param p3, "permissionName"    # Ljava/lang/String;
    .param p4, "deviceId"    # Ljava/lang/String;
    .param p5, "isGranted"    # Z
    .param p6, "skipKillUid"    # Z
    .param p7, "revokeReason"    # Ljava/lang/String;

    .line 739
    move-object/from16 v12, p0

    move-object/from16 v13, p1

    move/from16 v14, p2

    move-object/from16 v15, p7

    if-eqz p5, :cond_e

    const-string/jumbo v0, "grantRuntimePermission"

    goto :goto_11

    :cond_e
    const-string/jumbo v0, "revokeRuntimePermission"

    :goto_11
    move-object v11, v0

    .line 740
    .local v11, "methodName":Ljava/lang/String;
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v10

    .line 742
    .local v10, "callingUid":I
    nop

    .line 743
    nop

    .line 742
    nop

    .line 741
    const/4 v0, 0x0

    move/from16 v16, v0

    .line 747
    .local v16, "isDebugEnabled":Z
    nop

    .line 748
    nop

    .line 764
    iget-object v1, v12, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    if-nez v1, :cond_29

    const-string/jumbo v1, "userManagerInternal"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_29
    invoke-virtual {v1, v14}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v1

    if-nez v1, :cond_49

    .line 765
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": Unknown user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 766
    return-void

    .line 769
    :cond_49
    nop

    .line 770
    nop

    .line 771
    nop

    .line 772
    nop

    .line 773
    nop

    .line 769
    const/4 v1, 0x1

    invoke-direct {v12, v14, v1, v1, v11}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfCrossUserPermission(IZZLjava/lang/String;)V

    .line 776
    if-eqz p5, :cond_57

    .line 777
    const-string v3, "android.permission.GRANT_RUNTIME_PERMISSIONS"

    goto :goto_59

    .line 779
    :cond_57
    const-string v3, "android.permission.REVOKE_RUNTIME_PERMISSIONS"

    .line 776
    :goto_59
    nop

    .line 775
    move-object v7, v3

    .line 781
    .local v7, "enforcedPermissionName":Ljava/lang/String;
    iget-object v3, v12, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    invoke-virtual {v3, v7, v11}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 783
    new-instance v3, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    move-object v6, v3

    .line 785
    .local v6, "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    iget-object v3, v12, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v3, :cond_71

    const-string/jumbo v3, "packageManagerInternal"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 787
    :cond_71
    nop

    .line 788
    nop

    .line 786
    const/4 v4, 0x7

    invoke-virtual {v3, v4, v0}, Landroid/content/pm/PackageManagerInternal;->getKnownPackageNames(II)[Ljava/lang/String;

    move-result-object v3

    .line 790
    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/collections/ArraysKt;->first([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 784
    move-object v5, v3

    .line 791
    .local v5, "permissionControllerPackageName":Ljava/lang/String;
    const/4 v3, 0x0

    .line 792
    .local v3, "permissionControllerPackageState":Ljava/lang/Object;
    iget-object v4, v12, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v4, :cond_8b

    const-string/jumbo v4, "packageManagerLocal"

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_8b
    invoke-interface {v4}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v4

    move-object v8, v4

    .local v8, "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v9, 0x0

    .line 793
    .local v9, "$i$a$-use-PermissionService$setRuntimePermissionGranted$1":I
    nop

    .line 794
    :try_start_92
    invoke-direct {v12, v8, v10, v14}, Lcom/android/server/permission/access/permission/PermissionService;->filtered(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;II)Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v1
    :try_end_96
    .catchall {:try_start_92 .. :try_end_96} :catchall_1cf

    move-object/from16 v18, v1

    .line 2876
    .local v18, "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    const/16 v19, 0x0

    .line 794
    .local v19, "$i$a$-use-PermissionService$setRuntimePermissionGranted$1$1":I
    move-object/from16 v0, v18

    .end local v18    # "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .local v0, "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    :try_start_9c
    invoke-interface {v0, v13}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v2
    :try_end_a0
    .catchall {:try_start_9c .. :try_end_a0} :catchall_1dc

    .end local v0    # "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .end local v19    # "$i$a$-use-PermissionService$setRuntimePermissionGranted$1$1":I
    const/4 v0, 0x0

    :try_start_a1
    invoke-static {v1, v0}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 793
    iput-object v2, v6, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 795
    nop

    .line 796
    invoke-direct {v12, v8, v5}, Lcom/android/server/permission/access/permission/PermissionService;->getPackageState(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v0
    :try_end_ab
    .catchall {:try_start_a1 .. :try_end_ab} :catchall_1cf

    .line 795
    move-object/from16 v19, v0

    .line 797
    .end local v3    # "permissionControllerPackageState":Ljava/lang/Object;
    .local v19, "permissionControllerPackageState":Ljava/lang/Object;
    nop

    .end local v8    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v9    # "$i$a$-use-PermissionService$setRuntimePermissionGranted$1":I
    :try_start_ae
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_b0
    .catchall {:try_start_ae .. :try_end_b0} :catchall_1c0

    .line 792
    const/4 v0, 0x0

    invoke-static {v4, v0}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 798
    iget-object v1, v6, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/pm/pkg/PackageState;

    if-eqz v1, :cond_bf

    invoke-interface {v1}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v1

    goto :goto_c0

    :cond_bf
    move-object v1, v0

    :goto_c0
    move-object/from16 v18, v1

    .line 802
    .local v18, "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    if-nez v18, :cond_de

    .line 803
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": Unknown package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 804
    return-void

    .line 808
    :cond_de
    invoke-direct {v12, v10}, Lcom/android/server/permission/access/permission/PermissionService;->isRootOrSystemUid(I)Z

    move-result v1

    if-nez v1, :cond_f4

    .line 809
    invoke-static {v10}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v1

    invoke-static/range {v19 .. v19}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface/range {v19 .. v19}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v2

    if-ne v1, v2, :cond_f2

    goto :goto_f4

    :cond_f2
    const/4 v8, 0x0

    goto :goto_f5

    :cond_f4
    :goto_f4
    const/4 v8, 0x1

    .line 807
    :goto_f5
    nop

    .line 811
    .local v8, "canManageRolePermission":Z
    iget-object v1, v12, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    .line 812
    const-string v2, "android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY"

    .line 811
    invoke-virtual {v1, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_102

    const/4 v9, 0x1

    goto :goto_103

    :cond_102
    const/4 v9, 0x0

    .line 810
    :goto_103
    nop

    .line 815
    .local v9, "overridePolicyFixed":Z
    iget-object v4, v12, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v4, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/16 v17, 0x0

    .line 292
    .local v17, "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 293
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->stateLock:Ljava/lang/Object;
    invoke-static {v4}, Lcom/android/server/permission/access/AccessCheckingService;->access$getStateLock$p(Lcom/android/server/permission/access/AccessCheckingService;)Ljava/lang/Object;

    move-result-object v20

    monitor-enter v20

    const/16 v21, 0x0

    .line 294
    .local v21, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :try_start_110
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v4}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v1
    :try_end_114
    .catchall {:try_start_110 .. :try_end_114} :catchall_1b2

    if-nez v1, :cond_12c

    :try_start_116
    const-string/jumbo v1, "state"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    :try_end_11c
    .catchall {:try_start_116 .. :try_end_11c} :catchall_11e

    move-object v1, v0

    goto :goto_12c

    .line 293
    .end local v21    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :catchall_11e
    move-exception v0

    move-object v2, v4

    move-object/from16 v28, v5

    move-object/from16 v29, v6

    move-object/from16 v30, v7

    move/from16 v31, v10

    move-object/from16 v23, v11

    goto/16 :goto_1be

    .line 294
    .restart local v21    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_12c
    :goto_12c
    move-object v3, v1

    .line 295
    .local v3, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    :try_start_12d
    invoke-virtual {v3}, Lcom/android/server/permission/access/AccessState;->toMutable()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v1

    move-object v2, v1

    .line 296
    .local v2, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    new-instance v1, Lcom/android/server/permission/access/MutateStateScope;

    invoke-direct {v1, v3, v2}, Lcom/android/server/permission/access/MutateStateScope;-><init>(Lcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/MutableAccessState;)V

    .local v1, "$this$setRuntimePermissionGranted_u24lambda_u2457":Lcom/android/server/permission/access/MutateStateScope;
    const/16 v22, 0x0

    .line 816
    .local v22, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$setRuntimePermissionGranted$2":I
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->onPermissionFlagsChangedListener:Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;
    invoke-static/range {p0 .. p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getOnPermissionFlagsChangedListener$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;

    move-result-object v23
    :try_end_13d
    .catchall {:try_start_12d .. :try_end_13d} :catchall_1b2

    if-nez v23, :cond_146

    :try_start_13f
    const-string/jumbo v23, "onPermissionFlagsChangedListener"

    invoke-static/range {v23 .. v23}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_148

    :cond_146
    move-object/from16 v0, v23

    .local v0, "$this$setRuntimePermissionGranted_u24lambda_u2457_u24lambda_u2456":Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;
    :goto_148
    const/16 v23, 0x0

    .line 817
    .local v23, "$i$a$-with-PermissionService$setRuntimePermissionGranted$2$1":I
    if-eqz p6, :cond_14f

    .line 818
    invoke-virtual {v0, v1}, Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;->skipKillRuntimePermissionRevokedUids(Lcom/android/server/permission/access/MutateStateScope;)V

    .line 820
    :cond_14f
    if-eqz v15, :cond_154

    .line 821
    invoke-virtual {v0, v1, v15}, Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;->addKillRuntimePermissionRevokedUidsReason(Lcom/android/server/permission/access/MutateStateScope;Ljava/lang/String;)V
    :try_end_154
    .catchall {:try_start_13f .. :try_end_154} :catchall_11e

    .line 823
    :cond_154
    nop

    .line 816
    .end local v0    # "$this$setRuntimePermissionGranted_u24lambda_u2457_u24lambda_u2456":Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;
    .end local v23    # "$i$a$-with-PermissionService$setRuntimePermissionGranted$2$1":I
    nop

    .line 825
    nop

    .line 826
    :try_start_157
    iget-object v0, v6, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/pm/pkg/PackageState;
    :try_end_15b
    .catchall {:try_start_157 .. :try_end_15b} :catchall_1b2

    .line 827
    nop

    .line 828
    nop

    .line 829
    nop

    .line 830
    nop

    .line 831
    nop

    .line 832
    nop

    .line 833
    nop

    .line 834
    nop

    .line 825
    const/16 v23, 0x1

    move-object/from16 v24, v1

    .end local v1    # "$this$setRuntimePermissionGranted_u24lambda_u2457":Lcom/android/server/permission/access/MutateStateScope;
    .local v24, "$this$setRuntimePermissionGranted_u24lambda_u2457":Lcom/android/server/permission/access/MutateStateScope;
    move-object/from16 v1, p0

    move-object/from16 v25, v2

    .end local v2    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v25, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    move-object/from16 v2, v24

    move-object/from16 v26, v3

    .end local v3    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .local v26, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    move-object v3, v0

    move-object/from16 v27, v4

    .end local v4    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .local v27, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    move/from16 v4, p2

    move-object/from16 v28, v5

    .end local v5    # "permissionControllerPackageName":Ljava/lang/String;
    .local v28, "permissionControllerPackageName":Ljava/lang/String;
    move-object/from16 v5, p3

    move-object/from16 v29, v6

    .end local v6    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .local v29, "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    move-object/from16 v6, p4

    move-object/from16 v30, v7

    .end local v7    # "enforcedPermissionName":Ljava/lang/String;
    .local v30, "enforcedPermissionName":Ljava/lang/String;
    move/from16 v7, p5

    move/from16 v31, v10

    .end local v10    # "callingUid":I
    .local v31, "callingUid":I
    move/from16 v10, v23

    move-object/from16 v23, v11

    .end local v11    # "methodName":Ljava/lang/String;
    .local v23, "methodName":Ljava/lang/String;
    :try_start_186
    # invokes: Lcom/android/server/permission/access/permission/PermissionService;->setRuntimePermissionGranted(Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;ZZZZLjava/lang/String;)V
    invoke-static/range {v1 .. v11}, Lcom/android/server/permission/access/permission/PermissionService;->access$setRuntimePermissionGranted(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;ZZZZLjava/lang/String;)V

    .line 836
    nop

    .line 296
    .end local v22    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$setRuntimePermissionGranted$2":I
    .end local v24    # "$this$setRuntimePermissionGranted_u24lambda_u2457":Lcom/android/server/permission/access/MutateStateScope;
    nop

    .line 297
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->persistence:Lcom/android/server/permission/access/AccessPersistence;
    invoke-static/range {v27 .. v27}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPersistence$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPersistence;

    move-result-object v0

    move-object/from16 v1, v25

    .end local v25    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v1, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    invoke-virtual {v0, v1}, Lcom/android/server/permission/access/AccessPersistence;->write(Lcom/android/server/permission/access/AccessState;)V
    :try_end_194
    .catchall {:try_start_186 .. :try_end_194} :catchall_1ae

    .line 298
    move-object/from16 v2, v27

    .end local v27    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .local v2, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    :try_start_196
    invoke-static {v2, v1}, Lcom/android/server/permission/access/AccessCheckingService;->access$setState$p(Lcom/android/server/permission/access/AccessCheckingService;Lcom/android/server/permission/access/AccessState;)V

    .line 299
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->policy:Lcom/android/server/permission/access/AccessPolicy;
    invoke-static {v2}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPolicy$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPolicy;

    move-result-object v0

    .line 3007
    .local v0, "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    const/4 v3, 0x0

    .line 299
    .local v3, "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    new-instance v4, Lcom/android/server/permission/access/GetStateScope;

    invoke-direct {v4, v1}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    invoke-virtual {v0, v4}, Lcom/android/server/permission/access/AccessPolicy;->onStateMutated(Lcom/android/server/permission/access/GetStateScope;)V

    .line 300
    .end local v0    # "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    .end local v3    # "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    nop

    .end local v1    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v21    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v26    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_1a9
    .catchall {:try_start_196 .. :try_end_1a9} :catchall_1ac

    .line 293
    monitor-exit v20

    .line 301
    nop

    .line 837
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v17    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    return-void

    .line 293
    .restart local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v17    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :catchall_1ac
    move-exception v0

    goto :goto_1be

    .end local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v27    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    :catchall_1ae
    move-exception v0

    move-object/from16 v2, v27

    .end local v27    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    goto :goto_1be

    .end local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v23    # "methodName":Ljava/lang/String;
    .end local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .end local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v30    # "enforcedPermissionName":Ljava/lang/String;
    .end local v31    # "callingUid":I
    .restart local v4    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v5    # "permissionControllerPackageName":Ljava/lang/String;
    .restart local v6    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v7    # "enforcedPermissionName":Ljava/lang/String;
    .restart local v10    # "callingUid":I
    .restart local v11    # "methodName":Ljava/lang/String;
    :catchall_1b2
    move-exception v0

    move-object v2, v4

    move-object/from16 v28, v5

    move-object/from16 v29, v6

    move-object/from16 v30, v7

    move/from16 v31, v10

    move-object/from16 v23, v11

    .end local v4    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v5    # "permissionControllerPackageName":Ljava/lang/String;
    .end local v6    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v7    # "enforcedPermissionName":Ljava/lang/String;
    .end local v10    # "callingUid":I
    .end local v11    # "methodName":Ljava/lang/String;
    .restart local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v23    # "methodName":Ljava/lang/String;
    .restart local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .restart local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v30    # "enforcedPermissionName":Ljava/lang/String;
    .restart local v31    # "callingUid":I
    :goto_1be
    monitor-exit v20

    throw v0

    .line 792
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v8    # "canManageRolePermission":Z
    .end local v9    # "overridePolicyFixed":Z
    .end local v17    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local v18    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v23    # "methodName":Ljava/lang/String;
    .end local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .end local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v30    # "enforcedPermissionName":Ljava/lang/String;
    .end local v31    # "callingUid":I
    .restart local v5    # "permissionControllerPackageName":Ljava/lang/String;
    .restart local v6    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v7    # "enforcedPermissionName":Ljava/lang/String;
    .restart local v10    # "callingUid":I
    .restart local v11    # "methodName":Ljava/lang/String;
    :catchall_1c0
    move-exception v0

    move-object/from16 v28, v5

    move-object/from16 v29, v6

    move-object/from16 v30, v7

    move/from16 v31, v10

    move-object/from16 v23, v11

    move-object v1, v0

    move-object/from16 v3, v19

    .end local v5    # "permissionControllerPackageName":Ljava/lang/String;
    .end local v6    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v7    # "enforcedPermissionName":Ljava/lang/String;
    .end local v10    # "callingUid":I
    .end local v11    # "methodName":Ljava/lang/String;
    .restart local v23    # "methodName":Ljava/lang/String;
    .restart local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .restart local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v30    # "enforcedPermissionName":Ljava/lang/String;
    .restart local v31    # "callingUid":I
    goto :goto_1f1

    .end local v19    # "permissionControllerPackageState":Ljava/lang/Object;
    .end local v23    # "methodName":Ljava/lang/String;
    .end local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .end local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v30    # "enforcedPermissionName":Ljava/lang/String;
    .end local v31    # "callingUid":I
    .local v3, "permissionControllerPackageState":Ljava/lang/Object;
    .restart local v5    # "permissionControllerPackageName":Ljava/lang/String;
    .restart local v6    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v7    # "enforcedPermissionName":Ljava/lang/String;
    .restart local v10    # "callingUid":I
    .restart local v11    # "methodName":Ljava/lang/String;
    :catchall_1cf
    move-exception v0

    move-object/from16 v28, v5

    move-object/from16 v29, v6

    move-object/from16 v30, v7

    move/from16 v31, v10

    move-object/from16 v23, v11

    move-object v1, v0

    .end local v5    # "permissionControllerPackageName":Ljava/lang/String;
    .end local v6    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v7    # "enforcedPermissionName":Ljava/lang/String;
    .end local v10    # "callingUid":I
    .end local v11    # "methodName":Ljava/lang/String;
    .restart local v23    # "methodName":Ljava/lang/String;
    .restart local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .restart local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v30    # "enforcedPermissionName":Ljava/lang/String;
    .restart local v31    # "callingUid":I
    goto :goto_1f1

    .line 794
    .end local v23    # "methodName":Ljava/lang/String;
    .end local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .end local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v30    # "enforcedPermissionName":Ljava/lang/String;
    .end local v31    # "callingUid":I
    .restart local v5    # "permissionControllerPackageName":Ljava/lang/String;
    .restart local v6    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v7    # "enforcedPermissionName":Ljava/lang/String;
    .local v8, "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .local v9, "$i$a$-use-PermissionService$setRuntimePermissionGranted$1":I
    .restart local v10    # "callingUid":I
    .restart local v11    # "methodName":Ljava/lang/String;
    :catchall_1dc
    move-exception v0

    move-object/from16 v28, v5

    move-object/from16 v29, v6

    move-object/from16 v30, v7

    move/from16 v31, v10

    move-object/from16 v23, v11

    move-object v2, v0

    .end local v3    # "permissionControllerPackageState":Ljava/lang/Object;
    .end local v5    # "permissionControllerPackageName":Ljava/lang/String;
    .end local v6    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v7    # "enforcedPermissionName":Ljava/lang/String;
    .end local v8    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v9    # "$i$a$-use-PermissionService$setRuntimePermissionGranted$1":I
    .end local v10    # "callingUid":I
    .end local v11    # "methodName":Ljava/lang/String;
    .end local v16    # "isDebugEnabled":Z
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userId":I
    .end local p3    # "permissionName":Ljava/lang/String;
    .end local p4    # "deviceId":Ljava/lang/String;
    .end local p5    # "isGranted":Z
    .end local p6    # "skipKillUid":Z
    .end local p7    # "revokeReason":Ljava/lang/String;
    :try_start_1e8
    throw v2
    :try_end_1e9
    .catchall {:try_start_1e8 .. :try_end_1e9} :catchall_1e9

    .restart local v3    # "permissionControllerPackageState":Ljava/lang/Object;
    .restart local v8    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v9    # "$i$a$-use-PermissionService$setRuntimePermissionGranted$1":I
    .restart local v16    # "isDebugEnabled":Z
    .restart local v23    # "methodName":Ljava/lang/String;
    .restart local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .restart local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v30    # "enforcedPermissionName":Ljava/lang/String;
    .restart local v31    # "callingUid":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userId":I
    .restart local p3    # "permissionName":Ljava/lang/String;
    .restart local p4    # "deviceId":Ljava/lang/String;
    .restart local p5    # "isGranted":Z
    .restart local p6    # "skipKillUid":Z
    .restart local p7    # "revokeReason":Ljava/lang/String;
    :catchall_1e9
    move-exception v0

    move-object v5, v0

    :try_start_1eb
    invoke-static {v1, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .end local v3    # "permissionControllerPackageState":Ljava/lang/Object;
    .end local v16    # "isDebugEnabled":Z
    .end local v23    # "methodName":Ljava/lang/String;
    .end local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .end local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v30    # "enforcedPermissionName":Ljava/lang/String;
    .end local v31    # "callingUid":I
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userId":I
    .end local p3    # "permissionName":Ljava/lang/String;
    .end local p4    # "deviceId":Ljava/lang/String;
    .end local p5    # "isGranted":Z
    .end local p6    # "skipKillUid":Z
    .end local p7    # "revokeReason":Ljava/lang/String;
    throw v5
    :try_end_1ef
    .catchall {:try_start_1eb .. :try_end_1ef} :catchall_1ef

    .line 792
    .end local v8    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v9    # "$i$a$-use-PermissionService$setRuntimePermissionGranted$1":I
    .restart local v3    # "permissionControllerPackageState":Ljava/lang/Object;
    .restart local v16    # "isDebugEnabled":Z
    .restart local v23    # "methodName":Ljava/lang/String;
    .restart local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .restart local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v30    # "enforcedPermissionName":Ljava/lang/String;
    .restart local v31    # "callingUid":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userId":I
    .restart local p3    # "permissionName":Ljava/lang/String;
    .restart local p4    # "deviceId":Ljava/lang/String;
    .restart local p5    # "isGranted":Z
    .restart local p6    # "skipKillUid":Z
    .restart local p7    # "revokeReason":Ljava/lang/String;
    :catchall_1ef
    move-exception v0

    move-object v1, v0

    :goto_1f1
    nop

    .end local v3    # "permissionControllerPackageState":Ljava/lang/Object;
    .end local v16    # "isDebugEnabled":Z
    .end local v23    # "methodName":Ljava/lang/String;
    .end local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .end local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v30    # "enforcedPermissionName":Ljava/lang/String;
    .end local v31    # "callingUid":I
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userId":I
    .end local p3    # "permissionName":Ljava/lang/String;
    .end local p4    # "deviceId":Ljava/lang/String;
    .end local p5    # "isGranted":Z
    .end local p6    # "skipKillUid":Z
    .end local p7    # "revokeReason":Ljava/lang/String;
    :try_start_1f2
    throw v1
    :try_end_1f3
    .catchall {:try_start_1f2 .. :try_end_1f3} :catchall_1f3

    .restart local v3    # "permissionControllerPackageState":Ljava/lang/Object;
    .restart local v16    # "isDebugEnabled":Z
    .restart local v23    # "methodName":Ljava/lang/String;
    .restart local v28    # "permissionControllerPackageName":Ljava/lang/String;
    .restart local v29    # "packageState":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v30    # "enforcedPermissionName":Ljava/lang/String;
    .restart local v31    # "callingUid":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userId":I
    .restart local p3    # "permissionName":Ljava/lang/String;
    .restart local p4    # "deviceId":Ljava/lang/String;
    .restart local p5    # "isGranted":Z
    .restart local p6    # "skipKillUid":Z
    .restart local p7    # "revokeReason":Ljava/lang/String;
    :catchall_1f3
    move-exception v0

    move-object v2, v0

    invoke-static {v4, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method static synthetic setRuntimePermissionGranted$default(Lcom/android/server/permission/access/permission/PermissionService;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZLjava/lang/String;ILjava/lang/Object;)V
    .registers 19

    .line 730
    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_7

    .line 736
    const/4 v0, 0x0

    move v7, v0

    goto :goto_8

    .line 730
    :cond_7
    move v7, p6

    :goto_8
    and-int/lit8 v0, p8, 0x40

    if-eqz v0, :cond_f

    .line 737
    const/4 v0, 0x0

    move-object v8, v0

    goto :goto_11

    .line 730
    :cond_f
    move-object/from16 v8, p7

    :goto_11
    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v8}, Lcom/android/server/permission/access/permission/PermissionService;->setRuntimePermissionGranted(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V

    return-void
.end method

.method private final toLegacyPermissions(Lcom/android/server/permission/access/immutable/IndexedMap;)Ljava/util/List;
    .registers 20
    .param p1, "permissions"    # Lcom/android/server/permission/access/immutable/IndexedMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/permission/access/immutable/IndexedMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/permission/access/permission/Permission;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/android/server/pm/permission/LegacyPermission;",
            ">;"
        }
    .end annotation

    .line 2267
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .local v0, "destination$iv":Ljava/util/Collection;
    move-object/from16 v1, p1

    .local v1, "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v2, 0x0

    .line 80
    .local v2, "$i$f$mapIndexedTo":I
    move-object v3, v1

    .local v3, "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v4, 0x0

    .line 47
    .local v4, "$i$f$forEachIndexed":I
    const/4 v5, 0x0

    .local v5, "index$iv$iv":I
    invoke-virtual {v3}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v6

    :goto_f
    if-ge v5, v6, :cond_43

    .line 48
    invoke-virtual {v3, v5}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v7

    .local v7, "key$iv":Ljava/lang/Object;
    invoke-virtual {v3, v5}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    .local v8, "value$iv":Ljava/lang/Object;
    move v9, v5

    .local v9, "index$iv":I
    const/4 v10, 0x0

    .line 80
    .local v10, "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapIndexedTo$1$iv":I
    move-object v11, v8

    check-cast v11, Lcom/android/server/permission/access/permission/Permission;

    .local v11, "permission":Lcom/android/server/permission/access/permission/Permission;
    move-object v12, v7

    check-cast v12, Ljava/lang/String;

    const/4 v12, 0x0

    .line 2269
    .local v12, "$i$a$-mapIndexedTo-PermissionService$toLegacyPermissions$1":I
    new-instance v13, Lcom/android/server/pm/permission/LegacyPermission;

    invoke-virtual {v11}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v14

    invoke-virtual {v11}, Lcom/android/server/permission/access/permission/Permission;->getType()I

    move-result v15

    move-object/from16 v16, v1

    .end local v1    # "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v16, "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v1, 0x0

    move/from16 v17, v2

    .end local v2    # "$i$f$mapIndexedTo":I
    .local v17, "$i$f$mapIndexedTo":I
    sget-object v2, Llibcore/util/EmptyArray;->INT:[I

    invoke-direct {v13, v14, v15, v1, v2}, Lcom/android/server/pm/permission/LegacyPermission;-><init>(Landroid/content/pm/PermissionInfo;II[I)V

    .line 80
    .end local v11    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local v12    # "$i$a$-mapIndexedTo-PermissionService$toLegacyPermissions$1":I
    move-object v1, v13

    .line 3337
    .local v1, "it$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 80
    .local v2, "$i$a$-let-IndexedMapExtensionsKt$mapIndexedTo$1$1$iv":I
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 48
    .end local v1    # "it$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-IndexedMapExtensionsKt$mapIndexedTo$1$1$iv":I
    .end local v7    # "key$iv":Ljava/lang/Object;
    .end local v8    # "value$iv":Ljava/lang/Object;
    .end local v9    # "index$iv":I
    .end local v10    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapIndexedTo$1$iv":I
    nop

    .line 47
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, v16

    move/from16 v2, v17

    goto :goto_f

    .end local v16    # "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v17    # "$i$f$mapIndexedTo":I
    .local v1, "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v2, "$i$f$mapIndexedTo":I
    :cond_43
    nop

    .line 50
    .end local v5    # "index$iv$iv":I
    nop

    .line 81
    .end local v3    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v4    # "$i$f$forEachIndexed":I
    nop

    .line 2270
    .end local v0    # "destination$iv":Ljava/util/Collection;
    .end local v1    # "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v2    # "$i$f$mapIndexedTo":I
    return-object v0
.end method

.method private final updatePermissionFlags(Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;IIZZZLjava/lang/String;Ljava/lang/String;)V
    .registers 30
    .param p1, "$this$updatePermissionFlags"    # Lcom/android/server/permission/access/MutateStateScope;
    .param p2, "appId"    # I
    .param p3, "userId"    # I
    .param p4, "permissionName"    # Ljava/lang/String;
    .param p5, "deviceId"    # Ljava/lang/String;
    .param p6, "flagMask"    # I
    .param p7, "flagValues"    # I
    .param p8, "canUpdateSystemFlags"    # Z
    .param p9, "reportErrorForUnknownPermission"    # Z
    .param p10, "isPermissionRequested"    # Z
    .param p11, "methodName"    # Ljava/lang/String;
    .param p12, "packageName"    # Ljava/lang/String;

    .line 1498
    move-object/from16 v7, p4

    move/from16 v0, p6

    .line 1499
    .local v0, "flagMask":I
    move/from16 v1, p7

    .line 1501
    .local v1, "flagValues":I
    if-nez p8, :cond_16

    .line 1505
    nop

    .line 1504
    const/16 v2, 0x7830

    .line 1511
    .local v2, "ignoredMask":I
    invoke-static {v0, v2}, Lcom/android/server/permission/access/util/IntExtensionsKt;->andInv(II)I

    move-result v0

    .line 1512
    invoke-static {v1, v2}, Lcom/android/server/permission/access/util/IntExtensionsKt;->andInv(II)I

    move-result v1

    move v8, v0

    move v9, v1

    goto :goto_18

    .line 1501
    .end local v2    # "ignoredMask":I
    :cond_16
    move v8, v0

    move v9, v1

    .line 1515
    .end local v0    # "flagMask":I
    .end local v1    # "flagValues":I
    .local v8, "flagMask":I
    .local v9, "flagValues":I
    :goto_18
    move-object/from16 v10, p0

    iget-object v0, v10, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v0, "$this$updatePermissionFlags_u24lambda_u2489":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v1, 0x0

    .line 1515
    .local v1, "$i$a$-with-PermissionService$updatePermissionFlags$permission$1":I
    move-object/from16 v11, p1

    invoke-virtual {v0, v11}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v2

    invoke-virtual {v2, v7}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/android/server/permission/access/permission/Permission;

    .line 1516
    .end local v0    # "$this$updatePermissionFlags_u24lambda_u2489":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v1    # "$i$a$-with-PermissionService$updatePermissionFlags$permission$1":I
    .local v12, "permission":Lcom/android/server/permission/access/permission/Permission;
    if-nez v12, :cond_46

    .line 1517
    if-nez p9, :cond_2f

    .line 1520
    return-void

    .line 1518
    :cond_2f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown permission "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1523
    :cond_46
    invoke-direct/range {p0 .. p5}, Lcom/android/server/permission/access/permission/PermissionService;->getPermissionFlagsWithPolicy(Lcom/android/server/permission/access/GetStateScope;IILjava/lang/String;Ljava/lang/String;)I

    move-result v13

    .line 1524
    .local v13, "oldFlags":I
    if-nez p10, :cond_75

    if-nez v13, :cond_75

    .line 1526
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    .line 1527
    nop

    .line 1528
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v14, p11

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": Permission "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " isn\'t requested by package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v15, p12

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1525
    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1530
    return-void

    .line 1524
    :cond_75
    move-object/from16 v14, p11

    move-object/from16 v15, p12

    .line 1533
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v0, v12, v13, v8, v9}, Lcom/android/server/permission/access/permission/PermissionFlags;->updateFlags(Lcom/android/server/permission/access/permission/Permission;III)I

    move-result v16

    .line 1534
    .local v16, "newFlags":I
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->setPermissionFlagsWithPolicy(Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;I)Z

    .line 1535
    return-void
.end method

.method private final withFilteredSnapshot(Lcom/android/server/pm/PackageManagerLocal;II)Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .registers 5
    .param p1, "$this$withFilteredSnapshot"    # Lcom/android/server/pm/PackageManagerLocal;
    .param p2, "callingUid"    # I
    .param p3, "userId"    # I

    .line 2507
    invoke-static {p3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot(ILandroid/os/UserHandle;)Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addAllowlistedRestrictedPermission(Ljava/lang/String;Ljava/lang/String;II)Z
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "allowlistedFlags"    # I
    .param p4, "userId"    # I

    .line 1691
    if-eqz p2, :cond_33

    .line 1692
    invoke-direct {p0, p2}, Lcom/android/server/permission/access/permission/PermissionService;->enforceRestrictedPermission(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 1693
    return v1

    .line 1697
    :cond_a
    invoke-virtual {p0, p1, p3, p4}, Lcom/android/server/permission/access/permission/PermissionService;->getAllowlistedRestrictedPermissions(Ljava/lang/String;II)Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_16

    .line 1698
    new-instance v0, Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1697
    :cond_16
    nop

    .line 1696
    nop

    .line 1700
    .local v0, "permissionNames":Ljava/util/ArrayList;
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    .line 1701
    invoke-interface {v0, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1702
    nop

    .line 1703
    nop

    .line 1704
    nop

    .line 1705
    nop

    .line 1706
    nop

    .line 1707
    nop

    .line 1702
    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p1

    move-object v4, v0

    move v5, p3

    move v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/android/server/permission/access/permission/PermissionService;->setAllowlistedRestrictedPermissions(Ljava/lang/String;Ljava/util/List;IIZ)Z

    move-result v1

    return v1

    .line 1710
    :cond_32
    return v1

    .line 2876
    .end local v0    # "permissionNames":Ljava/util/ArrayList;
    :cond_33
    const/4 v0, 0x0

    .line 1691
    .local v0, "$i$a$-requireNotNull-PermissionService$addAllowlistedRestrictedPermission$1":I
    nop

    .end local v0    # "$i$a$-requireNotNull-PermissionService$addAllowlistedRestrictedPermission$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "permissionName cannot be null"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addOnPermissionsChangeListener(Landroid/permission/IOnPermissionsChangeListener;)V
    .registers 5
    .param p1, "listener"    # Landroid/permission/IOnPermissionsChangeListener;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 1905
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    .line 1906
    nop

    .line 1907
    nop

    .line 1905
    const-string v1, "android.permission.OBSERVE_GRANT_REVOKE_PERMISSIONS"

    const-string v2, "addOnPermissionsChangeListener"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1910
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->onPermissionsChangeListeners:Lcom/android/server/permission/access/permission/PermissionService$OnPermissionsChangeListeners;

    if-nez v0, :cond_16

    const-string/jumbo v0, "onPermissionsChangeListeners"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_16
    invoke-virtual {v0, p1}, Lcom/android/server/permission/access/permission/PermissionService$OnPermissionsChangeListeners;->addListener(Landroid/permission/IOnPermissionsChangeListener;)V

    .line 1911
    return-void
.end method

.method public addPermission(Landroid/content/pm/PermissionInfo;Z)Z
    .registers 32
    .param p1, "permissionInfo"    # Landroid/content/pm/PermissionInfo;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "async"    # Z

    .line 370
    move-object/from16 v1, p0

    move-object/from16 v11, p1

    iget-object v12, v11, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    .line 371
    .local v12, "permissionName":Ljava/lang/String;
    if-eqz v12, :cond_13a

    .line 372
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v13

    .line 373
    .local v13, "callingUid":I
    iget-object v0, v1, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    const/4 v2, 0x0

    if-nez v0, :cond_18

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_18
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v3

    move-object v0, v3

    .line 2876
    .local v0, "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v4, 0x0

    .line 373
    .local v4, "$i$a$-use-PermissionService$addPermission$2":I
    :try_start_1e
    invoke-direct {v1, v0, v13}, Lcom/android/server/permission/access/permission/PermissionService;->isUidInstantApp(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;I)Z

    move-result v5
    :try_end_22
    .catchall {:try_start_1e .. :try_end_22} :catchall_131

    .end local v0    # "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v4    # "$i$a$-use-PermissionService$addPermission$2":I
    invoke-static {v3, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    if-nez v5, :cond_129

    .line 376
    iget v0, v11, Landroid/content/pm/PermissionInfo;->labelRes:I

    if-nez v0, :cond_2f

    iget-object v0, v11, Landroid/content/pm/PermissionInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    if-eqz v0, :cond_30

    :cond_2f
    goto :goto_38

    .line 377
    :cond_30
    new-instance v0, Ljava/lang/SecurityException;

    const-string v2, "Label must be specified in permission"

    invoke-direct {v0, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 379
    :goto_38
    new-instance v0, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    move-object v14, v0

    .line 381
    .local v14, "oldPermission":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    iget-object v15, v1, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v15, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/16 v16, 0x0

    .line 292
    .local v16, "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 293
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->stateLock:Ljava/lang/Object;
    invoke-static {v15}, Lcom/android/server/permission/access/AccessCheckingService;->access$getStateLock$p(Lcom/android/server/permission/access/AccessCheckingService;)Ljava/lang/Object;

    move-result-object v17

    monitor-enter v17

    const/4 v0, 0x0

    .line 294
    .local v0, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :try_start_49
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v15}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v3

    if-nez v3, :cond_59

    const-string/jumbo v3, "state"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_5a

    .line 293
    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :catchall_56
    move-exception v0

    goto/16 :goto_127

    .line 294
    .restart local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_59
    move-object v2, v3

    :goto_5a
    move-object v10, v2

    .line 295
    .local v10, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    invoke-virtual {v10}, Lcom/android/server/permission/access/AccessState;->toMutable()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v2

    move-object v9, v2

    .line 296
    .local v9, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    new-instance v2, Lcom/android/server/permission/access/MutateStateScope;

    invoke-direct {v2, v10, v9}, Lcom/android/server/permission/access/MutateStateScope;-><init>(Lcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/MutableAccessState;)V

    move-object v8, v2

    .local v8, "$this$addPermission_u24lambda_u2433":Lcom/android/server/permission/access/MutateStateScope;
    const/16 v18, 0x0

    .line 382
    .local v18, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$addPermission$3":I
    # invokes: Lcom/android/server/permission/access/permission/PermissionService;->getAndEnforcePermissionTree(Lcom/android/server/permission/access/GetStateScope;Ljava/lang/String;)Lcom/android/server/permission/access/permission/Permission;
    invoke-static {v1, v8, v12}, Lcom/android/server/permission/access/permission/PermissionService;->access$getAndEnforcePermissionTree(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/GetStateScope;Ljava/lang/String;)Lcom/android/server/permission/access/permission/Permission;

    move-result-object v2

    move-object v7, v2

    .line 383
    .local v7, "permissionTree":Lcom/android/server/permission/access/permission/Permission;
    # invokes: Lcom/android/server/permission/access/permission/PermissionService;->enforcePermissionTreeSize(Lcom/android/server/permission/access/GetStateScope;Landroid/content/pm/PermissionInfo;Lcom/android/server/permission/access/permission/Permission;)V
    invoke-static {v1, v8, v11, v7}, Lcom/android/server/permission/access/permission/PermissionService;->access$enforcePermissionTreeSize(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/GetStateScope;Landroid/content/pm/PermissionInfo;Lcom/android/server/permission/access/permission/Permission;)V

    .line 385
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    invoke-static/range {p0 .. p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getPolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    move-result-object v2

    .line 2876
    nop

    .local v2, "$this$addPermission_u24lambda_u2433_u24lambda_u2431":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v3, 0x0

    .line 385
    .local v3, "$i$a$-with-PermissionService$addPermission$3$1":I
    invoke-virtual {v2, v8}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v4

    invoke-virtual {v4, v12}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/permission/access/permission/Permission;

    .end local v2    # "$this$addPermission_u24lambda_u2433_u24lambda_u2431":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v3    # "$i$a$-with-PermissionService$addPermission$3$1":I
    iput-object v4, v14, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 386
    iget-object v2, v14, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    const/16 v19, 0x0

    const/16 v20, 0x1

    if-eqz v2, :cond_9d

    iget-object v2, v14, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/permission/access/permission/Permission;

    .local v2, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 42
    .local v3, "$i$f$isDynamic":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/permission/Permission;->getType()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_99

    move/from16 v2, v20

    goto :goto_9b

    :cond_99
    move/from16 v2, v19

    .line 386
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$isDynamic":I
    :goto_9b
    if-eqz v2, :cond_9e

    :cond_9d
    goto :goto_b5

    .line 387
    :cond_9e
    new-instance v2, Ljava/lang/SecurityException;

    .line 388
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Not allowed to modify non-dynamic permission "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 387
    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v12    # "permissionName":Ljava/lang/String;
    .end local v13    # "callingUid":I
    .end local v14    # "oldPermission":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v15    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v16    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "permissionInfo":Landroid/content/pm/PermissionInfo;
    .end local p2    # "async":Z
    throw v2

    .line 392
    .restart local v12    # "permissionName":Ljava/lang/String;
    .restart local v13    # "callingUid":I
    .restart local v14    # "oldPermission":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v15    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v16    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "permissionInfo":Landroid/content/pm/PermissionInfo;
    .restart local p2    # "async":Z
    :goto_b5
    invoke-virtual {v7}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PermissionInfo;->packageName:Ljava/lang/String;

    iput-object v2, v11, Landroid/content/pm/PermissionInfo;->packageName:Ljava/lang/String;

    .line 394
    nop

    .line 395
    iget v2, v11, Landroid/content/pm/PermissionInfo;->protectionLevel:I

    invoke-static {v2}, Landroid/content/pm/PermissionInfo;->fixProtectionLevel(I)I

    move-result v2

    .line 394
    iput v2, v11, Landroid/content/pm/PermissionInfo;->protectionLevel:I

    .line 398
    new-instance v21, Lcom/android/server/permission/access/permission/Permission;

    invoke-virtual {v7}, Lcom/android/server/permission/access/permission/Permission;->getAppId()I

    move-result v6

    const/16 v22, 0x30

    const/16 v23, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x2

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v2, v21

    move-object/from16 v3, p1

    move-object/from16 v26, v7

    .end local v7    # "permissionTree":Lcom/android/server/permission/access/permission/Permission;
    .local v26, "permissionTree":Lcom/android/server/permission/access/permission/Permission;
    move-object/from16 v7, v24

    move-object/from16 v27, v8

    .end local v8    # "$this$addPermission_u24lambda_u2433":Lcom/android/server/permission/access/MutateStateScope;
    .local v27, "$this$addPermission_u24lambda_u2433":Lcom/android/server/permission/access/MutateStateScope;
    move/from16 v8, v25

    move-object/from16 v28, v9

    .end local v9    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v28, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    move/from16 v9, v22

    move-object/from16 v22, v10

    .end local v10    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .local v22, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    move-object/from16 v10, v23

    invoke-direct/range {v2 .. v10}, Lcom/android/server/permission/access/permission/Permission;-><init>(Landroid/content/pm/PermissionInfo;ZII[IZILcom/android/server/permission/jarjar/kotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 397
    move-object/from16 v2, v21

    .line 400
    .local v2, "newPermission":Lcom/android/server/permission/access/permission/Permission;
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    invoke-static/range {p0 .. p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getPolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    move-result-object v3

    .line 2876
    .local v3, "$this$addPermission_u24lambda_u2433_u24lambda_u2432":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v4, 0x0

    .line 400
    .local v4, "$i$a$-with-PermissionService$addPermission$3$2":I
    if-nez p2, :cond_f9

    move/from16 v5, v20

    goto :goto_fb

    :cond_f9
    move/from16 v5, v19

    :goto_fb
    move-object/from16 v6, v27

    .end local v27    # "$this$addPermission_u24lambda_u2433":Lcom/android/server/permission/access/MutateStateScope;
    .local v6, "$this$addPermission_u24lambda_u2433":Lcom/android/server/permission/access/MutateStateScope;
    invoke-virtual {v3, v6, v2, v5}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->addPermission(Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/permission/access/permission/Permission;Z)V

    .line 401
    .end local v3    # "$this$addPermission_u24lambda_u2433_u24lambda_u2432":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v4    # "$i$a$-with-PermissionService$addPermission$3$2":I
    nop

    .line 296
    .end local v2    # "newPermission":Lcom/android/server/permission/access/permission/Permission;
    .end local v6    # "$this$addPermission_u24lambda_u2433":Lcom/android/server/permission/access/MutateStateScope;
    .end local v18    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$addPermission$3":I
    .end local v26    # "permissionTree":Lcom/android/server/permission/access/permission/Permission;
    nop

    .line 297
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->persistence:Lcom/android/server/permission/access/AccessPersistence;
    invoke-static {v15}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPersistence$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPersistence;

    move-result-object v2

    move-object/from16 v3, v28

    .end local v28    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v3, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    invoke-virtual {v2, v3}, Lcom/android/server/permission/access/AccessPersistence;->write(Lcom/android/server/permission/access/AccessState;)V

    .line 298
    invoke-static {v15, v3}, Lcom/android/server/permission/access/AccessCheckingService;->access$setState$p(Lcom/android/server/permission/access/AccessCheckingService;Lcom/android/server/permission/access/AccessState;)V

    .line 299
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->policy:Lcom/android/server/permission/access/AccessPolicy;
    invoke-static {v15}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPolicy$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPolicy;

    move-result-object v2

    .line 2959
    .local v2, "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    const/4 v4, 0x0

    .line 299
    .local v4, "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    new-instance v5, Lcom/android/server/permission/access/GetStateScope;

    invoke-direct {v5, v3}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    invoke-virtual {v2, v5}, Lcom/android/server/permission/access/AccessPolicy;->onStateMutated(Lcom/android/server/permission/access/GetStateScope;)V

    .line 300
    .end local v2    # "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    .end local v4    # "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    nop

    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v3    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v22    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_11e
    .catchall {:try_start_49 .. :try_end_11e} :catchall_56

    .line 293
    monitor-exit v17

    .line 301
    nop

    .line 403
    .end local v15    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v16    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    iget-object v0, v14, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-nez v0, :cond_126

    move/from16 v19, v20

    :cond_126
    return v19

    .line 293
    .restart local v15    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v16    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :goto_127
    monitor-exit v17

    throw v0

    .line 374
    .end local v14    # "oldPermission":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v15    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v16    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :cond_129
    new-instance v0, Ljava/lang/SecurityException;

    const-string v2, "Instant apps cannot add permissions"

    invoke-direct {v0, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 373
    :catchall_131
    move-exception v0

    move-object v2, v0

    .end local v12    # "permissionName":Ljava/lang/String;
    .end local v13    # "callingUid":I
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "permissionInfo":Landroid/content/pm/PermissionInfo;
    .end local p2    # "async":Z
    :try_start_133
    throw v2
    :try_end_134
    .catchall {:try_start_133 .. :try_end_134} :catchall_134

    .restart local v12    # "permissionName":Ljava/lang/String;
    .restart local v13    # "callingUid":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "permissionInfo":Landroid/content/pm/PermissionInfo;
    .restart local p2    # "async":Z
    :catchall_134
    move-exception v0

    move-object v4, v0

    invoke-static {v3, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v4

    .line 2876
    .end local v13    # "callingUid":I
    :cond_13a
    const/4 v0, 0x0

    .line 371
    .local v0, "$i$a$-requireNotNull-PermissionService$addPermission$1":I
    const-string/jumbo v0, "permissionName cannot be null"

    .end local v0    # "$i$a$-requireNotNull-PermissionService$addPermission$1":I
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public backupRuntimePermissions(I)[B
    .registers 8
    .param p1, "userId"    # I
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 1975
    const-string/jumbo v0, "userId cannot be null"

    invoke-static {p1, v0}, Lcom/android/internal/util/Preconditions;->checkArgumentNonnegative(ILjava/lang/String;)I

    .line 1976
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 1977
    .local v0, "backup":Ljava/util/concurrent/CompletableFuture;
    iget-object v1, p0, Lcom/android/server/permission/access/permission/PermissionService;->permissionControllerManager:Landroid/permission/PermissionControllerManager;

    const/4 v2, 0x0

    if-nez v1, :cond_17

    const-string/jumbo v1, "permissionControllerManager"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    .line 1978
    :cond_17
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v3

    .line 1979
    invoke-static {}, Lcom/android/server/PermissionThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    .line 1980
    new-instance v5, Lcom/android/server/permission/access/permission/PermissionService$backupRuntimePermissions$1;

    invoke-direct {v5, v0}, Lcom/android/server/permission/access/permission/PermissionService$backupRuntimePermissions$1;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    .line 1977
    invoke-virtual {v1, v3, v4, v5}, Landroid/permission/PermissionControllerManager;->getRuntimePermissionBackup(Landroid/os/UserHandle;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 1983
    nop

    .line 1984
    :try_start_28
    sget-wide v3, Lcom/android/server/permission/access/permission/PermissionService;->BACKUP_TIMEOUT_MILLIS:J

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v3, v4, v1}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_32} :catch_34

    move-object v2, v1

    goto :goto_60

    .line 1985
    :catch_34
    move-exception v1

    .line 1986
    .local v1, "e":Ljava/lang/Exception;
    nop

    .line 1989
    nop

    .line 1988
    nop

    .line 1987
    instance-of v3, v1, Ljava/util/concurrent/TimeoutException;

    const/4 v4, 0x1

    if-eqz v3, :cond_3f

    move v3, v4

    goto :goto_41

    .line 1988
    :cond_3f
    instance-of v3, v1, Ljava/lang/InterruptedException;

    :goto_41
    if-eqz v3, :cond_44

    goto :goto_46

    .line 1989
    :cond_44
    instance-of v4, v1, Ljava/util/concurrent/ExecutionException;

    :goto_46
    if-eqz v4, :cond_61

    .line 1990
    sget-object v3, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot create permission backup for user "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1991
    nop

    .line 1993
    nop

    .line 1983
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_60
    return-object v2

    .line 1993
    .restart local v1    # "e":Ljava/lang/Exception;
    :cond_61
    throw v1
.end method

.method public checkPermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 16
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "deviceId"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p4, "userId"    # I

    .line 529
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    const-string/jumbo v0, "userManagerInternal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_c
    invoke-virtual {v0, p4}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    const/4 v2, -0x1

    if-nez v0, :cond_14

    .line 530
    return v2

    .line 534
    :cond_14
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v0, :cond_1f

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1f
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-direct {p0, v0, v3, p4}, Lcom/android/server/permission/access/permission/PermissionService;->withFilteredSnapshot(Lcom/android/server/pm/PackageManagerLocal;II)Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v0

    move-object v3, v0

    .local v3, "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    const/4 v4, 0x0

    .line 535
    .local v4, "$i$a$-use-PermissionService$checkPermission$packageState$1":I
    :try_start_29
    invoke-interface {v3, p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v7
    :try_end_2d
    .catchall {:try_start_29 .. :try_end_2d} :catchall_5e

    .line 534
    .end local v3    # "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .end local v4    # "$i$a$-use-PermissionService$checkPermission$packageState$1":I
    invoke-static {v0, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    if-nez v7, :cond_33

    .line 536
    return v2

    .line 534
    :cond_33
    nop

    .line 533
    nop

    .line 539
    .local v7, "packageState":Lcom/android/server/pm/pkg/PackageState;
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v3, 0x0

    .line 286
    .local v3, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v6, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v4

    if-nez v4, :cond_48

    const-string/jumbo v4, "state"

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_49

    :cond_48
    move-object v1, v4

    :goto_49
    invoke-direct {v6, v1}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v6, "$this$checkPermission_u24lambda_u2443":Lcom/android/server/permission/access/GetStateScope;
    const/4 v1, 0x0

    .line 539
    .local v1, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$checkPermission$isPermissionGranted$1":I
    move-object v5, p0

    move v8, p4

    move-object v9, p2

    move-object v10, p3

    invoke-direct/range {v5 .. v10}, Lcom/android/server/permission/access/permission/PermissionService;->isPermissionGranted(Lcom/android/server/permission/access/GetStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 287
    .end local v1    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$checkPermission$isPermissionGranted$1":I
    .end local v6    # "$this$checkPermission_u24lambda_u2443":Lcom/android/server/permission/access/GetStateScope;
    nop

    .line 539
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v3    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 538
    move v0, v1

    .line 540
    .local v0, "isPermissionGranted":Z
    if-eqz v0, :cond_5c

    .line 541
    const/4 v2, 0x0

    goto :goto_5d

    .line 543
    :cond_5c
    nop

    .line 540
    :goto_5d
    return v2

    .line 534
    .end local v0    # "isPermissionGranted":Z
    .end local v7    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    :catchall_5e
    move-exception v1

    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permissionName":Ljava/lang/String;
    .end local p3    # "deviceId":Ljava/lang/String;
    .end local p4    # "userId":I
    :try_start_5f
    throw v1
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_60

    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permissionName":Ljava/lang/String;
    .restart local p3    # "deviceId":Ljava/lang/String;
    .restart local p4    # "userId":I
    :catchall_60
    move-exception v2

    invoke-static {v0, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public checkUidPermission(ILjava/lang/String;Ljava/lang/String;)I
    .registers 20
    .param p1, "uid"    # I
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "deviceId"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 468
    move-object/from16 v6, p0

    invoke-static/range {p1 .. p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v7

    .line 469
    .local v7, "userId":I
    iget-object v0, v6, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    const/4 v1, 0x0

    if-nez v0, :cond_12

    const-string/jumbo v0, "userManagerInternal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_12
    invoke-virtual {v0, v7}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    const/4 v8, -0x1

    if-nez v0, :cond_1a

    .line 470
    return v8

    .line 476
    :cond_1a
    iget-object v0, v6, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    const-string/jumbo v2, "packageManagerInternal"

    if-nez v0, :cond_25

    invoke-static {v2}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_25
    move/from16 v9, p1

    invoke-virtual {v0, v9}, Landroid/content/pm/PackageManagerInternal;->getPackage(I)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v10

    .line 477
    .local v10, "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    const/4 v11, 0x0

    if-eqz v10, :cond_86

    .line 480
    iget-object v0, v6, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v0, :cond_36

    invoke-static {v2}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_36
    invoke-interface {v10}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManagerInternal;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v0

    .line 479
    move-object v12, v0

    .line 481
    .local v12, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v12, :cond_58

    .line 483
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    .line 485
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkUidPermission: PackageState not found for AndroidPackage "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 482
    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 487
    return v8

    .line 491
    :cond_58
    iget-object v13, v6, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v13, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v14, 0x0

    .line 286
    .local v14, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v0, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v13}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v2

    if-nez v2, :cond_6b

    const-string/jumbo v2, "state"

    invoke-static {v2}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_6c

    :cond_6b
    move-object v1, v2

    :goto_6c
    invoke-direct {v0, v1}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    move-object v1, v0

    .local v1, "$this$checkUidPermission_u24lambda_u2441":Lcom/android/server/permission/access/GetStateScope;
    const/4 v15, 0x0

    .line 492
    .local v15, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$checkUidPermission$isPermissionGranted$1":I
    move-object/from16 v0, p0

    move-object v2, v12

    move v3, v7

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/permission/access/permission/PermissionService;->isPermissionGranted(Lcom/android/server/permission/access/GetStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 287
    .end local v1    # "$this$checkUidPermission_u24lambda_u2441":Lcom/android/server/permission/access/GetStateScope;
    .end local v15    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$checkUidPermission$isPermissionGranted$1":I
    nop

    .line 491
    .end local v13    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v14    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 490
    nop

    .line 494
    .local v0, "isPermissionGranted":Z
    if-eqz v0, :cond_84

    .line 495
    move v8, v11

    goto :goto_85

    .line 497
    :cond_84
    nop

    .line 494
    :goto_85
    return v8

    .line 501
    .end local v0    # "isPermissionGranted":Z
    .end local v12    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    :cond_86
    invoke-direct/range {p0 .. p2}, Lcom/android/server/permission/access/permission/PermissionService;->isSystemUidPermissionGranted(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8e

    .line 502
    move v8, v11

    goto :goto_8f

    .line 504
    :cond_8e
    nop

    .line 501
    :goto_8f
    return v8
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 20
    .param p1, "fd"    # Ljava/io/FileDescriptor;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "pw"    # Ljava/io/PrintWriter;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "args"    # [Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 2035
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    iget-object v3, v0, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    sget-object v4, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    invoke-static {v3, v4, v1}, Lcom/android/internal/util/DumpUtils;->checkDumpPermission(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v3

    if-nez v3, :cond_11

    .line 2036
    return-void

    .line 2039
    :cond_11
    new-instance v3, Landroid/util/IndentingPrintWriter;

    const-string v4, "  "

    invoke-direct {v3, v1, v4}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 2041
    .local v3, "writer":Landroid/util/IndentingPrintWriter;
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_24

    array-length v6, v2

    if-nez v6, :cond_21

    move v6, v5

    goto :goto_22

    :cond_21
    move v6, v4

    :goto_22
    if-eqz v6, :cond_25

    :cond_24
    goto :goto_27

    :cond_25
    move v6, v4

    goto :goto_28

    :goto_27
    move v6, v5

    :goto_28
    const/4 v7, 0x0

    const-string/jumbo v8, "state"

    if-nez v6, :cond_38

    aget-object v6, v2, v4

    const-string v9, "-a"

    invoke-static {v6, v9}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3a

    :cond_38
    goto/16 :goto_114

    .line 2050
    :cond_3a
    aget-object v6, v2, v4

    const-string v9, "--app-id"

    invoke-static {v6, v9}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    const-string v9, "."

    const/4 v10, 0x2

    if-eqz v6, :cond_a5

    array-length v6, v2

    if-ne v6, v10, :cond_a5

    .line 2051
    aget-object v4, v2, v5

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 2052
    .local v4, "appId":I
    iget-object v5, v0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v5, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v6, 0x0

    .line 286
    .local v6, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v10, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v5}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v11

    if-nez v11, :cond_60

    invoke-static {v8}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_61

    :cond_60
    move-object v7, v11

    :goto_61
    invoke-direct {v10, v7}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    move-object v7, v10

    .local v7, "$this$dump_u24lambda_u24137":Lcom/android/server/permission/access/GetStateScope;
    const/4 v8, 0x0

    .line 2053
    .local v8, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$dump$2":I
    invoke-virtual {v7}, Lcom/android/server/permission/access/GetStateScope;->getState()Lcom/android/server/permission/access/AccessState;

    move-result-object v10

    invoke-direct {v0, v10}, Lcom/android/server/permission/access/permission/PermissionService;->getAllAppIdPackageNames(Lcom/android/server/permission/access/AccessState;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v10

    .line 2054
    .local v10, "appIdPackageNames":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/android/server/permission/access/immutable/IndexedMap;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8a

    .line 2055
    invoke-virtual {v7}, Lcom/android/server/permission/access/GetStateScope;->getState()Lcom/android/server/permission/access/AccessState;

    move-result-object v9

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/permission/access/immutable/IndexedSet;

    invoke-direct {v0, v3, v4, v9, v11}, Lcom/android/server/permission/access/permission/PermissionService;->dumpAppIdState(Landroid/util/IndentingPrintWriter;ILcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/immutable/IndexedSet;)V

    goto :goto_a1

    .line 2057
    :cond_8a
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Unknown app ID "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2059
    :goto_a1
    nop

    .line 287
    .end local v7    # "$this$dump_u24lambda_u24137":Lcom/android/server/permission/access/GetStateScope;
    .end local v8    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$dump$2":I
    .end local v10    # "appIdPackageNames":Lcom/android/server/permission/access/immutable/IndexedMap;
    nop

    .end local v4    # "appId":I
    .end local v5    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v6    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    goto/16 :goto_164

    .line 2060
    :cond_a5
    aget-object v4, v2, v4

    const-string v6, "--package"

    invoke-static {v4, v6}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10c

    array-length v4, v2

    if-ne v4, v10, :cond_10c

    .line 2061
    aget-object v4, v2, v5

    .line 2062
    .local v4, "packageName":Ljava/lang/String;
    iget-object v5, v0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .restart local v5    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v6, 0x0

    .line 286
    .restart local v6    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v10, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v5}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v11

    if-nez v11, :cond_c4

    invoke-static {v8}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_c5

    :cond_c4
    move-object v7, v11

    :goto_c5
    invoke-direct {v10, v7}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    move-object v7, v10

    .local v7, "$this$dump_u24lambda_u24138":Lcom/android/server/permission/access/GetStateScope;
    const/4 v8, 0x0

    .line 2063
    .local v8, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$dump$3":I
    invoke-virtual {v7}, Lcom/android/server/permission/access/GetStateScope;->getState()Lcom/android/server/permission/access/AccessState;

    move-result-object v10

    invoke-virtual {v10}, Lcom/android/server/permission/access/AccessState;->getExternalState()Lcom/android/server/permission/access/ExternalState;

    move-result-object v10

    invoke-virtual {v10}, Lcom/android/server/permission/access/ExternalState;->getPackageStates()Ljava/util/Map;

    move-result-object v10

    invoke-interface {v10, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/pm/pkg/PackageState;

    .line 2064
    .local v10, "packageState":Lcom/android/server/pm/pkg/PackageState;
    if-eqz v10, :cond_f2

    .line 2065
    invoke-interface {v10}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v9

    invoke-virtual {v7}, Lcom/android/server/permission/access/GetStateScope;->getState()Lcom/android/server/permission/access/AccessState;

    move-result-object v11

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/android/server/permission/access/immutable/IndexedSetExtensionsKt;->indexedSetOf([Ljava/lang/Object;)Lcom/android/server/permission/access/immutable/IndexedSet;

    move-result-object v12

    invoke-direct {v0, v3, v9, v11, v12}, Lcom/android/server/permission/access/permission/PermissionService;->dumpAppIdState(Landroid/util/IndentingPrintWriter;ILcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/immutable/IndexedSet;)V

    goto :goto_109

    .line 2067
    :cond_f2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Unknown package "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 2069
    :goto_109
    nop

    .line 287
    .end local v7    # "$this$dump_u24lambda_u24138":Lcom/android/server/permission/access/GetStateScope;
    .end local v8    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$dump$3":I
    .end local v10    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    nop

    .end local v4    # "packageName":Ljava/lang/String;
    .end local v5    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v6    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    goto :goto_164

    .line 2071
    :cond_10c
    nop

    .line 2072
    nop

    .line 2071
    const-string v4, "Usage: dumpsys permissionmgr [--app-id <APP_ID>] [--package <PACKAGE_NAME>]"

    invoke-virtual {v3, v4}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    goto :goto_164

    .line 2042
    :goto_114
    iget-object v4, v0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v4, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v5, 0x0

    .line 286
    .local v5, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v6, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v4}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v9

    if-nez v9, :cond_124

    invoke-static {v8}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_125

    :cond_124
    move-object v7, v9

    :goto_125
    invoke-direct {v6, v7}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v6, "$this$dump_u24lambda_u24136":Lcom/android/server/permission/access/GetStateScope;
    const/4 v7, 0x0

    .line 2043
    .local v7, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$dump$1":I
    invoke-virtual {v6}, Lcom/android/server/permission/access/GetStateScope;->getState()Lcom/android/server/permission/access/AccessState;

    move-result-object v8

    invoke-direct {v0, v3, v8}, Lcom/android/server/permission/access/permission/PermissionService;->dumpSystemState(Landroid/util/IndentingPrintWriter;Lcom/android/server/permission/access/AccessState;)V

    .line 2044
    invoke-virtual {v6}, Lcom/android/server/permission/access/GetStateScope;->getState()Lcom/android/server/permission/access/AccessState;

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/android/server/permission/access/permission/PermissionService;->getAllAppIdPackageNames(Lcom/android/server/permission/access/AccessState;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v8

    .local v8, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v9, 0x0

    .line 47
    .local v9, "$i$f$forEachIndexed":I
    const/4 v10, 0x0

    .local v10, "index$iv":I
    invoke-virtual {v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v11

    :goto_13e
    if-ge v10, v11, :cond_160

    .line 48
    invoke-virtual {v8, v10}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v8, v10}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/server/permission/access/immutable/MutableIndexedSet;

    .local v13, "packageNames":Lcom/android/server/permission/access/immutable/MutableIndexedSet;
    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    .local v12, "appId":I
    const/4 v14, 0x0

    .line 2045
    .local v14, "$i$a$-forEachIndexed-PermissionService$dump$1$1":I
    const/4 v15, -0x1

    if-eq v12, v15, :cond_15b

    .line 2046
    invoke-virtual {v6}, Lcom/android/server/permission/access/GetStateScope;->getState()Lcom/android/server/permission/access/AccessState;

    move-result-object v15

    invoke-direct {v0, v3, v12, v15, v13}, Lcom/android/server/permission/access/permission/PermissionService;->dumpAppIdState(Landroid/util/IndentingPrintWriter;ILcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/immutable/IndexedSet;)V

    .line 2048
    :cond_15b
    nop

    .line 48
    .end local v12    # "appId":I
    .end local v13    # "packageNames":Lcom/android/server/permission/access/immutable/MutableIndexedSet;
    .end local v14    # "$i$a$-forEachIndexed-PermissionService$dump$1$1":I
    nop

    .line 47
    add-int/lit8 v10, v10, 0x1

    goto :goto_13e

    :cond_160
    nop

    .line 50
    .end local v10    # "index$iv":I
    nop

    .line 2049
    .end local v8    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v9    # "$i$f$forEachIndexed":I
    nop

    .line 287
    .end local v6    # "$this$dump_u24lambda_u24136":Lcom/android/server/permission/access/GetStateScope;
    .end local v7    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$dump$1":I
    nop

    .line 2075
    .end local v4    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v5    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :goto_164
    return-void
.end method

.method public getAllAppOpPermissionPackages()Ljava/util/Map;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 1953
    move-object/from16 v1, p0

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move-object v2, v0

    .line 1954
    .local v2, "appOpPermissionPackageNames":Landroid/util/ArrayMap;
    iget-object v0, v1, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v3, 0x0

    .line 286
    .local v3, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v4, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v5

    if-nez v5, :cond_1b

    const-string/jumbo v5, "state"

    invoke-static {v5}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v5, 0x0

    :cond_1b
    invoke-direct {v4, v5}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v4, "$this$getAllAppOpPermissionPackages_u24lambda_u24126":Lcom/android/server/permission/access/GetStateScope;
    const/4 v5, 0x0

    .line 1954
    .local v5, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getAllAppOpPermissionPackages$permissions$1":I
    iget-object v7, v1, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v7, "$this$getAllAppOpPermissionPackages_u24lambda_u24126_u24lambda_u24125":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v8, 0x0

    .line 1954
    .local v8, "$i$a$-with-PermissionService$getAllAppOpPermissionPackages$permissions$1$1":I
    invoke-virtual {v7, v4}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v7

    .line 287
    .end local v4    # "$this$getAllAppOpPermissionPackages_u24lambda_u24126":Lcom/android/server/permission/access/GetStateScope;
    .end local v5    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getAllAppOpPermissionPackages$permissions$1":I
    .end local v7    # "$this$getAllAppOpPermissionPackages_u24lambda_u24126_u24lambda_u24125":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v8    # "$i$a$-with-PermissionService$getAllAppOpPermissionPackages$permissions$1$1":I
    nop

    .line 1954
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v3    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    move-object v3, v7

    .line 1955
    .local v3, "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    iget-object v0, v1, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v0, :cond_33

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_33
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v4

    move-object v0, v4

    .local v0, "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v5, 0x0

    .line 1956
    .local v5, "$i$a$-use-PermissionService$getAllAppOpPermissionPackages$1":I
    :try_start_39
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v7

    .local v7, "$this$forEach$iv":Ljava/util/Map;
    const/4 v8, 0x0

    .line 3183
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_46
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_f2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .local v10, "element$iv":Ljava/util/Map$Entry;
    const/4 v11, 0x0

    .line 1956
    .local v11, "$i$a$-forEach-PermissionService$getAllAppOpPermissionPackages$1$1":I
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/pm/pkg/PackageState;

    .line 1957
    .local v12, "packageState":Lcom/android/server/pm/pkg/PackageState;
    invoke-interface {v12}, Lcom/android/server/pm/pkg/PackageState;->isApex()Z

    move-result v13

    if-eqz v13, :cond_63

    .line 1958
    move-object/from16 v25, v0

    goto/16 :goto_ec

    .line 1960
    :cond_63
    invoke-interface {v12}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v13

    if-nez v13, :cond_6d

    move-object/from16 v25, v0

    goto/16 :goto_ec

    .line 1961
    .local v13, "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_6d
    invoke-interface {v13}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v14

    .local v14, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 3184
    .local v15, "$i$f$forEach":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_76
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_e9

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .local v17, "element$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Ljava/lang/String;

    move-object/from16 v19, v18

    .local v19, "permissionName":Ljava/lang/String;
    const/16 v18, 0x0

    .line 1962
    .local v18, "$i$a$-forEach-PermissionService$getAllAppOpPermissionPackages$1$1$1":I
    move-object/from16 v6, v19

    .end local v19    # "permissionName":Ljava/lang/String;
    .local v6, "permissionName":Ljava/lang/String;
    invoke-virtual {v3, v6}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/android/server/permission/access/permission/Permission;

    if-nez v19, :cond_95

    move-object/from16 v25, v0

    goto :goto_e4

    .line 1963
    .local v19, "permission":Lcom/android/server/permission/access/permission/Permission;
    :cond_95
    move-object/from16 v20, v19

    .local v20, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/16 v21, 0x0

    .line 66
    .local v21, "$i$f$isAppOp":I
    move-object/from16 v22, v20

    .local v22, "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/16 v23, 0x0

    .line 63
    .local v23, "$i$f$getProtectionFlags":I
    invoke-virtual/range {v22 .. v22}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v24

    move-object/from16 v25, v0

    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .local v25, "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    invoke-virtual/range {v24 .. v24}, Landroid/content/pm/PermissionInfo;->getProtectionFlags()I

    move-result v0

    .line 66
    .end local v22    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v23    # "$i$f$getProtectionFlags":I
    const/16 v1, 0x40

    invoke-static {v0, v1}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0

    .line 1963
    .end local v20    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v21    # "$i$f$isAppOp":I
    if-eqz v0, :cond_e3

    .line 1965
    move-object v0, v2

    .local v0, "$this$getOrPut$iv":Landroid/util/ArrayMap;
    const/4 v1, 0x0

    .line 52
    .local v1, "$i$f$getOrPut":I
    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    if-eqz v20, :cond_ba

    .local v20, "it$iv":Ljava/lang/Object;
    const/16 v21, 0x0

    .line 53
    .local v21, "$i$a$-let-ArrayMapExtensionsKt$getOrPut$1$iv":I
    goto :goto_ce

    .line 55
    .end local v20    # "it$iv":Ljava/lang/Object;
    .end local v21    # "$i$a$-let-ArrayMapExtensionsKt$getOrPut$1$iv":I
    :cond_ba
    const/16 v20, 0x0

    .line 1965
    .local v20, "$i$a$-getOrPut-PermissionService$getAllAppOpPermissionPackages$1$1$1$packageNames$1":I
    new-instance v21, Landroid/util/ArraySet;

    invoke-direct/range {v21 .. v21}, Landroid/util/ArraySet;-><init>()V

    .line 55
    .end local v20    # "$i$a$-getOrPut-PermissionService$getAllAppOpPermissionPackages$1$1$1$packageNames$1":I
    move-object/from16 v20, v21

    .line 3191
    .local v20, "it$iv":Ljava/lang/Object;
    const/16 v22, 0x0

    .line 55
    .local v22, "$i$a$-also-ArrayMapExtensionsKt$getOrPut$2$iv":I
    move/from16 v23, v1

    move-object/from16 v1, v20

    .end local v20    # "it$iv":Ljava/lang/Object;
    .local v1, "it$iv":Ljava/lang/Object;
    .local v23, "$i$f$getOrPut":I
    invoke-virtual {v0, v6, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v20, v21

    .line 1965
    .end local v0    # "$this$getOrPut$iv":Landroid/util/ArrayMap;
    .end local v1    # "it$iv":Ljava/lang/Object;
    .end local v22    # "$i$a$-also-ArrayMapExtensionsKt$getOrPut$2$iv":I
    .end local v23    # "$i$f$getOrPut":I
    :goto_ce
    check-cast v20, Landroid/util/ArraySet;

    .line 1964
    move-object/from16 v0, v20

    .line 1966
    .local v0, "packageNames":Landroid/util/ArraySet;
    invoke-interface {v13}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .local v1, "value$iv":Ljava/lang/Object;
    move-object/from16 v20, v0

    .local v20, "$this$plusAssign$iv":Landroid/util/ArraySet;
    const/16 v21, 0x0

    .line 72
    .local v21, "$i$f$plusAssign":I
    move-object/from16 v22, v0

    .end local v20    # "$this$plusAssign$iv":Landroid/util/ArraySet;
    .local v0, "$this$plusAssign$iv":Landroid/util/ArraySet;
    .local v22, "packageNames":Landroid/util/ArraySet;
    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 73
    goto :goto_e3

    .line 1955
    .end local v0    # "$this$plusAssign$iv":Landroid/util/ArraySet;
    .end local v1    # "value$iv":Ljava/lang/Object;
    .end local v5    # "$i$a$-use-PermissionService$getAllAppOpPermissionPackages$1":I
    .end local v6    # "permissionName":Ljava/lang/String;
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    .end local v11    # "$i$a$-forEach-PermissionService$getAllAppOpPermissionPackages$1$1":I
    .end local v12    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v13    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v14    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$forEach":I
    .end local v17    # "element$iv":Ljava/lang/Object;
    .end local v18    # "$i$a$-forEach-PermissionService$getAllAppOpPermissionPackages$1$1$1":I
    .end local v19    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local v21    # "$i$f$plusAssign":I
    .end local v22    # "packageNames":Landroid/util/ArraySet;
    .end local v25    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    :catchall_e0
    move-exception v0

    move-object v1, v0

    goto :goto_fc

    .line 1968
    .restart local v5    # "$i$a$-use-PermissionService$getAllAppOpPermissionPackages$1":I
    .restart local v6    # "permissionName":Ljava/lang/String;
    .restart local v7    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v8    # "$i$f$forEach":I
    .restart local v10    # "element$iv":Ljava/util/Map$Entry;
    .restart local v11    # "$i$a$-forEach-PermissionService$getAllAppOpPermissionPackages$1$1":I
    .restart local v12    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .restart local v13    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v14    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v15    # "$i$f$forEach":I
    .restart local v17    # "element$iv":Ljava/lang/Object;
    .restart local v18    # "$i$a$-forEach-PermissionService$getAllAppOpPermissionPackages$1$1$1":I
    .restart local v19    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .restart local v25    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    :cond_e3
    :goto_e3
    nop

    .line 3184
    .end local v6    # "permissionName":Ljava/lang/String;
    .end local v18    # "$i$a$-forEach-PermissionService$getAllAppOpPermissionPackages$1$1$1":I
    .end local v19    # "permission":Lcom/android/server/permission/access/permission/Permission;
    :goto_e4
    move-object/from16 v1, p0

    move-object/from16 v0, v25

    .end local v17    # "element$iv":Ljava/lang/Object;
    goto :goto_76

    .line 3194
    .end local v25    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .local v0, "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    :cond_e9
    move-object/from16 v25, v0

    .line 1969
    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v14    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$forEach":I
    .restart local v25    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    nop

    .line 3183
    .end local v11    # "$i$a$-forEach-PermissionService$getAllAppOpPermissionPackages$1$1":I
    .end local v12    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v13    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_ec
    move-object/from16 v1, p0

    move-object/from16 v0, v25

    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_46

    .line 3195
    .end local v25    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    :cond_f2
    move-object/from16 v25, v0

    .line 1970
    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v7    # "$this$forEach$iv":Ljava/util/Map;
    .end local v8    # "$i$f$forEach":I
    .restart local v25    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    nop

    .end local v5    # "$i$a$-use-PermissionService$getAllAppOpPermissionPackages$1":I
    .end local v25    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_f7
    .catchall {:try_start_39 .. :try_end_f7} :catchall_e0

    .line 1955
    const/4 v0, 0x0

    invoke-static {v4, v0}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 1971
    return-object v2

    .line 1955
    :goto_fc
    nop

    .end local v2    # "appOpPermissionPackageNames":Landroid/util/ArrayMap;
    .end local v3    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    :try_start_fd
    throw v1
    :try_end_fe
    .catchall {:try_start_fd .. :try_end_fe} :catchall_fe

    .restart local v2    # "appOpPermissionPackageNames":Landroid/util/ArrayMap;
    .restart local v3    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    :catchall_fe
    move-exception v0

    move-object v5, v0

    invoke-static {v4, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v5
.end method

.method public getAllPermissionGroups(I)Ljava/util/List;
    .registers 23
    .param p1, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/content/pm/PermissionGroupInfo;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 176
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    const/4 v2, 0x0

    if-nez v0, :cond_e

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_e
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v3

    move-object v0, v3

    .local v0, "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v4, 0x0

    .line 177
    .local v4, "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    :try_start_14
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v5

    .line 178
    .local v5, "callingUid":I
    invoke-direct {v1, v0, v5}, Lcom/android/server/permission/access/permission/PermissionService;->isUidInstantApp(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;I)Z

    move-result v6

    if-eqz v6, :cond_2c

    .line 179
    invoke-static {}, Lcom/android/server/permission/jarjar/kotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6
    :try_end_22
    .catchall {:try_start_14 .. :try_end_22} :catchall_26

    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v4    # "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    .end local v5    # "callingUid":I
    invoke-static {v3, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v6

    .line 184
    :catchall_26
    move-exception v0

    move/from16 v4, p1

    :goto_29
    move-object v2, v0

    goto/16 :goto_aa

    .line 182
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v4    # "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    .restart local v5    # "callingUid":I
    :cond_2c
    :try_start_2c
    iget-object v6, v1, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v6, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v7, 0x0

    .line 286
    .local v7, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v8, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v6}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v9

    if-nez v9, :cond_3f

    const-string/jumbo v9, "state"

    invoke-static {v9}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v9, v2

    :cond_3f
    invoke-direct {v8, v9}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v8, "$this$getAllPermissionGroups_u24lambda_u244_u24lambda_u242":Lcom/android/server/permission/access/GetStateScope;
    const/4 v9, 0x0

    .line 182
    .local v9, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getAllPermissionGroups$1$permissionGroups$1":I
    iget-object v10, v1, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v10, "$this$getAllPermissionGroups_u24lambda_u244_u24lambda_u242_u24lambda_u241":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v11, 0x0

    .line 182
    .local v11, "$i$a$-with-PermissionService$getAllPermissionGroups$1$permissionGroups$1$1":I
    invoke-virtual {v10, v8}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissionGroups(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v12

    .line 287
    .end local v8    # "$this$getAllPermissionGroups_u24lambda_u244_u24lambda_u242":Lcom/android/server/permission/access/GetStateScope;
    .end local v9    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getAllPermissionGroups$1$permissionGroups$1":I
    .end local v10    # "$this$getAllPermissionGroups_u24lambda_u244_u24lambda_u242_u24lambda_u241":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v11    # "$i$a$-with-PermissionService$getAllPermissionGroups$1$permissionGroups$1$1":I
    nop

    .line 182
    .end local v6    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v7    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    move-object v6, v12

    .line 184
    .local v6, "permissionGroups":Lcom/android/server/permission/access/immutable/IndexedMap;
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .local v7, "destination$iv":Ljava/util/Collection;
    move-object v8, v6

    .local v8, "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v9, 0x0

    .line 88
    .local v9, "$i$f$mapNotNullIndexedTo":I
    move-object v10, v8

    .local v10, "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v11, 0x0

    .line 47
    .local v11, "$i$f$forEachIndexed":I
    const/4 v12, 0x0

    .local v12, "index$iv$iv":I
    invoke-virtual {v10}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v13

    :goto_5a
    if-ge v12, v13, :cond_9e

    .line 48
    invoke-virtual {v10, v12}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v10, v12}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v15

    move/from16 v16, v12

    .local v14, "key$iv":Ljava/lang/Object;
    .local v15, "value$iv":Ljava/lang/Object;
    .local v16, "index$iv":I
    const/16 v17, 0x0

    .line 88
    .local v17, "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    move-object/from16 v18, v15

    check-cast v18, Landroid/content/pm/PermissionGroupInfo;

    move-object/from16 v19, v14

    check-cast v19, Ljava/lang/String;

    move-object/from16 v19, v18

    .local v19, "permissionGroup":Landroid/content/pm/PermissionGroupInfo;
    const/16 v18, 0x0

    .line 185
    .local v18, "$i$a$-mapNotNullIndexedTo-PermissionService$getAllPermissionGroups$1$1":I
    move-object/from16 v2, v19

    move/from16 v19, v4

    .end local v4    # "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    .local v2, "permissionGroup":Landroid/content/pm/PermissionGroupInfo;
    .local v19, "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    iget-object v4, v2, Landroid/content/pm/PermissionGroupInfo;->packageName:Ljava/lang/String;

    invoke-direct {v1, v0, v4, v5}, Lcom/android/server/permission/access/permission/PermissionService;->isPackageVisibleToUid(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;I)Z

    move-result v4
    :try_end_7e
    .catchall {:try_start_2c .. :try_end_7e} :catchall_26

    if-eqz v4, :cond_89

    .line 186
    move/from16 v4, p1

    :try_start_82
    invoke-direct {v1, v2, v4}, Lcom/android/server/permission/access/permission/PermissionService;->generatePermissionGroupInfo(Landroid/content/pm/PermissionGroupInfo;I)Landroid/content/pm/PermissionGroupInfo;

    move-result-object v20

    goto :goto_8d

    .line 184
    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v2    # "permissionGroup":Landroid/content/pm/PermissionGroupInfo;
    .end local v5    # "callingUid":I
    .end local v6    # "permissionGroups":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v7    # "destination$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v9    # "$i$f$mapNotNullIndexedTo":I
    .end local v10    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v11    # "$i$f$forEachIndexed":I
    .end local v12    # "index$iv$iv":I
    .end local v14    # "key$iv":Ljava/lang/Object;
    .end local v15    # "value$iv":Ljava/lang/Object;
    .end local v16    # "index$iv":I
    .end local v17    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    .end local v18    # "$i$a$-mapNotNullIndexedTo-PermissionService$getAllPermissionGroups$1$1":I
    .end local v19    # "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    :catchall_87
    move-exception v0

    goto :goto_29

    .line 188
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v2    # "permissionGroup":Landroid/content/pm/PermissionGroupInfo;
    .restart local v5    # "callingUid":I
    .restart local v6    # "permissionGroups":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v7    # "destination$iv":Ljava/util/Collection;
    .restart local v8    # "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v9    # "$i$f$mapNotNullIndexedTo":I
    .restart local v10    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v11    # "$i$f$forEachIndexed":I
    .restart local v12    # "index$iv$iv":I
    .restart local v14    # "key$iv":Ljava/lang/Object;
    .restart local v15    # "value$iv":Ljava/lang/Object;
    .restart local v16    # "index$iv":I
    .restart local v17    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    .restart local v18    # "$i$a$-mapNotNullIndexedTo-PermissionService$getAllPermissionGroups$1$1":I
    .restart local v19    # "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    :cond_89
    move/from16 v4, p1

    const/16 v20, 0x0

    .line 185
    :goto_8d
    nop

    .line 88
    .end local v2    # "permissionGroup":Landroid/content/pm/PermissionGroupInfo;
    .end local v18    # "$i$a$-mapNotNullIndexedTo-PermissionService$getAllPermissionGroups$1$1":I
    if-eqz v20, :cond_97

    move-object/from16 v2, v20

    .line 2882
    .local v2, "it$iv":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 88
    .local v18, "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv":I
    invoke-interface {v7, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_97
    .catchall {:try_start_82 .. :try_end_97} :catchall_87

    .line 48
    .end local v2    # "it$iv":Ljava/lang/Object;
    .end local v14    # "key$iv":Ljava/lang/Object;
    .end local v15    # "value$iv":Ljava/lang/Object;
    .end local v16    # "index$iv":I
    .end local v17    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    .end local v18    # "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv":I
    :cond_97
    nop

    .line 47
    add-int/lit8 v12, v12, 0x1

    move/from16 v4, v19

    const/4 v2, 0x0

    goto :goto_5a

    .end local v19    # "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    .restart local v4    # "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    :cond_9e
    move/from16 v19, v4

    move/from16 v4, p1

    .line 50
    .end local v4    # "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    .end local v12    # "index$iv$iv":I
    .restart local v19    # "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    nop

    .line 89
    .end local v10    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v11    # "$i$f$forEachIndexed":I
    nop

    .end local v7    # "destination$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v9    # "$i$f$mapNotNullIndexedTo":I
    nop

    .line 184
    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v5    # "callingUid":I
    .end local v6    # "permissionGroups":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v19    # "$i$a$-use-PermissionService$getAllPermissionGroups$1":I
    const/4 v0, 0x0

    invoke-static {v3, v0}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v7

    :goto_aa
    nop

    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "flags":I
    :try_start_ab
    throw v2
    :try_end_ac
    .catchall {:try_start_ab .. :try_end_ac} :catchall_ac

    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "flags":I
    :catchall_ac
    move-exception v0

    move-object v5, v0

    invoke-static {v3, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v5
.end method

.method public getAllPermissionStates(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/Map;
    .registers 27
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "deviceId"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/permission/PermissionManager$PermissionState;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 1118
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p3

    iget-object v0, v7, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    const-string/jumbo v0, "userManagerInternal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_14
    invoke-virtual {v0, v10}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    if-nez v0, :cond_35

    .line 1119
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAllPermissionStates: Unknown user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1120
    invoke-static {}, Lcom/android/server/permission/jarjar/kotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 1122
    :cond_35
    nop

    .line 1123
    nop

    .line 1124
    nop

    .line 1125
    nop

    .line 1126
    nop

    .line 1122
    const/4 v0, 0x1

    const/4 v2, 0x0

    const-string v3, "getAllPermissionStates"

    invoke-direct {v7, v10, v0, v2, v3}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfCrossUserPermission(IZZLjava/lang/String;)V

    .line 1128
    nop

    .line 1129
    nop

    .line 1130
    nop

    .line 1131
    nop

    .line 1130
    nop

    .line 1132
    const-string v0, "android.permission.GET_RUNTIME_PERMISSIONS"

    const-string v2, "android.permission.GRANT_RUNTIME_PERMISSIONS"

    const-string v4, "android.permission.REVOKE_RUNTIME_PERMISSIONS"

    filled-new-array {v2, v4, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1130
    nop

    .line 1128
    invoke-direct {v7, v3, v0}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfAnyPermission(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1136
    iget-object v0, v7, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v0, :cond_5f

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_5f
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v2

    move-object v0, v2

    .line 2876
    .local v0, "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    const/4 v3, 0x0

    .line 1136
    .local v3, "$i$a$-use-PermissionService$getAllPermissionStates$packageState$1":I
    :try_start_65
    invoke-interface {v0, v8}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v4
    :try_end_69
    .catchall {:try_start_65 .. :try_end_69} :catchall_12b

    .end local v0    # "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .end local v3    # "$i$a$-use-PermissionService$getAllPermissionStates$packageState$1":I
    invoke-static {v2, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 1135
    move-object v0, v4

    .line 1137
    .local v0, "packageState":Lcom/android/server/pm/pkg/PackageState;
    if-nez v0, :cond_8a

    .line 1138
    sget-object v1, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getAllPermissionStates: Unknown package "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1139
    invoke-static {}, Lcom/android/server/permission/jarjar/kotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    return-object v1

    .line 1142
    :cond_8a
    iget-object v11, v7, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v11, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v12, 0x0

    .line 286
    .local v12, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v2, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v11}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v3

    if-nez v3, :cond_9d

    const-string/jumbo v3, "state"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_9e

    :cond_9d
    move-object v1, v3

    :goto_9e
    invoke-direct {v2, v1}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    move-object v13, v2

    .local v13, "$this$getAllPermissionStates_u24lambda_u2471":Lcom/android/server/permission/access/GetStateScope;
    const/4 v14, 0x0

    .line 1144
    .local v14, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getAllPermissionStates$1":I
    const-string v1, "default:0"

    invoke-static {v9, v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b7

    .line 1145
    iget-object v1, v7, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v1, "$this$getAllPermissionStates_u24lambda_u2471_u24lambda_u2468":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v2, 0x0

    .line 1145
    .local v2, "$i$a$-with-PermissionService$getAllPermissionStates$1$permissionFlags$1":I
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v3

    invoke-virtual {v1, v13, v3, v10}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getAllPermissionFlags(Lcom/android/server/permission/access/GetStateScope;II)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v1

    .end local v1    # "$this$getAllPermissionStates_u24lambda_u2471_u24lambda_u2468":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v2    # "$i$a$-with-PermissionService$getAllPermissionStates$1$permissionFlags$1":I
    goto :goto_c3

    .line 1147
    :cond_b7
    iget-object v1, v7, Lcom/android/server/permission/access/permission/PermissionService;->devicePolicy:Lcom/android/server/permission/access/permission/DevicePermissionPolicy;

    .local v1, "$this$getAllPermissionStates_u24lambda_u2471_u24lambda_u2469":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    const/4 v2, 0x0

    .line 1148
    .local v2, "$i$a$-with-PermissionService$getAllPermissionStates$1$permissionFlags$2":I
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v3

    invoke-virtual {v1, v13, v3, v9, v10}, Lcom/android/server/permission/access/permission/DevicePermissionPolicy;->getAllPermissionFlags(Lcom/android/server/permission/access/GetStateScope;ILjava/lang/String;I)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v1

    .line 1147
    .end local v1    # "$this$getAllPermissionStates_u24lambda_u2471_u24lambda_u2469":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    .end local v2    # "$i$a$-with-PermissionService$getAllPermissionStates$1$permissionFlags$2":I
    nop

    :goto_c3
    nop

    .line 1144
    if-nez v1, :cond_cb

    .line 1150
    invoke-static {}, Lcom/android/server/permission/jarjar/kotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    return-object v1

    .line 1144
    :cond_cb
    nop

    .line 1143
    move-object v15, v1

    .line 1151
    .local v15, "permissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    move-object/from16 v16, v1

    .line 1152
    .local v16, "permissionStates":Landroid/util/ArrayMap;
    move-object v6, v15

    .local v6, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/16 v17, 0x0

    .line 47
    .local v17, "$i$f$forEachIndexed":I
    const/4 v1, 0x0

    .local v1, "index$iv":I
    invoke-virtual {v6}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v5

    move v4, v1

    .end local v1    # "index$iv":I
    .local v4, "index$iv":I
    :goto_dd
    if-ge v4, v5, :cond_128

    .line 48
    invoke-virtual {v6, v4}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v6, v4}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v3

    .local v3, "flags":I
    check-cast v1, Ljava/lang/String;

    .local v1, "permissionName":Ljava/lang/String;
    move-object v2, v1

    .end local v1    # "permissionName":Ljava/lang/String;
    .local v2, "permissionName":Ljava/lang/String;
    const/16 v18, 0x0

    .line 1153
    .local v18, "$i$a$-forEachIndexed-PermissionService$getAllPermissionStates$1$1":I
    move-object/from16 v1, p0

    move-object/from16 v19, v2

    .end local v2    # "permissionName":Ljava/lang/String;
    .local v19, "permissionName":Ljava/lang/String;
    move-object v2, v13

    move v7, v3

    .end local v3    # "flags":I
    .local v7, "flags":I
    move-object v3, v0

    move/from16 v20, v4

    .end local v4    # "index$iv":I
    .local v20, "index$iv":I
    move/from16 v4, p3

    move/from16 v21, v5

    move-object/from16 v5, v19

    move-object/from16 v22, v6

    .end local v6    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v22, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    move-object/from16 v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->isPermissionGranted(Lcom/android/server/permission/access/GetStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 1154
    .local v1, "granted":Z
    sget-object v2, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v2, v7}, Lcom/android/server/permission/access/permission/PermissionFlags;->toApiFlags(I)I

    move-result v2

    .line 1155
    .local v2, "apiFlags":I
    new-instance v3, Landroid/permission/PermissionManager$PermissionState;

    invoke-direct {v3, v1, v2}, Landroid/permission/PermissionManager$PermissionState;-><init>(ZI)V

    .local v3, "value$iv":Ljava/lang/Object;
    move-object/from16 v4, v16

    .local v4, "$this$set$iv":Landroid/util/ArrayMap;
    const/4 v5, 0x0

    .line 99
    .local v5, "$i$f$set":I
    move-object/from16 v6, v19

    .end local v19    # "permissionName":Ljava/lang/String;
    .local v6, "permissionName":Ljava/lang/String;
    invoke-virtual {v4, v6, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    nop

    .line 1156
    .end local v3    # "value$iv":Ljava/lang/Object;
    .end local v4    # "$this$set$iv":Landroid/util/ArrayMap;
    .end local v5    # "$i$f$set":I
    nop

    .line 48
    .end local v1    # "granted":Z
    .end local v2    # "apiFlags":I
    .end local v6    # "permissionName":Ljava/lang/String;
    .end local v7    # "flags":I
    .end local v18    # "$i$a$-forEachIndexed-PermissionService$getAllPermissionStates$1$1":I
    nop

    .line 47
    add-int/lit8 v4, v20, 0x1

    move-object/from16 v7, p0

    move/from16 v5, v21

    move-object/from16 v6, v22

    .end local v20    # "index$iv":I
    .local v4, "index$iv":I
    goto :goto_dd

    .end local v22    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v6, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    :cond_128
    nop

    .line 50
    .end local v4    # "index$iv":I
    nop

    .line 1157
    .end local v6    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v17    # "$i$f$forEachIndexed":I
    return-object v16

    .line 1136
    .end local v0    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v12    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local v13    # "$this$getAllPermissionStates_u24lambda_u2471":Lcom/android/server/permission/access/GetStateScope;
    .end local v14    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getAllPermissionStates$1":I
    .end local v15    # "permissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v16    # "permissionStates":Landroid/util/ArrayMap;
    :catchall_12b
    move-exception v0

    move-object v1, v0

    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "deviceId":Ljava/lang/String;
    .end local p3    # "userId":I
    :try_start_12d
    throw v1
    :try_end_12e
    .catchall {:try_start_12d .. :try_end_12e} :catchall_12e

    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "deviceId":Ljava/lang/String;
    .restart local p3    # "userId":I
    :catchall_12e
    move-exception v0

    move-object v3, v0

    invoke-static {v2, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public getAllPermissionsWithProtection(I)Ljava/util/List;
    .registers 26
    .param p1, "protection"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/content/pm/PermissionInfo;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 325
    move-object/from16 v6, p0

    .local v6, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/4 v7, 0x0

    .line 337
    .local v7, "$i$f$getPermissionsWithProtectionOrProtectionFlags":I
    iget-object v0, v6, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v1, 0x0

    .line 286
    .local v1, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v2, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v3

    const/4 v8, 0x0

    if-nez v3, :cond_17

    const-string/jumbo v3, "state"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v8

    :cond_17
    invoke-direct {v2, v3}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v2, "$this$getPermissionsWithProtectionOrProtectionFlags_u24lambda_u2421$iv":Lcom/android/server/permission/access/GetStateScope;
    const/4 v3, 0x0

    .line 337
    .local v3, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionsWithProtectionOrProtectionFlags$permissions$1$iv":I
    iget-object v4, v6, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2903
    .local v4, "$this$getPermissionsWithProtectionOrProtectionFlags_u24lambda_u2421_u24lambda_u2420$iv":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v5, 0x0

    .line 337
    .local v5, "$i$a$-with-PermissionService$getPermissionsWithProtectionOrProtectionFlags$permissions$1$1$iv":I
    invoke-virtual {v4, v2}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v4

    .line 287
    .end local v2    # "$this$getPermissionsWithProtectionOrProtectionFlags_u24lambda_u2421$iv":Lcom/android/server/permission/access/GetStateScope;
    .end local v3    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionsWithProtectionOrProtectionFlags$permissions$1$iv":I
    .end local v4    # "$this$getPermissionsWithProtectionOrProtectionFlags_u24lambda_u2421_u24lambda_u2420$iv":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v5    # "$i$a$-with-PermissionService$getPermissionsWithProtectionOrProtectionFlags$permissions$1$1$iv":I
    nop

    .line 337
    .end local v0    # "this_$iv$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v1    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    move-object v9, v4

    .line 339
    .local v9, "permissions$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v9

    .local v10, "$this$mapNotNullIndexedTo$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    move-object v11, v0

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .local v11, "destination$iv$iv":Ljava/util/Collection;
    const/4 v12, 0x0

    .line 88
    .local v12, "$i$f$mapNotNullIndexedTo":I
    move-object v13, v10

    .local v13, "$this$forEachIndexed$iv$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v14, 0x0

    .line 47
    .local v14, "$i$f$forEachIndexed":I
    const/4 v0, 0x0

    .local v0, "index$iv$iv$iv":I
    invoke-virtual {v13}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v15

    move v5, v0

    .end local v0    # "index$iv$iv$iv":I
    .local v5, "index$iv$iv$iv":I
    :goto_34
    if-ge v5, v15, :cond_86

    .line 48
    invoke-virtual {v13, v5}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v16

    .local v16, "key$iv$iv":Ljava/lang/Object;
    invoke-virtual {v13, v5}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v17

    .local v17, "value$iv$iv":Ljava/lang/Object;
    move/from16 v18, v5

    .local v18, "index$iv$iv":I
    const/16 v19, 0x0

    .line 88
    .local v19, "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv$iv":I
    move-object/from16 v20, v17

    check-cast v20, Lcom/android/server/permission/access/permission/Permission;

    .local v20, "permission$iv":Lcom/android/server/permission/access/permission/Permission;
    move-object/from16 v0, v16

    check-cast v0, Ljava/lang/String;

    const/16 v21, 0x0

    .line 340
    .local v21, "$i$a$-mapNotNullIndexedTo-PermissionService$getPermissionsWithProtectionOrProtectionFlags$1$iv":I
    move-object/from16 v0, v20

    .local v0, "permission":Lcom/android/server/permission/access/permission/Permission;
    const/4 v1, 0x0

    .line 326
    .local v1, "$i$a$-getPermissionsWithProtectionOrProtectionFlags-PermissionService$getAllPermissionsWithProtection$1":I
    move-object v2, v0

    .local v2, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 48
    .local v3, "$i$f$getProtection":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/pm/PermissionInfo;->getProtection()I

    move-result v2

    .line 326
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$getProtection":I
    move/from16 v4, p1

    if-ne v2, v4, :cond_5f

    const/4 v2, 0x1

    goto :goto_60

    :cond_5f
    const/4 v2, 0x0

    .line 340
    .end local v0    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local v1    # "$i$a$-getPermissionsWithProtectionOrProtectionFlags-PermissionService$getAllPermissionsWithProtection$1":I
    :goto_60
    if-eqz v2, :cond_76

    .line 341
    const/16 v22, 0x2

    const/16 v23, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, v6

    move-object/from16 v1, v20

    move/from16 v4, v22

    move/from16 v22, v5

    .end local v5    # "index$iv$iv$iv":I
    .local v22, "index$iv$iv$iv":I
    move-object/from16 v5, v23

    invoke-static/range {v0 .. v5}, Lcom/android/server/permission/access/permission/PermissionService;->generatePermissionInfo$default(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/permission/Permission;IIILjava/lang/Object;)Landroid/content/pm/PermissionInfo;

    move-result-object v0

    goto :goto_79

    .line 343
    .end local v22    # "index$iv$iv$iv":I
    .restart local v5    # "index$iv$iv$iv":I
    :cond_76
    move/from16 v22, v5

    .end local v5    # "index$iv$iv$iv":I
    .restart local v22    # "index$iv$iv$iv":I
    move-object v0, v8

    .line 340
    :goto_79
    nop

    .line 88
    .end local v20    # "permission$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v21    # "$i$a$-mapNotNullIndexedTo-PermissionService$getPermissionsWithProtectionOrProtectionFlags$1$iv":I
    nop

    nop

    if-eqz v0, :cond_82

    .line 2903
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 88
    .local v1, "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv$iv":I
    invoke-interface {v11, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 48
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv$iv":I
    .end local v16    # "key$iv$iv":Ljava/lang/Object;
    .end local v17    # "value$iv$iv":Ljava/lang/Object;
    .end local v18    # "index$iv$iv":I
    .end local v19    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv$iv":I
    :cond_82
    nop

    .line 47
    add-int/lit8 v5, v22, 0x1

    .end local v22    # "index$iv$iv$iv":I
    .restart local v5    # "index$iv$iv$iv":I
    goto :goto_34

    :cond_86
    nop

    .line 50
    .end local v5    # "index$iv$iv$iv":I
    nop

    .line 89
    .end local v13    # "$this$forEachIndexed$iv$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v14    # "$i$f$forEachIndexed":I
    nop

    .line 339
    .end local v10    # "$this$mapNotNullIndexedTo$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$i$f$mapNotNullIndexedTo":I
    nop

    .line 327
    .end local v6    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v7    # "$i$f$getPermissionsWithProtectionOrProtectionFlags":I
    .end local v9    # "permissions$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    return-object v11
.end method

.method public getAllPermissionsWithProtectionFlags(I)Ljava/util/List;
    .registers 26
    .param p1, "protectionFlags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/content/pm/PermissionInfo;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 330
    move-object/from16 v6, p0

    .local v6, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/4 v7, 0x0

    .line 337
    .local v7, "$i$f$getPermissionsWithProtectionOrProtectionFlags":I
    iget-object v0, v6, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v1, 0x0

    .line 286
    .local v1, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v2, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v3

    const/4 v8, 0x0

    if-nez v3, :cond_17

    const-string/jumbo v3, "state"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v8

    :cond_17
    invoke-direct {v2, v3}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v2, "$this$getPermissionsWithProtectionOrProtectionFlags_u24lambda_u2421$iv":Lcom/android/server/permission/access/GetStateScope;
    const/4 v3, 0x0

    .line 337
    .local v3, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionsWithProtectionOrProtectionFlags$permissions$1$iv":I
    iget-object v4, v6, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2918
    .local v4, "$this$getPermissionsWithProtectionOrProtectionFlags_u24lambda_u2421_u24lambda_u2420$iv":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v5, 0x0

    .line 337
    .local v5, "$i$a$-with-PermissionService$getPermissionsWithProtectionOrProtectionFlags$permissions$1$1$iv":I
    invoke-virtual {v4, v2}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v4

    .line 287
    .end local v2    # "$this$getPermissionsWithProtectionOrProtectionFlags_u24lambda_u2421$iv":Lcom/android/server/permission/access/GetStateScope;
    .end local v3    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionsWithProtectionOrProtectionFlags$permissions$1$iv":I
    .end local v4    # "$this$getPermissionsWithProtectionOrProtectionFlags_u24lambda_u2421_u24lambda_u2420$iv":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v5    # "$i$a$-with-PermissionService$getPermissionsWithProtectionOrProtectionFlags$permissions$1$1$iv":I
    nop

    .line 337
    .end local v0    # "this_$iv$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v1    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    move-object v9, v4

    .line 339
    .local v9, "permissions$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v9

    .local v10, "$this$mapNotNullIndexedTo$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    move-object v11, v0

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .local v11, "destination$iv$iv":Ljava/util/Collection;
    const/4 v12, 0x0

    .line 88
    .local v12, "$i$f$mapNotNullIndexedTo":I
    move-object v13, v10

    .local v13, "$this$forEachIndexed$iv$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v14, 0x0

    .line 47
    .local v14, "$i$f$forEachIndexed":I
    const/4 v0, 0x0

    .local v0, "index$iv$iv$iv":I
    invoke-virtual {v13}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v15

    move v5, v0

    .end local v0    # "index$iv$iv$iv":I
    .local v5, "index$iv$iv$iv":I
    :goto_34
    if-ge v5, v15, :cond_85

    .line 48
    invoke-virtual {v13, v5}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v16

    .local v16, "key$iv$iv":Ljava/lang/Object;
    invoke-virtual {v13, v5}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v17

    .local v17, "value$iv$iv":Ljava/lang/Object;
    move/from16 v18, v5

    .local v18, "index$iv$iv":I
    const/16 v19, 0x0

    .line 88
    .local v19, "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv$iv":I
    move-object/from16 v20, v17

    check-cast v20, Lcom/android/server/permission/access/permission/Permission;

    .local v20, "permission$iv":Lcom/android/server/permission/access/permission/Permission;
    move-object/from16 v0, v16

    check-cast v0, Ljava/lang/String;

    const/16 v21, 0x0

    .line 340
    .local v21, "$i$a$-mapNotNullIndexedTo-PermissionService$getPermissionsWithProtectionOrProtectionFlags$1$iv":I
    move-object/from16 v0, v20

    .local v0, "permission":Lcom/android/server/permission/access/permission/Permission;
    const/4 v1, 0x0

    .line 331
    .local v1, "$i$a$-getPermissionsWithProtectionOrProtectionFlags-PermissionService$getAllPermissionsWithProtectionFlags$1":I
    move-object v2, v0

    .local v2, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 63
    .local v3, "$i$f$getProtectionFlags":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/pm/PermissionInfo;->getProtectionFlags()I

    move-result v2

    .line 331
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$getProtectionFlags":I
    move/from16 v4, p1

    invoke-static {v2, v4}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0

    .line 340
    .end local v0    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local v1    # "$i$a$-getPermissionsWithProtectionOrProtectionFlags-PermissionService$getAllPermissionsWithProtectionFlags$1":I
    if-eqz v0, :cond_75

    .line 341
    const/16 v22, 0x2

    const/16 v23, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, v6

    move-object/from16 v1, v20

    move/from16 v4, v22

    move/from16 v22, v5

    .end local v5    # "index$iv$iv$iv":I
    .local v22, "index$iv$iv$iv":I
    move-object/from16 v5, v23

    invoke-static/range {v0 .. v5}, Lcom/android/server/permission/access/permission/PermissionService;->generatePermissionInfo$default(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/permission/Permission;IIILjava/lang/Object;)Landroid/content/pm/PermissionInfo;

    move-result-object v0

    goto :goto_78

    .line 343
    .end local v22    # "index$iv$iv$iv":I
    .restart local v5    # "index$iv$iv$iv":I
    :cond_75
    move/from16 v22, v5

    .end local v5    # "index$iv$iv$iv":I
    .restart local v22    # "index$iv$iv$iv":I
    move-object v0, v8

    .line 340
    :goto_78
    nop

    .line 88
    .end local v20    # "permission$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v21    # "$i$a$-mapNotNullIndexedTo-PermissionService$getPermissionsWithProtectionOrProtectionFlags$1$iv":I
    nop

    nop

    if-eqz v0, :cond_81

    .line 2918
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 88
    .local v1, "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv$iv":I
    invoke-interface {v11, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 48
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv$iv":I
    .end local v16    # "key$iv$iv":Ljava/lang/Object;
    .end local v17    # "value$iv$iv":Ljava/lang/Object;
    .end local v18    # "index$iv$iv":I
    .end local v19    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv$iv":I
    :cond_81
    nop

    .line 47
    add-int/lit8 v5, v22, 0x1

    .end local v22    # "index$iv$iv$iv":I
    .restart local v5    # "index$iv$iv$iv":I
    goto :goto_34

    :cond_85
    nop

    .line 50
    .end local v5    # "index$iv$iv$iv":I
    nop

    .line 89
    .end local v13    # "$this$forEachIndexed$iv$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v14    # "$i$f$forEachIndexed":I
    nop

    .line 339
    .end local v10    # "$this$mapNotNullIndexedTo$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$i$f$mapNotNullIndexedTo":I
    nop

    .line 332
    .end local v6    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v7    # "$i$f$getPermissionsWithProtectionOrProtectionFlags":I
    .end local v9    # "permissions$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    return-object v11
.end method

.method public getAllowlistedRestrictedPermissions(Ljava/lang/String;II)Ljava/util/ArrayList;
    .registers 11
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "allowlistedFlags"    # I
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 1542
    if-eqz p1, :cond_c5

    .line 1543
    const/4 v0, 0x7

    invoke-static {p2, v0}, Lcom/android/internal/util/Preconditions;->checkFlagsArgument(II)I

    .line 1544
    const-string/jumbo v0, "userId cannot be null"

    invoke-static {p3, v0}, Lcom/android/internal/util/Preconditions;->checkArgumentNonnegative(ILjava/lang/String;)I

    .line 1546
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    const/4 v1, 0x0

    if-nez v0, :cond_18

    const-string/jumbo v0, "userManagerInternal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_18
    invoke-virtual {v0, p3}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    if-nez v0, :cond_35

    .line 1547
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AllowlistedRestrictedPermission api: Unknown user "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1548
    return-object v1

    .line 1551
    :cond_35
    nop

    .line 1552
    nop

    .line 1553
    nop

    .line 1554
    nop

    .line 1555
    nop

    .line 1551
    const/4 v0, 0x0

    const-string v2, "getAllowlistedRestrictedPermissions"

    invoke-direct {p0, p3, v0, v0, v2}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfCrossUserPermission(IZZLjava/lang/String;)V

    .line 1558
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 1560
    .local v2, "callingUid":I
    iget-object v3, p0, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v3, :cond_4f

    const-string/jumbo v3, "packageManagerLocal"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v1

    :cond_4f
    invoke-direct {p0, v3, v2, p3}, Lcom/android/server/permission/access/permission/PermissionService;->withFilteredSnapshot(Lcom/android/server/pm/PackageManagerLocal;II)Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v3

    move-object v4, v3

    .local v4, "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    const/4 v5, 0x0

    .line 1561
    .local v5, "$i$a$-use-PermissionService$getAllowlistedRestrictedPermissions$packageState$1":I
    :try_start_55
    invoke-interface {v4, p1}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v6
    :try_end_59
    .catchall {:try_start_55 .. :try_end_59} :catchall_be

    .line 1560
    .end local v4    # "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .end local v5    # "$i$a$-use-PermissionService$getAllowlistedRestrictedPermissions$packageState$1":I
    invoke-static {v3, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    if-nez v6, :cond_5f

    .line 1562
    return-object v1

    .line 1560
    :cond_5f
    nop

    .line 1559
    move-object v3, v6

    .line 1563
    .local v3, "packageState":Lcom/android/server/pm/pkg/PackageState;
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v4

    if-nez v4, :cond_68

    return-object v1

    .line 1566
    .local v4, "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_68
    iget-object v5, p0, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    .line 1567
    nop

    .line 1566
    const-string v6, "android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-virtual {v5, v6}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_75

    move v0, v6

    .line 1565
    :cond_75
    nop

    .line 1570
    .local v0, "isCallerPrivileged":Z
    nop

    .line 1571
    invoke-static {p2, v6}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v5

    if-eqz v5, :cond_89

    .line 1572
    if-eqz v0, :cond_80

    goto :goto_89

    .line 1574
    :cond_80
    new-instance v1, Ljava/lang/SecurityException;

    .line 1575
    nop

    .line 1574
    const-string v5, "Querying system allowlist requires android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-direct {v1, v5}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1581
    :cond_89
    :goto_89
    iget-object v5, p0, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v5, :cond_94

    const-string/jumbo v5, "packageManagerInternal"

    invoke-static {v5}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_95

    :cond_94
    move-object v1, v5

    :goto_95
    invoke-virtual {v1, v4, v2}, Landroid/content/pm/PackageManagerInternal;->isCallerInstallerOfRecord(Lcom/android/server/pm/pkg/AndroidPackage;I)Z

    move-result v1

    .line 1580
    nop

    .line 1583
    .local v1, "isCallerInstallerOnRecord":Z
    nop

    .line 1584
    nop

    .line 1585
    nop

    .line 1584
    const/4 v5, 0x6

    invoke-static {p2, v5}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasAnyBit(II)Z

    move-result v5

    if-eqz v5, :cond_b2

    .line 1589
    if-nez v0, :cond_a8

    if-eqz v1, :cond_a9

    :cond_a8
    goto :goto_b2

    .line 1590
    :cond_a9
    new-instance v5, Ljava/lang/SecurityException;

    .line 1591
    nop

    .line 1590
    const-string v6, "Querying upgrade or installer allowlist requires being installer on record or android.permission.WHITELIST_RESTRICTED_PERMISSIONS"

    invoke-direct {v5, v6}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 1597
    :cond_b2
    :goto_b2
    nop

    .line 1598
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v5

    .line 1599
    nop

    .line 1600
    nop

    .line 1597
    invoke-direct {p0, v5, p2, p3}, Lcom/android/server/permission/access/permission/PermissionService;->getAllowlistedRestrictedPermissionsUnchecked(III)Ljava/util/ArrayList;

    move-result-object v5

    return-object v5

    .line 1560
    .end local v0    # "isCallerPrivileged":Z
    .end local v1    # "isCallerInstallerOnRecord":Z
    .end local v3    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v4    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    :catchall_be
    move-exception v0

    .end local v2    # "callingUid":I
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "allowlistedFlags":I
    .end local p3    # "userId":I
    :try_start_bf
    throw v0
    :try_end_c0
    .catchall {:try_start_bf .. :try_end_c0} :catchall_c0

    .restart local v2    # "callingUid":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "allowlistedFlags":I
    .restart local p3    # "userId":I
    :catchall_c0
    move-exception v1

    invoke-static {v3, v0}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v1

    .line 2876
    .end local v2    # "callingUid":I
    :cond_c5
    const/4 v0, 0x0

    .line 1542
    .local v0, "$i$a$-requireNotNull-PermissionService$getAllowlistedRestrictedPermissions$1":I
    nop

    .end local v0    # "$i$a$-requireNotNull-PermissionService$getAllowlistedRestrictedPermissions$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "packageName cannot be null"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic getAllowlistedRestrictedPermissions(Ljava/lang/String;II)Ljava/util/List;
    .registers 5
    .param p1, "p0"    # Ljava/lang/String;
    .param p2, "p1"    # I
    .param p3, "p2"    # I

    .line 108
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/permission/access/permission/PermissionService;->getAllowlistedRestrictedPermissions(Ljava/lang/String;II)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public getAppOpPermissionPackages(Ljava/lang/String;)[Ljava/lang/String;
    .registers 20
    .param p1, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 1929
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    if-eqz v2, :cond_cb

    .line 1930
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    move-object v3, v0

    .line 1932
    .local v3, "packageNames":Landroid/util/ArraySet;
    iget-object v0, v1, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v4, 0x0

    .line 286
    .local v4, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v5, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v6

    if-nez v6, :cond_1f

    const-string/jumbo v6, "state"

    invoke-static {v6}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v6, 0x0

    :cond_1f
    invoke-direct {v5, v6}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v5, "$this$getAppOpPermissionPackages_u24lambda_u24122":Lcom/android/server/permission/access/GetStateScope;
    const/4 v6, 0x0

    .line 1932
    .local v6, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getAppOpPermissionPackages$permission$1":I
    iget-object v8, v1, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v8, "$this$getAppOpPermissionPackages_u24lambda_u24122_u24lambda_u24121":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v9, 0x0

    .line 1932
    .local v9, "$i$a$-with-PermissionService$getAppOpPermissionPackages$permission$1$1":I
    invoke-virtual {v8, v5}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v10

    invoke-virtual {v10, v2}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/permission/access/permission/Permission;

    .line 287
    .end local v5    # "$this$getAppOpPermissionPackages_u24lambda_u24122":Lcom/android/server/permission/access/GetStateScope;
    .end local v6    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getAppOpPermissionPackages$permission$1":I
    .end local v8    # "$this$getAppOpPermissionPackages_u24lambda_u24122_u24lambda_u24121":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v9    # "$i$a$-with-PermissionService$getAppOpPermissionPackages$permission$1$1":I
    nop

    .line 1932
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v4    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    move-object v4, v10

    .line 1933
    .local v4, "permission":Lcom/android/server/permission/access/permission/Permission;
    const/4 v0, 0x0

    if-eqz v4, :cond_49

    move-object v5, v4

    .local v5, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v6, 0x0

    .line 66
    .local v6, "$i$f$isAppOp":I
    move-object v8, v5

    .local v8, "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v9, 0x0

    .line 63
    .local v9, "$i$f$getProtectionFlags":I
    invoke-virtual {v8}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/pm/PermissionInfo;->getProtectionFlags()I

    move-result v8

    .line 66
    .end local v8    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v9    # "$i$f$getProtectionFlags":I
    const/16 v9, 0x40

    invoke-static {v8, v9}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v5

    .line 1933
    .end local v5    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v6    # "$i$f$isAppOp":I
    if-nez v5, :cond_51

    .line 1934
    :cond_49
    move-object v5, v3

    .local v5, "$this$toTypedArray$iv":Ljava/util/Collection;
    const/4 v6, 0x0

    .line 3173
    .local v6, "$i$f$toTypedArray":I
    move-object v8, v5

    .line 3174
    .local v8, "thisCollection$iv":Ljava/util/Collection;
    new-array v9, v0, [Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 1937
    .end local v5    # "$this$toTypedArray$iv":Ljava/util/Collection;
    .end local v6    # "$i$f$toTypedArray":I
    .end local v8    # "thisCollection$iv":Ljava/util/Collection;
    :cond_51
    iget-object v5, v1, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v5, :cond_5c

    const-string/jumbo v5, "packageManagerLocal"

    invoke-static {v5}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v5, 0x0

    :cond_5c
    invoke-interface {v5}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v5

    move-object v6, v5

    .local v6, "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v8, 0x0

    .line 1938
    .local v8, "$i$a$-use-PermissionService$getAppOpPermissionPackages$2":I
    :try_start_62
    invoke-interface {v6}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v9

    .local v9, "$this$forEach$iv":Ljava/util/Map;
    const/4 v10, 0x0

    .line 3175
    .local v10, "$i$f$forEach":I
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_6f
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_ae

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    .local v12, "element$iv":Ljava/util/Map$Entry;
    const/4 v13, 0x0

    .line 1938
    .local v13, "$i$a$-forEach-PermissionService$getAppOpPermissionPackages$2$1":I
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/pm/pkg/PackageState;

    .line 1939
    .local v14, "packageState":Lcom/android/server/pm/pkg/PackageState;
    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageState;->isApex()Z

    move-result v15

    if-eqz v15, :cond_89

    .line 1940
    goto :goto_ac

    .line 1942
    :cond_89
    invoke-interface {v14}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v15

    if-nez v15, :cond_90

    goto :goto_ac

    .line 1943
    .local v15, "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_90
    invoke-interface {v15}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ab

    .line 1944
    invoke-interface {v15}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .local v0, "value$iv":Ljava/lang/Object;
    move-object/from16 v16, v3

    .local v16, "$this$plusAssign$iv":Landroid/util/ArraySet;
    const/16 v17, 0x0

    .line 72
    .local v17, "$i$f$plusAssign":I
    move-object/from16 v7, v16

    .end local v16    # "$this$plusAssign$iv":Landroid/util/ArraySet;
    .local v7, "$this$plusAssign$iv":Landroid/util/ArraySet;
    invoke-virtual {v7, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 73
    goto :goto_ab

    .line 1937
    .end local v0    # "value$iv":Ljava/lang/Object;
    .end local v6    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v7    # "$this$plusAssign$iv":Landroid/util/ArraySet;
    .end local v8    # "$i$a$-use-PermissionService$getAppOpPermissionPackages$2":I
    .end local v9    # "$this$forEach$iv":Ljava/util/Map;
    .end local v10    # "$i$f$forEach":I
    .end local v12    # "element$iv":Ljava/util/Map$Entry;
    .end local v13    # "$i$a$-forEach-PermissionService$getAppOpPermissionPackages$2$1":I
    .end local v14    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v15    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v17    # "$i$f$plusAssign":I
    :catchall_a8
    move-exception v0

    move-object v6, v0

    goto :goto_c3

    .line 1946
    .restart local v6    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v8    # "$i$a$-use-PermissionService$getAppOpPermissionPackages$2":I
    .restart local v9    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v10    # "$i$f$forEach":I
    .restart local v12    # "element$iv":Ljava/util/Map$Entry;
    .restart local v13    # "$i$a$-forEach-PermissionService$getAppOpPermissionPackages$2$1":I
    .restart local v14    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .restart local v15    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    :cond_ab
    :goto_ab
    nop

    .line 3175
    .end local v13    # "$i$a$-forEach-PermissionService$getAppOpPermissionPackages$2$1":I
    .end local v14    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v15    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_ac
    const/4 v0, 0x0

    .end local v12    # "element$iv":Ljava/util/Map$Entry;
    goto :goto_6f

    .line 3178
    :cond_ae
    nop

    .line 1947
    .end local v9    # "$this$forEach$iv":Ljava/util/Map;
    .end local v10    # "$i$f$forEach":I
    nop

    .end local v6    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v8    # "$i$a$-use-PermissionService$getAppOpPermissionPackages$2":I
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_b2
    .catchall {:try_start_62 .. :try_end_b2} :catchall_a8

    .line 1937
    const/4 v0, 0x0

    invoke-static {v5, v0}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 1949
    move-object v0, v3

    .local v0, "$this$toTypedArray$iv":Ljava/util/Collection;
    const/4 v5, 0x0

    .line 3179
    .local v5, "$i$f$toTypedArray":I
    move-object v6, v0

    .line 3180
    .local v6, "thisCollection$iv":Ljava/util/Collection;
    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$toTypedArray$iv":Ljava/util/Collection;
    .end local v5    # "$i$f$toTypedArray":I
    .end local v6    # "thisCollection$iv":Ljava/util/Collection;
    check-cast v0, [Ljava/lang/String;

    .line 1949
    return-object v0

    .line 1937
    :goto_c3
    nop

    .end local v3    # "packageNames":Landroid/util/ArraySet;
    .end local v4    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "permissionName":Ljava/lang/String;
    :try_start_c4
    throw v6
    :try_end_c5
    .catchall {:try_start_c4 .. :try_end_c5} :catchall_c5

    .restart local v3    # "packageNames":Landroid/util/ArraySet;
    .restart local v4    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "permissionName":Ljava/lang/String;
    :catchall_c5
    move-exception v0

    move-object v7, v0

    invoke-static {v5, v6}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v7

    .line 2876
    .end local v3    # "packageNames":Landroid/util/ArraySet;
    .end local v4    # "permission":Lcom/android/server/permission/access/permission/Permission;
    :cond_cb
    const/4 v0, 0x0

    .line 1929
    .local v0, "$i$a$-requireNotNull-PermissionService$getAppOpPermissionPackages$1":I
    nop

    .end local v0    # "$i$a$-requireNotNull-PermissionService$getAppOpPermissionPackages$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v3, "permissionName cannot be null"

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDefaultPermissionGrantFingerprint(I)Ljava/lang/String;
    .registers 7
    .param p1, "userId"    # I
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 2302
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v1, 0x0

    .line 286
    .local v1, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v2, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v3

    if-nez v3, :cond_13

    const-string/jumbo v3, "state"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_13
    invoke-direct {v2, v3}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v2, "$this$getDefaultPermissionGrantFingerprint_u24lambda_u24183":Lcom/android/server/permission/access/GetStateScope;
    const/4 v3, 0x0

    .line 2302
    .local v3, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getDefaultPermissionGrantFingerprint$1":I
    invoke-virtual {v2}, Lcom/android/server/permission/access/GetStateScope;->getState()Lcom/android/server/permission/access/AccessState;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/permission/access/AccessState;->getUserStates()Lcom/android/server/permission/access/immutable/IntReferenceMap;

    move-result-object v4

    invoke-virtual {v4, p1}, Lcom/android/server/permission/access/immutable/IntReferenceMap;->get(I)Lcom/android/server/permission/access/immutable/Immutable;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v4, Lcom/android/server/permission/access/UserState;

    invoke-virtual {v4}, Lcom/android/server/permission/access/UserState;->getDefaultPermissionGrantFingerprint()Ljava/lang/String;

    move-result-object v2

    .line 287
    .end local v2    # "$this$getDefaultPermissionGrantFingerprint_u24lambda_u24183":Lcom/android/server/permission/access/GetStateScope;
    .end local v3    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getDefaultPermissionGrantFingerprint$1":I
    nop

    .line 2302
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v1    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    return-object v2
.end method

.method public getGidsForUid(I)[I
    .registers 21
    .param p1, "uid"    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 641
    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v1

    .line 642
    .local v1, "appId":I
    invoke-static/range {p1 .. p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v2

    .line 643
    .local v2, "userId":I
    iget-object v3, v0, Lcom/android/server/permission/access/permission/PermissionService;->systemConfig:Lcom/android/server/SystemConfig;

    const/4 v4, 0x0

    if-nez v3, :cond_16

    const-string/jumbo v3, "systemConfig"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v4

    :cond_16
    invoke-virtual {v3}, Lcom/android/server/SystemConfig;->getGlobalGids()[I

    move-result-object v3

    .line 644
    .local v3, "globalGids":[I
    iget-object v5, v0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v5, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v6, 0x0

    .line 286
    .local v6, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v7, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v5}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v8

    if-nez v8, :cond_2d

    const-string/jumbo v8, "state"

    invoke-static {v8}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2e

    :cond_2d
    move-object v4, v8

    :goto_2e
    invoke-direct {v7, v4}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    move-object v4, v7

    .local v4, "$this$getGidsForUid_u24lambda_u2453":Lcom/android/server/permission/access/GetStateScope;
    const/4 v7, 0x0

    .line 650
    .local v7, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getGidsForUid$1":I
    iget-object v8, v0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v8, "$this$getGidsForUid_u24lambda_u2453_u24lambda_u2450":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v9, 0x0

    .line 650
    .local v9, "$i$a$-with-PermissionService$getGidsForUid$1$permissionFlags$1":I
    invoke-virtual {v8, v4, v1, v2}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getUidPermissionFlags(Lcom/android/server/permission/access/GetStateScope;II)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v8

    .end local v8    # "$this$getGidsForUid_u24lambda_u2453_u24lambda_u2450":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v9    # "$i$a$-with-PermissionService$getGidsForUid$1$permissionFlags$1":I
    if-nez v8, :cond_47

    array-length v8, v3

    invoke-static {v3, v8}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v8

    const-string v9, "copyOf(...)"

    invoke-static {v8, v9}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v8

    .line 649
    :cond_47
    nop

    .line 652
    .local v8, "permissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-static {v3}, Landroid/util/IntArray;->wrap([I)Landroid/util/IntArray;

    move-result-object v9

    .line 653
    .local v9, "gids":Landroid/util/IntArray;
    move-object v10, v8

    .local v10, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v11, 0x0

    .line 47
    .local v11, "$i$f$forEachIndexed":I
    const/4 v12, 0x0

    .local v12, "index$iv":I
    invoke-virtual {v10}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v13

    :goto_53
    if-ge v12, v13, :cond_9f

    .line 48
    invoke-virtual {v10, v12}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v10, v12}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    .local v15, "flags":I
    check-cast v14, Ljava/lang/String;

    .local v14, "permissionName":Ljava/lang/String;
    const/16 v16, 0x0

    .line 654
    .local v16, "$i$a$-forEachIndexed-PermissionService$getGidsForUid$1$1":I
    move/from16 v17, v1

    .end local v1    # "appId":I
    .local v17, "appId":I
    sget-object v1, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v1, v15}, Lcom/android/server/permission/access/permission/PermissionFlags;->isPermissionGranted(I)Z

    move-result v1

    if-nez v1, :cond_72

    .line 655
    goto :goto_97

    .line 659
    :cond_72
    iget-object v1, v0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v1, "$this$getGidsForUid_u24lambda_u2453_u24lambda_u2452_u24lambda_u2451":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/16 v18, 0x0

    .line 659
    .local v18, "$i$a$-with-PermissionService$getGidsForUid$1$1$permission$1":I
    invoke-virtual {v1, v4}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v0

    invoke-virtual {v0, v14}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/permission/access/permission/Permission;

    .end local v1    # "$this$getGidsForUid_u24lambda_u2453_u24lambda_u2452_u24lambda_u2451":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v18    # "$i$a$-with-PermissionService$getGidsForUid$1$1$permission$1":I
    if-nez v0, :cond_83

    goto :goto_97

    .line 658
    :cond_83
    nop

    .line 660
    .local v0, "permission":Lcom/android/server/permission/access/permission/Permission;
    invoke-virtual {v0, v2}, Lcom/android/server/permission/access/permission/Permission;->getGidsForUser(I)[I

    move-result-object v1

    .line 661
    .local v1, "permissionGids":[I
    move-object/from16 v18, v0

    .end local v0    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .local v18, "permission":Lcom/android/server/permission/access/permission/Permission;
    array-length v0, v1

    if-nez v0, :cond_8f

    const/4 v0, 0x1

    goto :goto_90

    :cond_8f
    const/4 v0, 0x0

    :goto_90
    if-eqz v0, :cond_93

    .line 662
    goto :goto_97

    .line 664
    :cond_93
    invoke-virtual {v9, v1}, Landroid/util/IntArray;->addAll([I)V

    .line 665
    nop

    .line 48
    .end local v1    # "permissionGids":[I
    .end local v14    # "permissionName":Ljava/lang/String;
    .end local v15    # "flags":I
    .end local v16    # "$i$a$-forEachIndexed-PermissionService$getGidsForUid$1$1":I
    .end local v18    # "permission":Lcom/android/server/permission/access/permission/Permission;
    :goto_97
    nop

    .line 47
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v17

    goto :goto_53

    .end local v17    # "appId":I
    .local v1, "appId":I
    :cond_9f
    nop

    .line 50
    .end local v12    # "index$iv":I
    nop

    .line 666
    .end local v10    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v11    # "$i$f$forEachIndexed":I
    invoke-virtual {v9}, Landroid/util/IntArray;->toArray()[I

    move-result-object v0

    return-object v0
.end method

.method public getGrantedPermissions(Ljava/lang/String;I)Ljava/util/Set;
    .registers 32
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 608
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    if-eqz v8, :cond_e4

    .line 609
    const-string/jumbo v0, "userId"

    invoke-static {v9, v0}, Lcom/android/internal/util/Preconditions;->checkArgumentNonnegative(ILjava/lang/String;)I

    .line 612
    iget-object v0, v7, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    const/4 v10, 0x0

    if-nez v0, :cond_1a

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v10

    :cond_1a
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v1

    move-object v0, v1

    .line 2876
    .local v0, "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v2, 0x0

    .line 612
    .local v2, "$i$a$-use-PermissionService$getGrantedPermissions$packageState$1":I
    :try_start_20
    invoke-direct {v7, v0, v8}, Lcom/android/server/permission/access/permission/PermissionService;->getPackageState(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v3
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_db

    .end local v0    # "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v2    # "$i$a$-use-PermissionService$getGrantedPermissions$packageState$1":I
    invoke-static {v1, v10}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 611
    move-object v0, v3

    .line 613
    .local v0, "packageState":Lcom/android/server/pm/pkg/PackageState;
    if-nez v0, :cond_45

    .line 614
    sget-object v1, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getGrantedPermissions: Unknown package "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 615
    invoke-static {}, Lcom/android/server/permission/jarjar/kotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v1

    return-object v1

    .line 618
    :cond_45
    iget-object v11, v7, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v11, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v12, 0x0

    .line 286
    .local v12, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v1, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v11}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v2

    if-nez v2, :cond_58

    const-string/jumbo v2, "state"

    invoke-static {v2}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v10

    :cond_58
    invoke-direct {v1, v2}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    move-object v13, v1

    .local v13, "$this$getGrantedPermissions_u24lambda_u2449":Lcom/android/server/permission/access/GetStateScope;
    const/4 v14, 0x0

    .line 620
    .local v14, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getGrantedPermissions$2":I
    iget-object v1, v7, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v1, "$this$getGrantedPermissions_u24lambda_u2449_u24lambda_u2447":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v2, 0x0

    .line 620
    .local v2, "$i$a$-with-PermissionService$getGrantedPermissions$2$permissionFlags$1":I
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v3

    invoke-virtual {v1, v13, v3, v9}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getUidPermissionFlags(Lcom/android/server/permission/access/GetStateScope;II)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v1

    .end local v1    # "$this$getGrantedPermissions_u24lambda_u2449_u24lambda_u2447":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v2    # "$i$a$-with-PermissionService$getGrantedPermissions$2$permissionFlags$1":I
    if-nez v1, :cond_6f

    .line 621
    invoke-static {}, Lcom/android/server/permission/jarjar/kotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v1

    return-object v1

    .line 620
    :cond_6f
    nop

    .line 619
    move-object v15, v1

    .line 623
    .local v15, "permissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    move-object v6, v1

    .local v6, "destination$iv":Ljava/util/Collection;
    move-object/from16 v16, v15

    .local v16, "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/16 v17, 0x0

    .line 88
    .local v17, "$i$f$mapNotNullIndexedTo":I
    move-object/from16 v5, v16

    .local v5, "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/16 v18, 0x0

    .line 47
    .local v18, "$i$f$forEachIndexed":I
    const/4 v1, 0x0

    .local v1, "index$iv$iv":I
    invoke-virtual {v5}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v4

    move v3, v1

    .end local v1    # "index$iv$iv":I
    .local v3, "index$iv$iv":I
    :goto_85
    if-ge v3, v4, :cond_d7

    .line 48
    invoke-virtual {v5, v3}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v19

    .local v19, "key$iv":Ljava/lang/Object;
    invoke-virtual {v5, v3}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v20

    .local v20, "value$iv":Ljava/lang/Object;
    move v1, v3

    .local v1, "index$iv":I
    move/from16 v21, v1

    .end local v1    # "index$iv":I
    .local v21, "index$iv":I
    const/16 v22, 0x0

    .line 88
    .local v22, "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    move-object/from16 v1, v20

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-object/from16 v23, v19

    check-cast v23, Ljava/lang/String;

    .local v23, "permissionName":Ljava/lang/String;
    const/16 v24, 0x0

    .line 624
    .local v24, "$i$a$-mapNotNullIndexedTo-PermissionService$getGrantedPermissions$2$1":I
    nop

    .line 625
    nop

    .line 626
    nop

    .line 627
    nop

    .line 628
    nop

    .line 629
    nop

    .line 625
    const-string v25, "default:0"

    move-object/from16 v1, p0

    move-object v2, v13

    move/from16 v26, v3

    .end local v3    # "index$iv$iv":I
    .local v26, "index$iv$iv":I
    move-object v3, v0

    move/from16 v27, v4

    move/from16 v4, p2

    move-object/from16 v28, v5

    .end local v5    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v28, "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    move-object/from16 v5, v23

    move-object v10, v6

    .end local v6    # "destination$iv":Ljava/util/Collection;
    .local v10, "destination$iv":Ljava/util/Collection;
    move-object/from16 v6, v25

    invoke-direct/range {v1 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->isPermissionGranted(Lcom/android/server/permission/access/GetStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c3

    .line 632
    move-object/from16 v1, v23

    goto :goto_c4

    .line 634
    :cond_c3
    const/4 v1, 0x0

    .line 624
    :goto_c4
    nop

    .line 88
    .end local v23    # "permissionName":Ljava/lang/String;
    .end local v24    # "$i$a$-mapNotNullIndexedTo-PermissionService$getGrantedPermissions$2$1":I
    nop

    nop

    if-eqz v1, :cond_cd

    .line 2990
    .local v1, "it$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 88
    .local v2, "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv":I
    invoke-interface {v10, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 48
    .end local v1    # "it$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv":I
    .end local v19    # "key$iv":Ljava/lang/Object;
    .end local v20    # "value$iv":Ljava/lang/Object;
    .end local v21    # "index$iv":I
    .end local v22    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    :cond_cd
    nop

    .line 47
    add-int/lit8 v3, v26, 0x1

    move-object v6, v10

    move/from16 v4, v27

    move-object/from16 v5, v28

    const/4 v10, 0x0

    .end local v26    # "index$iv$iv":I
    .restart local v3    # "index$iv$iv":I
    goto :goto_85

    .end local v10    # "destination$iv":Ljava/util/Collection;
    .end local v28    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v5    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v6    # "destination$iv":Ljava/util/Collection;
    :cond_d7
    move-object v10, v6

    .line 50
    .end local v3    # "index$iv$iv":I
    .end local v6    # "destination$iv":Ljava/util/Collection;
    .restart local v10    # "destination$iv":Ljava/util/Collection;
    nop

    .line 89
    .end local v5    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v18    # "$i$f$forEachIndexed":I
    nop

    .line 623
    .end local v10    # "destination$iv":Ljava/util/Collection;
    .end local v16    # "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v17    # "$i$f$mapNotNullIndexedTo":I
    return-object v10

    .line 612
    .end local v0    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v12    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local v13    # "$this$getGrantedPermissions_u24lambda_u2449":Lcom/android/server/permission/access/GetStateScope;
    .end local v14    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getGrantedPermissions$2":I
    .end local v15    # "permissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    :catchall_db
    move-exception v0

    move-object v2, v0

    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userId":I
    :try_start_dd
    throw v2
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_de

    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userId":I
    :catchall_de
    move-exception v0

    move-object v3, v0

    invoke-static {v1, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v3

    .line 2876
    :cond_e4
    const/4 v0, 0x0

    .line 608
    .local v0, "$i$a$-requireNotNull-PermissionService$getGrantedPermissions$1":I
    nop

    .end local v0    # "$i$a$-requireNotNull-PermissionService$getGrantedPermissions$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "packageName cannot be null"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getInstalledPermissions(Ljava/lang/String;)Ljava/util/Set;
    .registers 21
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 356
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_77

    .line 358
    iget-object v2, v0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v2, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v3, 0x0

    .line 286
    .local v3, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v4, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v2}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v5

    if-nez v5, :cond_19

    const-string/jumbo v5, "state"

    invoke-static {v5}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v5, 0x0

    :cond_19
    invoke-direct {v4, v5}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v4, "$this$getInstalledPermissions_u24lambda_u2427":Lcom/android/server/permission/access/GetStateScope;
    const/4 v5, 0x0

    .line 358
    .local v5, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getInstalledPermissions$permissions$1":I
    iget-object v7, v0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v7, "$this$getInstalledPermissions_u24lambda_u2427_u24lambda_u2426":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v8, 0x0

    .line 358
    .local v8, "$i$a$-with-PermissionService$getInstalledPermissions$permissions$1$1":I
    invoke-virtual {v7, v4}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v7

    .line 287
    .end local v4    # "$this$getInstalledPermissions_u24lambda_u2427":Lcom/android/server/permission/access/GetStateScope;
    .end local v5    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getInstalledPermissions$permissions$1":I
    .end local v7    # "$this$getInstalledPermissions_u24lambda_u2427_u24lambda_u2426":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v8    # "$i$a$-with-PermissionService$getInstalledPermissions$permissions$1$1":I
    nop

    .line 358
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v3    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    move-object v2, v7

    .line 360
    .local v2, "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    new-instance v3, Landroid/util/ArraySet;

    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    .local v3, "destination$iv":Ljava/util/Collection;
    move-object v4, v2

    .local v4, "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v5, 0x0

    .line 88
    .local v5, "$i$f$mapNotNullIndexedTo":I
    move-object v7, v4

    .local v7, "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v8, 0x0

    .line 47
    .local v8, "$i$f$forEachIndexed":I
    const/4 v9, 0x0

    .local v9, "index$iv$iv":I
    invoke-virtual {v7}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v10

    :goto_34
    if-ge v9, v10, :cond_73

    .line 48
    invoke-virtual {v7, v9}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v11

    .local v11, "key$iv":Ljava/lang/Object;
    invoke-virtual {v7, v9}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    .local v12, "value$iv":Ljava/lang/Object;
    move v13, v9

    .local v13, "index$iv":I
    const/4 v14, 0x0

    .line 88
    .local v14, "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    move-object v15, v12

    check-cast v15, Lcom/android/server/permission/access/permission/Permission;

    .local v15, "permission":Lcom/android/server/permission/access/permission/Permission;
    move-object/from16 v16, v11

    check-cast v16, Ljava/lang/String;

    const/16 v16, 0x0

    .line 361
    .local v16, "$i$a$-mapNotNullIndexedTo-PermissionService$getInstalledPermissions$2":I
    move-object/from16 v17, v15

    .local v17, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/16 v18, 0x0

    .line 36
    .local v18, "$i$f$getPackageName":I
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v6

    iget-object v6, v6, Landroid/content/pm/PermissionInfo;->packageName:Ljava/lang/String;

    .line 361
    .end local v17    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v18    # "$i$f$getPackageName":I
    invoke-static {v6, v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_63

    .line 362
    move-object v6, v15

    .local v6, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/16 v17, 0x0

    .line 33
    .local v17, "$i$f$getName":I
    invoke-virtual {v6}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    .end local v6    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v17    # "$i$f$getName":I
    goto :goto_64

    .line 364
    :cond_63
    const/4 v0, 0x0

    .line 361
    :goto_64
    nop

    .line 88
    .end local v15    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local v16    # "$i$a$-mapNotNullIndexedTo-PermissionService$getInstalledPermissions$2":I
    nop

    nop

    if-eqz v0, :cond_6d

    .line 2947
    .local v0, "it$iv":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 88
    .local v6, "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv":I
    invoke-interface {v3, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 48
    .end local v0    # "it$iv":Ljava/lang/Object;
    .end local v6    # "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv":I
    .end local v11    # "key$iv":Ljava/lang/Object;
    .end local v12    # "value$iv":Ljava/lang/Object;
    .end local v13    # "index$iv":I
    .end local v14    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    :cond_6d
    nop

    .line 47
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, p0

    goto :goto_34

    :cond_73
    nop

    .line 50
    .end local v9    # "index$iv$iv":I
    nop

    .line 89
    .end local v7    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v8    # "$i$f$forEachIndexed":I
    nop

    .line 360
    .end local v3    # "destination$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v5    # "$i$f$mapNotNullIndexedTo":I
    return-object v3

    .line 2876
    .end local v2    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    :cond_77
    const/4 v0, 0x0

    .line 356
    .local v0, "$i$a$-requireNotNull-PermissionService$getInstalledPermissions$1":I
    nop

    .end local v0    # "$i$a$-requireNotNull-PermissionService$getInstalledPermissions$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v2, "packageName cannot be null"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getLegacyPermissionState(I)Lcom/android/server/pm/permission/LegacyPermissionState;
    .registers 33
    .param p1, "appId"    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 2273
    move-object/from16 v0, p0

    new-instance v1, Lcom/android/server/pm/permission/LegacyPermissionState;

    invoke-direct {v1}, Lcom/android/server/pm/permission/LegacyPermissionState;-><init>()V

    .line 2274
    .local v1, "legacyState":Lcom/android/server/pm/permission/LegacyPermissionState;
    iget-object v2, v0, Lcom/android/server/permission/access/permission/PermissionService;->userManagerService:Lcom/android/server/pm/UserManagerService;

    const/4 v3, 0x0

    if-nez v2, :cond_13

    const-string/jumbo v2, "userManagerService"

    invoke-static {v2}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_13
    invoke-virtual {v2}, Lcom/android/server/pm/UserManagerService;->getUserIdsIncludingPreCreated()[I

    move-result-object v2

    .line 2275
    .local v2, "userIds":[I
    iget-object v4, v0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v4, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v5, 0x0

    .line 286
    .local v5, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v6, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v4}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v7

    if-nez v7, :cond_2a

    const-string/jumbo v7, "state"

    invoke-static {v7}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2b

    :cond_2a
    move-object v3, v7

    :goto_2b
    invoke-direct {v6, v3}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    move-object v3, v6

    .local v3, "$this$getLegacyPermissionState_u24lambda_u24182":Lcom/android/server/permission/access/GetStateScope;
    const/4 v6, 0x0

    .line 2276
    .local v6, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissionState$1":I
    iget-object v7, v0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v7, "$this$getLegacyPermissionState_u24lambda_u24182_u24lambda_u24178":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v8, 0x0

    .line 2276
    .local v8, "$i$a$-with-PermissionService$getLegacyPermissionState$1$permissions$1":I
    invoke-virtual {v7, v3}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v7

    .line 2277
    .end local v8    # "$i$a$-with-PermissionService$getLegacyPermissionState$1$permissions$1":I
    .local v7, "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    move-object v8, v2

    .local v8, "$this$forEachIndexed$iv":[I
    const/4 v9, 0x0

    .line 3342
    .local v9, "$i$f$forEachIndexed":I
    const/4 v10, 0x0

    .line 3343
    .local v10, "index$iv":I
    array-length v11, v8

    const/4 v13, 0x0

    :goto_3c
    if-ge v13, v11, :cond_104

    aget v14, v8, v13

    .local v14, "item$iv":I
    add-int/lit8 v10, v10, 0x1

    move v15, v14

    .local v15, "userId":I
    const/16 v16, 0x0

    .line 2279
    .local v16, "$i$a$-forEachIndexed-PermissionService$getLegacyPermissionState$1$1":I
    iget-object v12, v0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v12, "$this$getLegacyPermissionState_u24lambda_u24182_u24lambda_u24181_u24lambda_u24179":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/16 v17, 0x0

    .line 2279
    .local v17, "$i$a$-with-PermissionService$getLegacyPermissionState$1$1$permissionFlags$1":I
    move/from16 v0, p1

    invoke-virtual {v12, v3, v0, v15}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getUidPermissionFlags(Lcom/android/server/permission/access/GetStateScope;II)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v12

    .end local v12    # "$this$getLegacyPermissionState_u24lambda_u24182_u24lambda_u24181_u24lambda_u24179":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v17    # "$i$a$-with-PermissionService$getLegacyPermissionState$1$1$permissionFlags$1":I
    if-nez v12, :cond_5f

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    move-object/from16 v24, v4

    move/from16 v30, v5

    move/from16 v27, v6

    move-object/from16 v25, v7

    goto/16 :goto_f1

    .line 2278
    :cond_5f
    nop

    .line 2281
    .local v12, "permissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    move-object/from16 v17, v12

    .local v17, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/16 v18, 0x0

    .line 47
    .local v18, "$i$f$forEachIndexed":I
    const/16 v19, 0x0

    .local v19, "index$iv":I
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v0

    move-object/from16 v20, v2

    move/from16 v2, v19

    .end local v19    # "index$iv":I
    .local v2, "index$iv":I
    .local v20, "userIds":[I
    :goto_6e
    if-ge v2, v0, :cond_e3

    .line 48
    move/from16 v19, v0

    move-object/from16 v0, v17

    .end local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v0, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-virtual {v0, v2}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v17

    invoke-virtual {v0, v2}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/Number;

    move-object/from16 v22, v0

    .end local v0    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v22, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->intValue()I

    move-result v0

    move-object/from16 v21, v3

    .end local v3    # "$this$getLegacyPermissionState_u24lambda_u24182":Lcom/android/server/permission/access/GetStateScope;
    .local v0, "flags":I
    .local v21, "$this$getLegacyPermissionState_u24lambda_u24182":Lcom/android/server/permission/access/GetStateScope;
    move-object/from16 v3, v17

    check-cast v3, Ljava/lang/String;

    .local v3, "permissionName":Ljava/lang/String;
    const/16 v17, 0x0

    .line 2282
    .local v17, "$i$a$-forEachIndexed-PermissionService$getLegacyPermissionState$1$1$1":I
    invoke-virtual {v7, v3}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Lcom/android/server/permission/access/permission/Permission;

    if-nez v23, :cond_9d

    move-object/from16 v24, v4

    move/from16 v30, v5

    move/from16 v27, v6

    move-object/from16 v25, v7

    goto :goto_d1

    .line 2284
    .local v23, "permission":Lcom/android/server/permission/access/permission/Permission;
    :cond_9d
    move-object/from16 v24, v4

    .end local v4    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .local v24, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    new-instance v4, Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;

    .line 2285
    nop

    .line 2286
    move-object/from16 v25, v23

    .local v25, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/16 v26, 0x0

    .line 57
    .local v26, "$i$f$isRuntime":I
    move-object/from16 v27, v25

    .local v27, "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    const/16 v28, 0x0

    .line 48
    .local v28, "$i$f$getProtection":I
    invoke-virtual/range {v27 .. v27}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v29

    move/from16 v30, v5

    .end local v5    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .local v30, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    invoke-virtual/range {v29 .. v29}, Landroid/content/pm/PermissionInfo;->getProtection()I

    move-result v5

    .line 57
    .end local v27    # "this_$iv$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v28    # "$i$f$getProtection":I
    move/from16 v27, v6

    .end local v6    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissionState$1":I
    .local v27, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissionState$1":I
    const/4 v6, 0x1

    if-ne v5, v6, :cond_ba

    goto :goto_bb

    :cond_ba
    const/4 v6, 0x0

    .line 2287
    .end local v25    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v26    # "$i$f$isRuntime":I
    :goto_bb
    sget-object v5, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v5, v0}, Lcom/android/server/permission/access/permission/PermissionFlags;->isPermissionGranted(I)Z

    move-result v5

    .line 2288
    move-object/from16 v25, v7

    .end local v7    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v25, "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    sget-object v7, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v7, v0}, Lcom/android/server/permission/access/permission/PermissionFlags;->toApiFlags(I)I

    move-result v7

    .line 2284
    invoke-direct {v4, v3, v6, v5, v7}, Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;-><init>(Ljava/lang/String;ZZI)V

    .line 2283
    nop

    .line 2290
    .local v4, "legacyPermissionState":Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;
    invoke-virtual {v1, v4, v15}, Lcom/android/server/pm/permission/LegacyPermissionState;->putPermissionState(Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;I)V

    .line 2291
    nop

    .line 48
    .end local v0    # "flags":I
    .end local v3    # "permissionName":Ljava/lang/String;
    .end local v4    # "legacyPermissionState":Lcom/android/server/pm/permission/LegacyPermissionState$PermissionState;
    .end local v17    # "$i$a$-forEachIndexed-PermissionService$getLegacyPermissionState$1$1$1":I
    .end local v23    # "permission":Lcom/android/server/permission/access/permission/Permission;
    :goto_d1
    nop

    .line 47
    add-int/lit8 v2, v2, 0x1

    move/from16 v0, v19

    move-object/from16 v3, v21

    move-object/from16 v17, v22

    move-object/from16 v4, v24

    move-object/from16 v7, v25

    move/from16 v6, v27

    move/from16 v5, v30

    goto :goto_6e

    .end local v21    # "$this$getLegacyPermissionState_u24lambda_u24182":Lcom/android/server/permission/access/GetStateScope;
    .end local v22    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v24    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v25    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v27    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissionState$1":I
    .end local v30    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .local v3, "$this$getLegacyPermissionState_u24lambda_u24182":Lcom/android/server/permission/access/GetStateScope;
    .local v4, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v5    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .restart local v6    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissionState$1":I
    .restart local v7    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v17, "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    :cond_e3
    move-object/from16 v21, v3

    move-object/from16 v24, v4

    move/from16 v30, v5

    move/from16 v27, v6

    move-object/from16 v25, v7

    move-object/from16 v22, v17

    .line 50
    .end local v2    # "index$iv":I
    .end local v3    # "$this$getLegacyPermissionState_u24lambda_u24182":Lcom/android/server/permission/access/GetStateScope;
    .end local v4    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v5    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local v6    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissionState$1":I
    .end local v7    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v17    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v21    # "$this$getLegacyPermissionState_u24lambda_u24182":Lcom/android/server/permission/access/GetStateScope;
    .restart local v22    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v24    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v25    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v27    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissionState$1":I
    .restart local v30    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 2292
    .end local v18    # "$i$f$forEachIndexed":I
    .end local v22    # "$this$forEachIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    nop

    .line 3343
    .end local v12    # "permissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v15    # "userId":I
    .end local v16    # "$i$a$-forEachIndexed-PermissionService$getLegacyPermissionState$1$1":I
    :goto_f1
    nop

    .end local v14    # "item$iv":I
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    move-object/from16 v4, v24

    move-object/from16 v7, v25

    move/from16 v6, v27

    move/from16 v5, v30

    goto/16 :goto_3c

    .line 3349
    .end local v20    # "userIds":[I
    .end local v21    # "$this$getLegacyPermissionState_u24lambda_u24182":Lcom/android/server/permission/access/GetStateScope;
    .end local v24    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v25    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v27    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissionState$1":I
    .end local v30    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .local v2, "userIds":[I
    .restart local v3    # "$this$getLegacyPermissionState_u24lambda_u24182":Lcom/android/server/permission/access/GetStateScope;
    .restart local v4    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v5    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .restart local v6    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissionState$1":I
    .restart local v7    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    :cond_104
    nop

    .line 2293
    .end local v8    # "$this$forEachIndexed$iv":[I
    .end local v9    # "$i$f$forEachIndexed":I
    .end local v10    # "index$iv":I
    nop

    .line 287
    .end local v3    # "$this$getLegacyPermissionState_u24lambda_u24182":Lcom/android/server/permission/access/GetStateScope;
    .end local v6    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissionState$1":I
    .end local v7    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    nop

    .line 2294
    .end local v4    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v5    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    return-object v1
.end method

.method public getLegacyPermissions()Ljava/util/List;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/pm/permission/LegacyPermission;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 2239
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .line 2240
    nop

    .local v1, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v2, 0x0

    .line 286
    .local v2, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v3, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v1}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v4

    if-nez v4, :cond_16

    const-string/jumbo v4, "state"

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_16
    invoke-direct {v3, v4}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v3, "$this$getLegacyPermissions_u24lambda_u24172":Lcom/android/server/permission/access/GetStateScope;
    const/4 v4, 0x0

    .line 2240
    .local v4, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissions$1":I
    iget-object v5, v0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v5, "$this$getLegacyPermissions_u24lambda_u24172_u24lambda_u24171":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v6, 0x0

    .line 2240
    .local v6, "$i$a$-with-PermissionService$getLegacyPermissions$1$1":I
    invoke-virtual {v5, v3}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v5

    .line 287
    .end local v3    # "$this$getLegacyPermissions_u24lambda_u24172":Lcom/android/server/permission/access/GetStateScope;
    .end local v4    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getLegacyPermissions$1":I
    .end local v5    # "$this$getLegacyPermissions_u24lambda_u24172_u24lambda_u24171":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v6    # "$i$a$-with-PermissionService$getLegacyPermissions$1$1":I
    nop

    .line 2241
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v2    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .local v1, "destination$iv":Ljava/util/Collection;
    move-object v2, v5

    .local v2, "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v3, 0x0

    .line 80
    .local v3, "$i$f$mapIndexedTo":I
    move-object v4, v2

    .local v4, "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v5, 0x0

    .line 47
    .local v5, "$i$f$forEachIndexed":I
    const/4 v6, 0x0

    .local v6, "index$iv$iv":I
    invoke-virtual {v4}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v7

    :goto_30
    if-ge v6, v7, :cond_6b

    .line 48
    invoke-virtual {v4, v6}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v8

    .local v8, "key$iv":Ljava/lang/Object;
    invoke-virtual {v4, v6}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    .local v9, "value$iv":Ljava/lang/Object;
    move v10, v6

    .local v10, "index$iv":I
    const/4 v11, 0x0

    .line 80
    .local v11, "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapIndexedTo$1$iv":I
    move-object v12, v9

    check-cast v12, Lcom/android/server/permission/access/permission/Permission;

    .local v12, "permission":Lcom/android/server/permission/access/permission/Permission;
    move-object v13, v8

    check-cast v13, Ljava/lang/String;

    const/4 v13, 0x0

    .line 2242
    .local v13, "$i$a$-mapIndexedTo-PermissionService$getLegacyPermissions$2":I
    new-instance v14, Lcom/android/server/pm/permission/LegacyPermission;

    .line 2243
    invoke-virtual {v12}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v15

    .line 2244
    invoke-virtual {v12}, Lcom/android/server/permission/access/permission/Permission;->getType()I

    move-result v0

    .line 2245
    move-object/from16 v16, v2

    .end local v2    # "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v16, "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-virtual {v12}, Lcom/android/server/permission/access/permission/Permission;->getAppId()I

    move-result v2

    .line 2246
    move/from16 v17, v3

    .end local v3    # "$i$f$mapIndexedTo":I
    .local v17, "$i$f$mapIndexedTo":I
    invoke-virtual {v12}, Lcom/android/server/permission/access/permission/Permission;->getGids()[I

    move-result-object v3

    .line 2242
    invoke-direct {v14, v15, v0, v2, v3}, Lcom/android/server/pm/permission/LegacyPermission;-><init>(Landroid/content/pm/PermissionInfo;II[I)V

    .line 80
    .end local v12    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local v13    # "$i$a$-mapIndexedTo-PermissionService$getLegacyPermissions$2":I
    move-object v0, v14

    .line 3329
    .local v0, "it$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 80
    .local v2, "$i$a$-let-IndexedMapExtensionsKt$mapIndexedTo$1$1$iv":I
    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 48
    .end local v0    # "it$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-IndexedMapExtensionsKt$mapIndexedTo$1$1$iv":I
    .end local v8    # "key$iv":Ljava/lang/Object;
    .end local v9    # "value$iv":Ljava/lang/Object;
    .end local v10    # "index$iv":I
    .end local v11    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapIndexedTo$1$iv":I
    nop

    .line 47
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, v16

    move/from16 v3, v17

    goto :goto_30

    .end local v16    # "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v17    # "$i$f$mapIndexedTo":I
    .local v2, "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v3    # "$i$f$mapIndexedTo":I
    :cond_6b
    nop

    .line 50
    .end local v6    # "index$iv$iv":I
    nop

    .line 81
    .end local v4    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v5    # "$i$f$forEachIndexed":I
    nop

    .line 2248
    .end local v1    # "destination$iv":Ljava/util/Collection;
    .end local v2    # "$this$mapIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v3    # "$i$f$mapIndexedTo":I
    return-object v1
.end method

.method public getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 21
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "deviceId"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p4, "userId"    # I

    .line 1074
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p4

    iget-object v0, v7, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    const-string/jumbo v0, "userManagerInternal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_14
    invoke-virtual {v0, v10}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_32

    .line 1075
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getPermissionFlags: Unknown user "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1076
    return v2

    .line 1079
    :cond_32
    nop

    .line 1080
    nop

    .line 1081
    nop

    .line 1082
    nop

    .line 1083
    nop

    .line 1079
    const/4 v0, 0x1

    const-string v3, "getPermissionFlags"

    invoke-direct {v7, v10, v0, v2, v3}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfCrossUserPermission(IZZLjava/lang/String;)V

    .line 1085
    nop

    .line 1086
    nop

    .line 1087
    nop

    .line 1088
    nop

    .line 1087
    nop

    .line 1089
    const-string v0, "android.permission.GET_RUNTIME_PERMISSIONS"

    const-string v4, "android.permission.GRANT_RUNTIME_PERMISSIONS"

    const-string v5, "android.permission.REVOKE_RUNTIME_PERMISSIONS"

    filled-new-array {v4, v5, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1087
    nop

    .line 1085
    invoke-direct {v7, v3, v0}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfAnyPermission(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1093
    iget-object v0, v7, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v0, :cond_5b

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_5b
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v3

    move-object v0, v3

    .line 2876
    .local v0, "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    const/4 v4, 0x0

    .line 1093
    .local v4, "$i$a$-use-PermissionService$getPermissionFlags$packageState$1":I
    :try_start_61
    invoke-interface {v0, v8}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v5
    :try_end_65
    .catchall {:try_start_61 .. :try_end_65} :catchall_db

    .end local v0    # "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .end local v4    # "$i$a$-use-PermissionService$getPermissionFlags$packageState$1":I
    invoke-static {v3, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 1092
    move-object v0, v5

    .line 1094
    .local v0, "packageState":Lcom/android/server/pm/pkg/PackageState;
    if-nez v0, :cond_82

    .line 1095
    sget-object v1, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getPermissionFlags: Unknown package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1096
    return v2

    .line 1099
    :cond_82
    iget-object v11, v7, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v11, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v12, 0x0

    .line 286
    .local v12, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v3, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v11}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v4

    if-nez v4, :cond_95

    const-string/jumbo v4, "state"

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_96

    :cond_95
    move-object v1, v4

    :goto_96
    invoke-direct {v3, v1}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    move-object v13, v3

    .local v13, "$this$getPermissionFlags_u24lambda_u2466":Lcom/android/server/permission/access/GetStateScope;
    const/4 v14, 0x0

    .line 1100
    .local v14, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionFlags$1":I
    iget-object v1, v7, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v1, "$this$getPermissionFlags_u24lambda_u2466_u24lambda_u2465":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v3, 0x0

    .line 1100
    .local v3, "$i$a$-with-PermissionService$getPermissionFlags$1$permission$1":I
    invoke-virtual {v1, v13}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v4

    invoke-virtual {v4, v9}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v15, v4

    check-cast v15, Lcom/android/server/permission/access/permission/Permission;

    .line 1101
    .end local v1    # "$this$getPermissionFlags_u24lambda_u2466_u24lambda_u2465":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v3    # "$i$a$-with-PermissionService$getPermissionFlags$1$permission$1":I
    .local v15, "permission":Lcom/android/server/permission/access/permission/Permission;
    if-nez v15, :cond_c2

    .line 1102
    sget-object v1, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getPermissionFlags: Unknown permission "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1103
    return v2

    .line 1107
    :cond_c2
    invoke-interface {v0}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v3

    move-object/from16 v1, p0

    move-object v2, v13

    move/from16 v4, p4

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->getPermissionFlagsWithPolicy(Lcom/android/server/permission/access/GetStateScope;IILjava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1106
    nop

    .line 1109
    .local v1, "flags":I
    sget-object v2, Lcom/android/server/permission/access/permission/PermissionFlags;->INSTANCE:Lcom/android/server/permission/access/permission/PermissionFlags;

    invoke-virtual {v2, v1}, Lcom/android/server/permission/access/permission/PermissionFlags;->toApiFlags(I)I

    move-result v2

    return v2

    .line 1093
    .end local v0    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v1    # "flags":I
    .end local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v12    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local v13    # "$this$getPermissionFlags_u24lambda_u2466":Lcom/android/server/permission/access/GetStateScope;
    .end local v14    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionFlags$1":I
    .end local v15    # "permission":Lcom/android/server/permission/access/permission/Permission;
    :catchall_db
    move-exception v0

    move-object v1, v0

    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permissionName":Ljava/lang/String;
    .end local p3    # "deviceId":Ljava/lang/String;
    .end local p4    # "userId":I
    :try_start_dd
    throw v1
    :try_end_de
    .catchall {:try_start_dd .. :try_end_de} :catchall_de

    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permissionName":Ljava/lang/String;
    .restart local p3    # "deviceId":Ljava/lang/String;
    .restart local p4    # "userId":I
    :catchall_de
    move-exception v0

    move-object v2, v0

    invoke-static {v3, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public getPermissionGids(Ljava/lang/String;I)[I
    .registers 10
    .param p1, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 350
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v1, 0x0

    .line 286
    .local v1, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v2, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v3

    if-nez v3, :cond_13

    const-string/jumbo v3, "state"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_13
    invoke-direct {v2, v3}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v2, "$this$getPermissionGids_u24lambda_u2424":Lcom/android/server/permission/access/GetStateScope;
    const/4 v3, 0x0

    .line 350
    .local v3, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionGids$permission$1":I
    iget-object v4, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v4, "$this$getPermissionGids_u24lambda_u2424_u24lambda_u2423":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v5, 0x0

    .line 350
    .local v5, "$i$a$-with-PermissionService$getPermissionGids$permission$1$1":I
    invoke-virtual {v4, v2}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v6

    invoke-virtual {v6, p1}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/permission/access/permission/Permission;

    .line 287
    .end local v2    # "$this$getPermissionGids_u24lambda_u2424":Lcom/android/server/permission/access/GetStateScope;
    .end local v3    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionGids$permission$1":I
    .end local v4    # "$this$getPermissionGids_u24lambda_u2424_u24lambda_u2423":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v5    # "$i$a$-with-PermissionService$getPermissionGids$permission$1$1":I
    nop

    .line 350
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v1    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    if-nez v6, :cond_2a

    .line 351
    sget-object v0, Llibcore/util/EmptyArray;->INT:[I

    return-object v0

    .line 350
    :cond_2a
    nop

    .line 349
    move-object v0, v6

    .line 352
    .local v0, "permission":Lcom/android/server/permission/access/permission/Permission;
    invoke-virtual {v0, p2}, Lcom/android/server/permission/access/permission/Permission;->getGidsForUser(I)[I

    move-result-object v1

    return-object v1
.end method

.method public getPermissionGroupInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionGroupInfo;
    .registers 16
    .param p1, "permissionGroupName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "flags"    # I
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 198
    new-instance v0, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 199
    .local v0, "permissionGroup":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    iget-object v1, p0, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    const/4 v2, 0x0

    if-nez v1, :cond_11

    const-string/jumbo v1, "packageManagerLocal"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_11
    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v1

    move-object v3, v1

    .local v3, "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v4, 0x0

    .line 200
    .local v4, "$i$a$-use-PermissionService$getPermissionGroupInfo$1":I
    :try_start_17
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v5

    .line 201
    .local v5, "callingUid":I
    invoke-direct {p0, v3, v5}, Lcom/android/server/permission/access/permission/PermissionService;->isUidInstantApp(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;I)Z

    move-result v6
    :try_end_1f
    .catchall {:try_start_17 .. :try_end_1f} :catchall_3b

    if-eqz v6, :cond_26

    .line 202
    nop

    .end local v3    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v4    # "$i$a$-use-PermissionService$getPermissionGroupInfo$1":I
    .end local v5    # "callingUid":I
    invoke-static {v1, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v2

    .line 205
    .restart local v3    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v4    # "$i$a$-use-PermissionService$getPermissionGroupInfo$1":I
    .restart local v5    # "callingUid":I
    :cond_26
    nop

    .line 206
    :try_start_27
    iget-object v6, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v6, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v7, 0x0

    .line 286
    .local v7, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v8, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v6}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v9

    if-nez v9, :cond_3d

    const-string/jumbo v9, "state"

    invoke-static {v9}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v9, v2

    goto :goto_3d

    .line 199
    .end local v3    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v4    # "$i$a$-use-PermissionService$getPermissionGroupInfo$1":I
    .end local v5    # "callingUid":I
    .end local v6    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v7    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :catchall_3b
    move-exception v2

    goto :goto_78

    .line 287
    .restart local v3    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v4    # "$i$a$-use-PermissionService$getPermissionGroupInfo$1":I
    .restart local v5    # "callingUid":I
    .restart local v6    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v7    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :cond_3d
    :goto_3d
    invoke-direct {v8, v9}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v8, "$this$getPermissionGroupInfo_u24lambda_u247_u24lambda_u246":Lcom/android/server/permission/access/GetStateScope;
    const/4 v9, 0x0

    .line 206
    .local v9, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionGroupInfo$1$1":I
    iget-object v10, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v10, "$this$getPermissionGroupInfo_u24lambda_u247_u24lambda_u246_u24lambda_u245":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v11, 0x0

    .line 206
    .local v11, "$i$a$-with-PermissionService$getPermissionGroupInfo$1$1$1":I
    invoke-virtual {v10, v8}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissionGroups(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v12

    invoke-virtual {v12, p1}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/content/pm/PermissionGroupInfo;
    :try_end_4e
    .catchall {:try_start_27 .. :try_end_4e} :catchall_3b

    .line 287
    .end local v8    # "$this$getPermissionGroupInfo_u24lambda_u247_u24lambda_u246":Lcom/android/server/permission/access/GetStateScope;
    .end local v9    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionGroupInfo$1$1":I
    .end local v10    # "$this$getPermissionGroupInfo_u24lambda_u247_u24lambda_u246_u24lambda_u245":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v11    # "$i$a$-with-PermissionService$getPermissionGroupInfo$1$1$1":I
    nop

    .line 206
    .end local v6    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v7    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    if-nez v12, :cond_56

    .line 207
    nop

    .end local v3    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v4    # "$i$a$-use-PermissionService$getPermissionGroupInfo$1":I
    .end local v5    # "callingUid":I
    invoke-static {v1, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v2

    .line 205
    .restart local v3    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v4    # "$i$a$-use-PermissionService$getPermissionGroupInfo$1":I
    .restart local v5    # "callingUid":I
    :cond_56
    :try_start_56
    iput-object v12, v0, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 209
    iget-object v6, v0, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v6, Landroid/content/pm/PermissionGroupInfo;

    iget-object v6, v6, Landroid/content/pm/PermissionGroupInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v3, v6, v5}, Lcom/android/server/permission/access/permission/PermissionService;->isPackageVisibleToUid(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;I)Z

    move-result v6
    :try_end_62
    .catchall {:try_start_56 .. :try_end_62} :catchall_3b

    if-nez v6, :cond_69

    .line 210
    nop

    .end local v3    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v4    # "$i$a$-use-PermissionService$getPermissionGroupInfo$1":I
    .end local v5    # "callingUid":I
    invoke-static {v1, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v2

    .line 212
    .restart local v3    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v4    # "$i$a$-use-PermissionService$getPermissionGroupInfo$1":I
    .restart local v5    # "callingUid":I
    :cond_69
    nop

    .end local v3    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v4    # "$i$a$-use-PermissionService$getPermissionGroupInfo$1":I
    .end local v5    # "callingUid":I
    :try_start_6a
    sget-object v3, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_6c
    .catchall {:try_start_6a .. :try_end_6c} :catchall_3b

    .line 199
    invoke-static {v1, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 214
    iget-object v1, v0, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Landroid/content/pm/PermissionGroupInfo;

    invoke-direct {p0, v1, p2}, Lcom/android/server/permission/access/permission/PermissionService;->generatePermissionGroupInfo(Landroid/content/pm/PermissionGroupInfo;I)Landroid/content/pm/PermissionGroupInfo;

    move-result-object v1

    return-object v1

    .line 199
    :goto_78
    nop

    .end local v0    # "permissionGroup":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "permissionGroupName":Ljava/lang/String;
    .end local p2    # "flags":I
    :try_start_79
    throw v2
    :try_end_7a
    .catchall {:try_start_79 .. :try_end_7a} :catchall_7a

    .restart local v0    # "permissionGroup":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "permissionGroupName":Ljava/lang/String;
    .restart local p2    # "flags":I
    :catchall_7a
    move-exception v3

    invoke-static {v1, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public getPermissionInfo(Ljava/lang/String;ILjava/lang/String;)Landroid/content/pm/PermissionInfo;
    .registers 20
    .param p1, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "flags"    # I
    .param p3, "opPackageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 233
    move-object/from16 v1, p0

    new-instance v0, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    move-object v2, v0

    .line 234
    .local v2, "permission":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    const/4 v3, 0x0

    .line 235
    .local v3, "targetSdkVersion":I
    iget-object v0, v1, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    const/4 v4, 0x0

    if-nez v0, :cond_15

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v4

    :cond_15
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v5

    move-object v0, v5

    .local v0, "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v6, 0x0

    .line 236
    .local v6, "$i$a$-use-PermissionService$getPermissionInfo$1":I
    :try_start_1b
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v7

    .line 237
    .local v7, "callingUid":I
    invoke-direct {v1, v0, v7}, Lcom/android/server/permission/access/permission/PermissionService;->isUidInstantApp(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;I)Z

    move-result v8
    :try_end_23
    .catchall {:try_start_1b .. :try_end_23} :catchall_3f

    if-eqz v8, :cond_2a

    .line 238
    nop

    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v6    # "$i$a$-use-PermissionService$getPermissionInfo$1":I
    .end local v7    # "callingUid":I
    invoke-static {v5, v4}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v4

    .line 241
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v6    # "$i$a$-use-PermissionService$getPermissionInfo$1":I
    .restart local v7    # "callingUid":I
    :cond_2a
    nop

    .line 242
    :try_start_2b
    iget-object v8, v1, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v8, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v9, 0x0

    .line 286
    .local v9, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v10, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v8}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v11

    if-nez v11, :cond_49

    const-string/jumbo v11, "state"

    invoke-static {v11}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v11, v4

    goto :goto_49

    .line 235
    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v6    # "$i$a$-use-PermissionService$getPermissionInfo$1":I
    .end local v7    # "callingUid":I
    .end local v8    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v9    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :catchall_3f
    move-exception v0

    move-object/from16 v15, p1

    :goto_42
    move/from16 v4, p2

    move-object/from16 v8, p3

    :goto_46
    move-object v6, v0

    goto/16 :goto_b5

    .line 287
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v6    # "$i$a$-use-PermissionService$getPermissionInfo$1":I
    .restart local v7    # "callingUid":I
    .restart local v8    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v9    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :cond_49
    :goto_49
    invoke-direct {v10, v11}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v10, "$this$getPermissionInfo_u24lambda_u2411_u24lambda_u2410":Lcom/android/server/permission/access/GetStateScope;
    const/4 v11, 0x0

    .line 242
    .local v11, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionInfo$1$1":I
    iget-object v12, v1, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v12, "$this$getPermissionInfo_u24lambda_u2411_u24lambda_u2410_u24lambda_u249":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v13, 0x0

    .line 242
    .local v13, "$i$a$-with-PermissionService$getPermissionInfo$1$1$1":I
    invoke-virtual {v12, v10}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v14
    :try_end_54
    .catchall {:try_start_2b .. :try_end_54} :catchall_3f

    move-object/from16 v15, p1

    :try_start_56
    invoke-virtual {v14, v15}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/permission/access/permission/Permission;
    :try_end_5c
    .catchall {:try_start_56 .. :try_end_5c} :catchall_b3

    .line 287
    .end local v10    # "$this$getPermissionInfo_u24lambda_u2411_u24lambda_u2410":Lcom/android/server/permission/access/GetStateScope;
    .end local v11    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionInfo$1$1":I
    .end local v12    # "$this$getPermissionInfo_u24lambda_u2411_u24lambda_u2410_u24lambda_u249":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v13    # "$i$a$-with-PermissionService$getPermissionInfo$1$1$1":I
    nop

    .line 242
    .end local v8    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v9    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    if-nez v14, :cond_64

    .line 243
    nop

    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v6    # "$i$a$-use-PermissionService$getPermissionInfo$1":I
    .end local v7    # "callingUid":I
    invoke-static {v5, v4}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v4

    .line 241
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v6    # "$i$a$-use-PermissionService$getPermissionInfo$1":I
    .restart local v7    # "callingUid":I
    :cond_64
    :try_start_64
    iput-object v14, v2, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 245
    iget-object v8, v2, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v8, Lcom/android/server/permission/access/permission/Permission;

    .local v8, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v9, 0x0

    .line 36
    .local v9, "$i$f$getPackageName":I
    invoke-virtual {v8}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v10

    iget-object v10, v10, Landroid/content/pm/PermissionInfo;->packageName:Ljava/lang/String;

    .line 245
    .end local v8    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v9    # "$i$f$getPackageName":I
    invoke-direct {v1, v0, v10, v7}, Lcom/android/server/permission/access/permission/PermissionService;->isPackageVisibleToUid(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;I)Z

    move-result v8
    :try_end_75
    .catchall {:try_start_64 .. :try_end_75} :catchall_b3

    if-nez v8, :cond_7c

    .line 246
    nop

    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v6    # "$i$a$-use-PermissionService$getPermissionInfo$1":I
    .end local v7    # "callingUid":I
    invoke-static {v5, v4}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v4

    .line 249
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v6    # "$i$a$-use-PermissionService$getPermissionInfo$1":I
    .restart local v7    # "callingUid":I
    :cond_7c
    move-object/from16 v8, p3

    :try_start_7e
    invoke-direct {v1, v0, v8}, Lcom/android/server/permission/access/permission/PermissionService;->getPackageState(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v9

    if-eqz v9, :cond_8d

    invoke-interface {v9}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v9

    goto :goto_8e

    .line 235
    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v6    # "$i$a$-use-PermissionService$getPermissionInfo$1":I
    .end local v7    # "callingUid":I
    :catchall_89
    move-exception v0

    move/from16 v4, p2

    goto :goto_46

    .line 249
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v6    # "$i$a$-use-PermissionService$getPermissionInfo$1":I
    .restart local v7    # "callingUid":I
    :cond_8d
    move-object v9, v4

    .line 250
    .local v9, "opPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_8e
    nop

    .line 251
    nop

    .line 253
    invoke-direct {v1, v7}, Lcom/android/server/permission/access/permission/PermissionService;->isRootOrSystemOrShellUid(I)Z

    move-result v10

    const/16 v11, 0x2710

    if-eqz v10, :cond_99

    goto :goto_a1

    .line 254
    :cond_99
    if-eqz v9, :cond_a0

    invoke-interface {v9}, Lcom/android/server/pm/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v11

    goto :goto_a1

    .line 255
    :cond_a0
    nop

    .line 250
    :goto_a1
    move v3, v11

    .line 257
    nop

    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v6    # "$i$a$-use-PermissionService$getPermissionInfo$1":I
    .end local v7    # "callingUid":I
    .end local v9    # "opPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_a5
    .catchall {:try_start_7e .. :try_end_a5} :catchall_89

    .line 235
    invoke-static {v5, v4}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 259
    iget-object v0, v2, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/permission/access/permission/Permission;

    move/from16 v4, p2

    invoke-direct {v1, v0, v4, v3}, Lcom/android/server/permission/access/permission/PermissionService;->generatePermissionInfo(Lcom/android/server/permission/access/permission/Permission;II)Landroid/content/pm/PermissionInfo;

    move-result-object v0

    return-object v0

    .line 235
    :catchall_b3
    move-exception v0

    goto :goto_42

    :goto_b5
    nop

    .end local v2    # "permission":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .end local v3    # "targetSdkVersion":I
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "permissionName":Ljava/lang/String;
    .end local p2    # "flags":I
    .end local p3    # "opPackageName":Ljava/lang/String;
    :try_start_b6
    throw v6
    :try_end_b7
    .catchall {:try_start_b6 .. :try_end_b7} :catchall_b7

    .restart local v2    # "permission":Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Ref$ObjectRef;
    .restart local v3    # "targetSdkVersion":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "permissionName":Ljava/lang/String;
    .restart local p2    # "flags":I
    .restart local p3    # "opPackageName":Ljava/lang/String;
    :catchall_b7
    move-exception v0

    move-object v7, v0

    invoke-static {v5, v6}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v7
.end method

.method public getPermissionTEMP(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;
    .registers 11
    .param p1, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 2226
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v1, 0x0

    .line 286
    .local v1, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v2, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_14

    const-string/jumbo v3, "state"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v4

    :cond_14
    invoke-direct {v2, v3}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v2, "$this$getPermissionTEMP_u24lambda_u24170":Lcom/android/server/permission/access/GetStateScope;
    const/4 v3, 0x0

    .line 2226
    .local v3, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionTEMP$permission$1":I
    iget-object v5, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v5, "$this$getPermissionTEMP_u24lambda_u24170_u24lambda_u24169":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v6, 0x0

    .line 2226
    .local v6, "$i$a$-with-PermissionService$getPermissionTEMP$permission$1$1":I
    invoke-virtual {v5, v2}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v7

    invoke-virtual {v7, p1}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/permission/access/permission/Permission;

    .line 287
    .end local v2    # "$this$getPermissionTEMP_u24lambda_u24170":Lcom/android/server/permission/access/GetStateScope;
    .end local v3    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$getPermissionTEMP$permission$1":I
    .end local v5    # "$this$getPermissionTEMP_u24lambda_u24170_u24lambda_u24169":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v6    # "$i$a$-with-PermissionService$getPermissionTEMP$permission$1$1":I
    nop

    .line 2226
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v1    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    if-nez v7, :cond_29

    return-object v4

    .line 2225
    :cond_29
    move-object v0, v7

    .line 2228
    .local v0, "permission":Lcom/android/server/permission/access/permission/Permission;
    new-instance v8, Lcom/android/server/pm/permission/Permission;

    .line 2229
    invoke-virtual {v0}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v2

    .line 2230
    invoke-virtual {v0}, Lcom/android/server/permission/access/permission/Permission;->getType()I

    move-result v3

    .line 2231
    invoke-virtual {v0}, Lcom/android/server/permission/access/permission/Permission;->isReconciled()Z

    move-result v4

    .line 2232
    invoke-virtual {v0}, Lcom/android/server/permission/access/permission/Permission;->getAppId()I

    move-result v5

    .line 2233
    invoke-virtual {v0}, Lcom/android/server/permission/access/permission/Permission;->getGids()[I

    move-result-object v6

    .line 2234
    invoke-virtual {v0}, Lcom/android/server/permission/access/permission/Permission;->getAreGidsPerUser()Z

    move-result v7

    .line 2228
    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/android/server/pm/permission/Permission;-><init>(Landroid/content/pm/PermissionInfo;IZI[IZ)V

    return-object v8
.end method

.method public getSplitPermissions()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/permission/SplitPermissionInfoParcelable;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 1924
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->systemConfig:Lcom/android/server/SystemConfig;

    if-nez v0, :cond_b

    const-string/jumbo v0, "systemConfig"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_b
    invoke-virtual {v0}, Lcom/android/server/SystemConfig;->getSplitPermissions()Ljava/util/ArrayList;

    move-result-object v0

    .line 1923
    invoke-static {v0}, Landroid/permission/PermissionManager;->splitPermissionInfoListToParcelableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public grantRuntimePermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 15
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "deviceId"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p4, "userId"    # I

    .line 676
    const/16 v8, 0x60

    const/4 v9, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p4

    move-object v3, p2

    move-object v4, p3

    invoke-static/range {v0 .. v9}, Lcom/android/server/permission/access/permission/PermissionService;->setRuntimePermissionGranted$default(Lcom/android/server/permission/access/permission/PermissionService;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZLjava/lang/String;ILjava/lang/Object;)V

    .line 677
    return-void
.end method

.method public final initialize()V
    .registers 5

    .line 149
    new-instance v0, Lcom/android/internal/logging/MetricsLogger;

    invoke-direct {v0}, Lcom/android/internal/logging/MetricsLogger;-><init>()V

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->metricsLogger:Lcom/android/internal/logging/MetricsLogger;

    .line 150
    const-class v0, Landroid/content/pm/PackageManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    .line 151
    nop

    .line 152
    const-class v0, Lcom/android/server/pm/PackageManagerLocal;

    invoke-static {v0}, Lcom/android/server/LocalManagerRegistry;->getManagerOrThrow(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/PackageManagerLocal;

    .line 151
    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    .line 153
    nop

    .line 155
    const-string/jumbo v0, "platform_compat"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 154
    invoke-static {v0}, Lcom/android/internal/compat/IPlatformCompat$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/compat/IPlatformCompat;

    move-result-object v0

    .line 153
    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->platformCompat:Lcom/android/internal/compat/IPlatformCompat;

    .line 157
    invoke-static {}, Lcom/android/server/SystemConfig;->getInstance()Lcom/android/server/SystemConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->systemConfig:Lcom/android/server/SystemConfig;

    .line 158
    const-class v0, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/UserManagerInternal;

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    .line 159
    invoke-static {}, Lcom/android/server/pm/UserManagerService;->getInstance()Lcom/android/server/pm/UserManagerService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->userManagerService:Lcom/android/server/pm/UserManagerService;

    .line 163
    invoke-static {}, Landroid/content/pm/PackageManager;->invalidatePackageInfoCache()V

    .line 164
    invoke-static {}, Landroid/permission/PermissionManager;->disablePackageNamePermissionCache()V

    .line 166
    nop

    .line 167
    new-instance v0, Lcom/android/server/ServiceThread;

    sget-object v1, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    const/16 v2, 0xa

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    .line 2876
    move-object v1, v0

    .local v1, "$this$initialize_u24lambda_u240":Lcom/android/server/ServiceThread;
    const/4 v2, 0x0

    .line 167
    .local v2, "$i$a$-apply-PermissionService$initialize$1":I
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 166
    .end local v1    # "$this$initialize_u24lambda_u240":Lcom/android/server/ServiceThread;
    .end local v2    # "$i$a$-apply-PermissionService$initialize$1":I
    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->handlerThread:Landroid/os/HandlerThread;

    .line 168
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/permission/access/permission/PermissionService;->handlerThread:Landroid/os/HandlerThread;

    const/4 v2, 0x0

    if-nez v1, :cond_66

    const-string/jumbo v1, "handlerThread"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_66
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->handler:Landroid/os/Handler;

    .line 169
    new-instance v0, Lcom/android/server/permission/access/permission/PermissionService$OnPermissionsChangeListeners;

    invoke-static {}, Lcom/android/server/FgThread;->get()Lcom/android/server/FgThread;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/permission/access/permission/PermissionService$OnPermissionsChangeListeners;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->onPermissionsChangeListeners:Lcom/android/server/permission/access/permission/PermissionService$OnPermissionsChangeListeners;

    .line 170
    new-instance v0, Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;

    invoke-direct {v0, p0}, Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;-><init>(Lcom/android/server/permission/access/permission/PermissionService;)V

    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->onPermissionFlagsChangedListener:Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;

    .line 171
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    iget-object v1, p0, Lcom/android/server/permission/access/permission/PermissionService;->onPermissionFlagsChangedListener:Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;

    const-string/jumbo v3, "onPermissionFlagsChangedListener"

    if-nez v1, :cond_92

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_92
    invoke-virtual {v0, v1}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->addOnPermissionFlagsChangedListener(Lcom/android/server/permission/access/permission/AppIdPermissionPolicy$OnPermissionFlagsChangedListener;)V

    .line 172
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->devicePolicy:Lcom/android/server/permission/access/permission/DevicePermissionPolicy;

    iget-object v1, p0, Lcom/android/server/permission/access/permission/PermissionService;->onPermissionFlagsChangedListener:Lcom/android/server/permission/access/permission/PermissionService$OnPermissionFlagsChangedListener;

    if-nez v1, :cond_9f

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_a0

    :cond_9f
    move-object v2, v1

    :goto_a0
    invoke-virtual {v0, v2}, Lcom/android/server/permission/access/permission/DevicePermissionPolicy;->addOnPermissionFlagsChangedListener(Lcom/android/server/permission/access/permission/DevicePermissionPolicy$OnDevicePermissionFlagsChangedListener;)V

    .line 173
    return-void
.end method

.method public isPermissionRevokedByPolicy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 20
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "deviceId"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p4, "userId"    # I

    .line 1167
    move-object v10, p0

    move/from16 v11, p4

    iget-object v0, v10, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    const/4 v1, 0x0

    if-nez v0, :cond_f

    const-string/jumbo v0, "userManagerInternal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_f
    invoke-virtual {v0, v11}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    const/4 v7, 0x0

    if-nez v0, :cond_2e

    .line 1168
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "isPermissionRevokedByPolicy: Unknown user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1169
    return v7

    .line 1172
    :cond_2e
    nop

    .line 1173
    nop

    .line 1174
    nop

    .line 1175
    nop

    .line 1176
    nop

    .line 1172
    const/4 v0, 0x1

    const-string/jumbo v2, "isPermissionRevokedByPolicy"

    invoke-direct {p0, v11, v0, v7, v2}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfCrossUserPermission(IZZLjava/lang/String;)V

    .line 1180
    iget-object v0, v10, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v0, :cond_45

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_45
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-direct {p0, v0, v2, v11}, Lcom/android/server/permission/access/permission/PermissionService;->withFilteredSnapshot(Lcom/android/server/pm/PackageManagerLocal;II)Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v2

    move-object v0, v2

    .local v0, "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    const/4 v3, 0x0

    .line 1181
    .local v3, "$i$a$-use-PermissionService$isPermissionRevokedByPolicy$packageState$1":I
    move-object/from16 v12, p1

    :try_start_51
    invoke-interface {v0, v12}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v4
    :try_end_55
    .catchall {:try_start_51 .. :try_end_55} :catchall_9b

    .line 1180
    .end local v0    # "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .end local v3    # "$i$a$-use-PermissionService$isPermissionRevokedByPolicy$packageState$1":I
    invoke-static {v2, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    if-nez v4, :cond_5b

    .line 1182
    return v7

    .line 1180
    :cond_5b
    nop

    .line 1179
    move-object v3, v4

    .line 1184
    .local v3, "packageState":Lcom/android/server/pm/pkg/PackageState;
    iget-object v0, v10, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v13, 0x0

    .line 286
    .local v13, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v2, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v4

    if-nez v4, :cond_70

    const-string/jumbo v4, "state"

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_71

    :cond_70
    move-object v1, v4

    :goto_71
    invoke-direct {v2, v1}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v2, "$this$isPermissionRevokedByPolicy_u24lambda_u2473":Lcom/android/server/permission/access/GetStateScope;
    const/4 v14, 0x0

    .line 1185
    .local v14, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$isPermissionRevokedByPolicy$1":I
    move-object v1, p0

    move/from16 v4, p4

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->isPermissionGranted(Lcom/android/server/permission/access/GetStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_83

    .line 1186
    return v7

    .line 1190
    :cond_83
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v6

    move-object v4, p0

    move-object v5, v2

    move/from16 v7, p4

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    invoke-direct/range {v4 .. v9}, Lcom/android/server/permission/access/permission/PermissionService;->getPermissionFlagsWithPolicy(Lcom/android/server/permission/access/GetStateScope;IILjava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1189
    nop

    .line 1192
    .local v1, "flags":I
    const/16 v4, 0x80

    invoke-static {v1, v4}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v4

    return v4

    .line 1180
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v1    # "flags":I
    .end local v2    # "$this$isPermissionRevokedByPolicy_u24lambda_u2473":Lcom/android/server/permission/access/GetStateScope;
    .end local v3    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v13    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local v14    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$isPermissionRevokedByPolicy$1":I
    :catchall_9b
    move-exception v0

    move-object v1, v0

    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permissionName":Ljava/lang/String;
    .end local p3    # "deviceId":Ljava/lang/String;
    .end local p4    # "userId":I
    :try_start_9d
    throw v1
    :try_end_9e
    .catchall {:try_start_9d .. :try_end_9e} :catchall_9e

    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permissionName":Ljava/lang/String;
    .restart local p3    # "deviceId":Ljava/lang/String;
    .restart local p4    # "userId":I
    :catchall_9e
    move-exception v0

    move-object v3, v0

    invoke-static {v2, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public isPermissionsReviewRequired(Ljava/lang/String;I)Z
    .registers 20
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 1197
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    if-eqz v2, :cond_95

    .line 1202
    iget-object v0, v1, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    const/4 v3, 0x0

    if-nez v0, :cond_12

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_12
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v4

    move-object v0, v4

    .line 2876
    .local v0, "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v5, 0x0

    .line 1202
    .local v5, "$i$a$-use-PermissionService$isPermissionsReviewRequired$packageState$1":I
    :try_start_18
    invoke-direct {v1, v0, v2}, Lcom/android/server/permission/access/permission/PermissionService;->getPackageState(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v6
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_8a

    .end local v0    # "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v5    # "$i$a$-use-PermissionService$isPermissionsReviewRequired$packageState$1":I
    invoke-static {v4, v3}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    if-nez v6, :cond_23

    .line 1203
    return v0

    .line 1202
    :cond_23
    nop

    .line 1201
    move-object v4, v6

    .line 1206
    .local v4, "packageState":Lcom/android/server/pm/pkg/PackageState;
    iget-object v5, v1, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v5, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v6, 0x0

    .line 286
    .local v6, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v7, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v5}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v8

    if-nez v8, :cond_38

    const-string/jumbo v8, "state"

    invoke-static {v8}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_39

    :cond_38
    move-object v3, v8

    :goto_39
    invoke-direct {v7, v3}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    move-object v3, v7

    .local v3, "$this$isPermissionsReviewRequired_u24lambda_u2477":Lcom/android/server/permission/access/GetStateScope;
    const/4 v7, 0x0

    .line 1206
    .local v7, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$isPermissionsReviewRequired$permissionFlags$1":I
    iget-object v8, v1, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v8, "$this$isPermissionsReviewRequired_u24lambda_u2477_u24lambda_u2476":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v9, 0x0

    .line 1206
    .local v9, "$i$a$-with-PermissionService$isPermissionsReviewRequired$permissionFlags$1$1":I
    invoke-interface {v4}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v10

    move/from16 v11, p2

    invoke-virtual {v8, v3, v10, v11}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getUidPermissionFlags(Lcom/android/server/permission/access/GetStateScope;II)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v8

    .line 287
    .end local v3    # "$this$isPermissionsReviewRequired_u24lambda_u2477":Lcom/android/server/permission/access/GetStateScope;
    .end local v7    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$isPermissionsReviewRequired$permissionFlags$1":I
    .end local v8    # "$this$isPermissionsReviewRequired_u24lambda_u2477_u24lambda_u2476":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v9    # "$i$a$-with-PermissionService$isPermissionsReviewRequired$permissionFlags$1$1":I
    nop

    .line 1206
    .end local v5    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v6    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    if-nez v8, :cond_4f

    .line 1207
    return v0

    .line 1206
    :cond_4f
    nop

    .line 1205
    move-object v3, v8

    .line 1208
    .local v3, "permissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    move-object v5, v3

    .local v5, "$this$anyIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v6, 0x0

    .line 29
    .local v6, "$i$f$anyIndexed":I
    move-object v7, v5

    .local v7, "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v8, 0x0

    .line 47
    .local v8, "$i$f$forEachIndexed":I
    const/4 v9, 0x0

    .local v9, "index$iv$iv":I
    invoke-virtual {v7}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v10

    :goto_5a
    if-ge v9, v10, :cond_86

    .line 48
    invoke-virtual {v7, v9}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v12

    .local v12, "key$iv":Ljava/lang/Object;
    invoke-virtual {v7, v9}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v13

    .local v13, "value$iv":Ljava/lang/Object;
    move v14, v9

    .local v14, "index$iv":I
    const/4 v15, 0x0

    .line 30
    .local v15, "$i$a$-forEachIndexed-IndexedMapExtensionsKt$anyIndexed$1$iv":I
    move-object/from16 v16, v13

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v0

    .local v0, "it":I
    move-object/from16 v16, v12

    check-cast v16, Ljava/lang/String;

    const/16 v16, 0x0

    .line 1208
    .local v16, "$i$a$-anyIndexed-PermissionService$isPermissionsReviewRequired$2":I
    const/16 v1, 0x1400

    invoke-static {v0, v1}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0

    .line 30
    .end local v0    # "it":I
    .end local v16    # "$i$a$-anyIndexed-PermissionService$isPermissionsReviewRequired$2":I
    if-eqz v0, :cond_7e

    .line 31
    const/4 v0, 0x1

    goto :goto_89

    .line 33
    :cond_7e
    nop

    .line 48
    .end local v12    # "key$iv":Ljava/lang/Object;
    .end local v13    # "value$iv":Ljava/lang/Object;
    .end local v14    # "index$iv":I
    .end local v15    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$anyIndexed$1$iv":I
    nop

    .line 47
    add-int/lit8 v9, v9, 0x1

    const/4 v0, 0x0

    move-object/from16 v1, p0

    goto :goto_5a

    :cond_86
    nop

    .line 50
    .end local v9    # "index$iv$iv":I
    nop

    .line 34
    .end local v7    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v8    # "$i$f$forEachIndexed":I
    const/4 v0, 0x0

    .line 1208
    .end local v5    # "$this$anyIndexed$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v6    # "$i$f$anyIndexed":I
    :goto_89
    return v0

    .line 1202
    .end local v3    # "permissionFlags":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v4    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    :catchall_8a
    move-exception v0

    move/from16 v11, p2

    move-object v1, v0

    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "userId":I
    :try_start_8e
    throw v1
    :try_end_8f
    .catchall {:try_start_8e .. :try_end_8f} :catchall_8f

    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "userId":I
    :catchall_8f
    move-exception v0

    move-object v3, v0

    invoke-static {v4, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v3

    .line 2876
    :cond_95
    move/from16 v11, p2

    const/4 v0, 0x0

    .line 1197
    .local v0, "$i$a$-requireNotNull-PermissionService$isPermissionsReviewRequired$1":I
    nop

    .end local v0    # "$i$a$-requireNotNull-PermissionService$isPermissionsReviewRequired$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "packageName cannot be null"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onPackageAdded(Lcom/android/server/pm/pkg/PackageState;ZLcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 12
    .param p1, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "isInstantApp"    # Z
    .param p3, "oldPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 2354
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->isApex()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2355
    return-void

    .line 2358
    :cond_7
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->storageVolumeLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 2363
    .local v1, "$i$a$-synchronized-PermissionService$onPackageAdded$1":I
    :try_start_b
    iget-object v2, p0, Lcom/android/server/permission/access/permission/PermissionService;->storageVolumePackageNames:Landroid/util/ArrayMap;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getVolumeUuid()Ljava/lang/String;

    move-result-object v3

    .local v2, "$this$getOrPut$iv":Landroid/util/ArrayMap;
    .local v3, "key$iv":Ljava/lang/Object;
    const/4 v4, 0x0

    .line 52
    .local v4, "$i$f$getOrPut":I
    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_1a

    .local v5, "it$iv":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 53
    .local v6, "$i$a$-let-ArrayMapExtensionsKt$getOrPut$1$iv":I
    goto :goto_26

    .line 55
    .end local v5    # "it$iv":Ljava/lang/Object;
    .end local v6    # "$i$a$-let-ArrayMapExtensionsKt$getOrPut$1$iv":I
    :cond_1a
    const/4 v5, 0x0

    .line 2363
    .local v5, "$i$a$-getOrPut-PermissionService$onPackageAdded$1$1":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 55
    .end local v5    # "$i$a$-getOrPut-PermissionService$onPackageAdded$1$1":I
    move-object v5, v6

    .line 3390
    .local v5, "it$iv":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 55
    .local v7, "$i$a$-also-ArrayMapExtensionsKt$getOrPut$2$iv":I
    invoke-virtual {v2, v3, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v5, v6

    .end local v2    # "$this$getOrPut$iv":Landroid/util/ArrayMap;
    .end local v3    # "key$iv":Ljava/lang/Object;
    .end local v4    # "$i$f$getOrPut":I
    .end local v5    # "it$iv":Ljava/lang/Object;
    .end local v7    # "$i$a$-also-ArrayMapExtensionsKt$getOrPut$2$iv":I
    :goto_26
    check-cast v5, Ljava/util/Collection;

    .line 2364
    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 2363
    invoke-interface {v5, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 2365
    iget-object v2, p0, Lcom/android/server/permission/access/permission/PermissionService;->mountedStorageVolumes:Landroid/util/ArraySet;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getVolumeUuid()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v2
    :try_end_39
    .catchall {:try_start_b .. :try_end_39} :catchall_4c

    if-nez v2, :cond_3e

    .line 2367
    nop

    .end local v1    # "$i$a$-synchronized-PermissionService$onPackageAdded$1":I
    monitor-exit v0

    return-void

    .line 2369
    .restart local v1    # "$i$a$-synchronized-PermissionService$onPackageAdded$1":I
    :cond_3e
    nop

    .end local v1    # "$i$a$-synchronized-PermissionService$onPackageAdded$1":I
    :try_start_3f
    sget-object v1, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_41
    .catchall {:try_start_3f .. :try_end_41} :catchall_4c

    .line 2358
    monitor-exit v0

    .line 2370
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    invoke-interface {p1}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/permission/access/AccessCheckingService;->onPackageAdded$frameworks__base__services__permission__android_common__services_permission_pre_jarjar(Ljava/lang/String;)V

    .line 2371
    return-void

    .line 2358
    :catchall_4c
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public onPackageInstalled(Lcom/android/server/pm/pkg/AndroidPackage;ILcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;I)V
    .registers 21
    .param p1, "androidPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "previousAppId"    # I
    .param p3, "params"    # Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p4, "userId"    # I

    .line 2384
    move-object/from16 v1, p0

    move/from16 v2, p4

    const/4 v0, 0x1

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->isApex()Z

    move-result v3

    if-eqz v3, :cond_c

    .line 2385
    return-void

    .line 2388
    :cond_c
    sget-object v3, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;->DEFAULT:Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;

    move-object/from16 v4, p3

    if-ne v4, v3, :cond_13

    .line 2397
    return-void

    .line 2400
    :cond_13
    iget-object v3, v1, Lcom/android/server/permission/access/permission/PermissionService;->storageVolumeLock:Ljava/lang/Object;

    monitor-enter v3

    const/4 v5, 0x0

    .line 2401
    .local v5, "$i$a$-synchronized-PermissionService$onPackageInstalled$1":I
    :try_start_17
    iget-object v6, v1, Lcom/android/server/permission/access/permission/PermissionService;->mountedStorageVolumes:Landroid/util/ArraySet;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getVolumeUuid()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v6
    :try_end_21
    .catchall {:try_start_17 .. :try_end_21} :catchall_99

    if-nez v6, :cond_26

    .line 2405
    nop

    .end local v5    # "$i$a$-synchronized-PermissionService$onPackageInstalled$1":I
    monitor-exit v3

    return-void

    .line 2407
    .restart local v5    # "$i$a$-synchronized-PermissionService$onPackageInstalled$1":I
    :cond_26
    nop

    .end local v5    # "$i$a$-synchronized-PermissionService$onPackageInstalled$1":I
    :try_start_27
    sget-object v5, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_29
    .catchall {:try_start_27 .. :try_end_29} :catchall_99

    .line 2400
    monitor-exit v3

    .line 2409
    const/4 v3, -0x1

    const/4 v6, 0x0

    if-ne v2, v3, :cond_3e

    .line 2410
    iget-object v3, v1, Lcom/android/server/permission/access/permission/PermissionService;->userManagerService:Lcom/android/server/pm/UserManagerService;

    if-nez v3, :cond_39

    const-string/jumbo v3, "userManagerService"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_39
    invoke-virtual {v3}, Lcom/android/server/pm/UserManagerService;->getUserIdsIncludingPreCreated()[I

    move-result-object v3

    goto :goto_42

    .line 2412
    :cond_3e
    new-array v3, v0, [I

    aput v2, v3, v6

    .line 2409
    :goto_42
    nop

    .line 2408
    nop

    .line 2415
    .local v3, "userIds":[I
    move-object v7, v3

    .local v7, "$this$forEach$iv":[I
    const/4 v8, 0x0

    .line 3391
    .local v8, "$i$f$forEach":I
    array-length v9, v7

    move v10, v6

    :goto_48
    if-ge v10, v9, :cond_5a

    aget v11, v7, v10

    .local v11, "element$iv":I
    move v12, v11

    .local v12, "userId":I
    const/4 v13, 0x0

    .line 2415
    .local v13, "$i$a$-forEach-PermissionService$onPackageInstalled$2":I
    iget-object v14, v1, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15, v12}, Lcom/android/server/permission/access/AccessCheckingService;->onPackageInstalled$frameworks__base__services__permission__android_common__services_permission_pre_jarjar(Ljava/lang/String;I)V

    .line 3391
    .end local v12    # "userId":I
    .end local v13    # "$i$a$-forEach-PermissionService$onPackageInstalled$2":I
    nop

    .end local v11    # "element$iv":I
    add-int/2addr v10, v0

    goto :goto_48

    .line 3392
    :cond_5a
    nop

    .line 2418
    .end local v7    # "$this$forEach$iv":[I
    .end local v8    # "$i$f$forEach":I
    move-object v7, v3

    .restart local v7    # "$this$forEach$iv":[I
    const/4 v8, 0x0

    .line 3393
    .restart local v8    # "$i$f$forEach":I
    array-length v9, v7

    :goto_5e
    if-ge v6, v9, :cond_96

    aget v10, v7, v6

    .local v10, "element$iv":I
    move v11, v10

    .local v11, "userId":I
    const/4 v12, 0x0

    .line 2421
    .local v12, "$i$a$-forEach-PermissionService$onPackageInstalled$3":I
    iget-object v13, v1, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v13, :cond_6f

    const-string/jumbo v13, "packageManagerInternal"

    invoke-static {v13}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v13, 0x0

    :cond_6f
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/content/pm/PackageManagerInternal;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v13

    invoke-static {v13}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 2420
    nop

    .line 2422
    .local v13, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    nop

    .line 2423
    nop

    .line 2424
    invoke-interface {v13}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v14

    .line 2425
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;->getAllowlistedRestrictedPermissions()Ljava/util/List;

    move-result-object v15

    .line 2426
    nop

    .line 2422
    move-object/from16 v5, p1

    invoke-direct {v1, v5, v14, v15, v11}, Lcom/android/server/permission/access/permission/PermissionService;->addAllowlistedRestrictedPermissionsUnchecked(Lcom/android/server/pm/pkg/AndroidPackage;ILjava/util/List;I)V

    .line 2428
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;->getPermissionStates()Landroid/util/ArrayMap;

    move-result-object v14

    invoke-direct {v1, v13, v11, v14}, Lcom/android/server/permission/access/permission/PermissionService;->setRequestedPermissionStates(Lcom/android/server/pm/pkg/PackageState;ILandroid/util/ArrayMap;)V

    .line 2429
    nop

    .line 3393
    .end local v11    # "userId":I
    .end local v12    # "$i$a$-forEach-PermissionService$onPackageInstalled$3":I
    .end local v13    # "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    nop

    .end local v10    # "element$iv":I
    add-int/2addr v6, v0

    goto :goto_5e

    .line 3394
    :cond_96
    move-object/from16 v5, p1

    .line 2430
    .end local v7    # "$this$forEach$iv":[I
    .end local v8    # "$i$f$forEach":I
    return-void

    .line 2400
    .end local v3    # "userIds":[I
    :catchall_99
    move-exception v0

    move-object/from16 v5, p1

    monitor-exit v3

    throw v0
.end method

.method public onPackageRemoved(Lcom/android/server/pm/pkg/AndroidPackage;)V
    .registers 2
    .param p1, "androidPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 2376
    return-void
.end method

.method public onPackageUninstalled(Ljava/lang/String;ILcom/android/server/pm/pkg/PackageState;Lcom/android/server/pm/pkg/AndroidPackage;Ljava/util/List;I)V
    .registers 21
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "appId"    # I
    .param p3, "packageState"    # Lcom/android/server/pm/pkg/PackageState;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p4, "androidPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p5, "sharedUserPkgs"    # Ljava/util/List;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p6, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcom/android/server/pm/pkg/PackageState;",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            "Ljava/util/List<",
            "+",
            "Lcom/android/server/pm/pkg/AndroidPackage;",
            ">;I)V"
        }
    .end annotation

    .line 2440
    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p2

    move/from16 v3, p6

    invoke-interface/range {p3 .. p3}, Lcom/android/server/pm/pkg/PackageState;->isApex()Z

    move-result v4

    if-eqz v4, :cond_d

    .line 2441
    return-void

    .line 2445
    :cond_d
    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-ne v3, v4, :cond_22

    .line 2446
    iget-object v4, v0, Lcom/android/server/permission/access/permission/PermissionService;->userManagerService:Lcom/android/server/pm/UserManagerService;

    if-nez v4, :cond_1d

    const-string/jumbo v4, "userManagerService"

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v6

    :cond_1d
    invoke-virtual {v4}, Lcom/android/server/pm/UserManagerService;->getUserIdsIncludingPreCreated()[I

    move-result-object v4

    goto :goto_27

    .line 2448
    :cond_22
    const/4 v4, 0x1

    new-array v4, v4, [I

    aput v3, v4, v5

    .line 2445
    :goto_27
    nop

    .line 2444
    nop

    .line 2450
    .local v4, "userIds":[I
    move-object v7, v4

    .local v7, "$this$forEach$iv":[I
    const/4 v8, 0x0

    .line 3395
    .local v8, "$i$f$forEach":I
    array-length v9, v7

    :goto_2c
    if-ge v5, v9, :cond_3b

    aget v10, v7, v5

    .local v10, "element$iv":I
    move v11, v10

    .local v11, "it":I
    const/4 v12, 0x0

    .line 2450
    .local v12, "$i$a$-forEach-PermissionService$onPackageUninstalled$1":I
    iget-object v13, v0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    invoke-virtual {v13, p1, v2, v11}, Lcom/android/server/permission/access/AccessCheckingService;->onPackageUninstalled$frameworks__base__services__permission__android_common__services_permission_pre_jarjar(Ljava/lang/String;II)V

    .line 3395
    .end local v11    # "it":I
    .end local v12    # "$i$a$-forEach-PermissionService$onPackageUninstalled$1":I
    nop

    .end local v10    # "element$iv":I
    add-int/lit8 v5, v5, 0x1

    goto :goto_2c

    .line 3396
    :cond_3b
    nop

    .line 2451
    .end local v7    # "$this$forEach$iv":[I
    .end local v8    # "$i$f$forEach":I
    iget-object v5, v0, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v5, :cond_47

    const-string/jumbo v5, "packageManagerInternal"

    invoke-static {v5}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_48

    :cond_47
    move-object v6, v5

    :goto_48
    invoke-virtual {v6}, Landroid/content/pm/PackageManagerInternal;->getPackageStates()Landroid/util/ArrayMap;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/pkg/PackageStateInternal;

    .line 2452
    .local v5, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-nez v5, :cond_59

    .line 2453
    iget-object v6, v0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    invoke-virtual {v6, p1, v2}, Lcom/android/server/permission/access/AccessCheckingService;->onPackageRemoved$frameworks__base__services__permission__android_common__services_permission_pre_jarjar(Ljava/lang/String;I)V

    .line 2455
    :cond_59
    return-void
.end method

.method public onStorageVolumeMounted(Ljava/lang/String;Z)V
    .registers 8
    .param p1, "volumeUuid"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "fingerprintChanged"    # Z

    .line 2337
    const/4 v0, 0x0

    .line 2338
    .local v0, "packageNames":Ljava/lang/Object;
    iget-object v1, p0, Lcom/android/server/permission/access/permission/PermissionService;->storageVolumeLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 2341
    .local v2, "$i$a$-synchronized-PermissionService$onStorageVolumeMounted$1":I
    :try_start_5
    iget-object v3, p0, Lcom/android/server/permission/access/permission/PermissionService;->storageVolumePackageNames:Landroid/util/ArrayMap;

    invoke-virtual {v3, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-nez v3, :cond_16

    invoke-static {}, Lcom/android/server/permission/jarjar/kotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    goto :goto_16

    .line 2338
    .end local v2    # "$i$a$-synchronized-PermissionService$onStorageVolumeMounted$1":I
    :catchall_14
    move-exception v2

    goto :goto_3c

    .line 2341
    .restart local v2    # "$i$a$-synchronized-PermissionService$onStorageVolumeMounted$1":I
    :cond_16
    :goto_16
    move-object v0, v3

    .line 2342
    iget-object v3, p0, Lcom/android/server/permission/access/permission/PermissionService;->mountedStorageVolumes:Landroid/util/ArraySet;

    .local v3, "$this$plusAssign$iv":Landroid/util/ArraySet;
    const/4 v4, 0x0

    .line 72
    .local v4, "$i$f$plusAssign":I
    invoke-virtual {v3, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 73
    nop

    .line 2343
    .end local v3    # "$this$plusAssign$iv":Landroid/util/ArraySet;
    .end local v4    # "$i$f$plusAssign":I
    nop

    .end local v2    # "$i$a$-synchronized-PermissionService$onStorageVolumeMounted$1":I
    sget-object v2, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_21
    .catchall {:try_start_5 .. :try_end_21} :catchall_14

    .line 2338
    monitor-exit v1

    .line 2344
    move-object v1, p0

    .local v1, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/4 v2, 0x0

    .line 2458
    .local v2, "$i$f$withCorkedPackageInfoCache":I
    invoke-static {}, Landroid/content/pm/PackageManager;->corkPackageInfoCache()V

    .line 2459
    nop

    .line 2460
    const/4 v3, 0x0

    .line 2345
    .local v3, "$i$a$-withCorkedPackageInfoCache-PermissionService$onStorageVolumeMounted$2":I
    :try_start_29
    iget-object v4, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    invoke-virtual {v4, p1, v0, p2}, Lcom/android/server/permission/access/AccessCheckingService;->onStorageVolumeMounted$frameworks__base__services__permission__android_common__services_permission_pre_jarjar(Ljava/lang/String;Ljava/util/List;Z)V

    .line 2346
    nop

    .end local v3    # "$i$a$-withCorkedPackageInfoCache-PermissionService$onStorageVolumeMounted$2":I
    sget-object v3, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_31
    .catchall {:try_start_29 .. :try_end_31} :catchall_37

    .line 2460
    nop

    .line 2462
    invoke-static {}, Landroid/content/pm/PackageManager;->uncorkPackageInfoCache()V

    .line 2460
    nop

    .line 2347
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v2    # "$i$f$withCorkedPackageInfoCache":I
    return-void

    .line 2462
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local v2    # "$i$f$withCorkedPackageInfoCache":I
    :catchall_37
    move-exception v3

    invoke-static {}, Landroid/content/pm/PackageManager;->uncorkPackageInfoCache()V

    throw v3

    .line 2338
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v2    # "$i$f$withCorkedPackageInfoCache":I
    :goto_3c
    monitor-exit v1

    throw v2
.end method

.method public onSystemReady()V
    .registers 13

    .line 2311
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    invoke-virtual {v0}, Lcom/android/server/permission/access/AccessCheckingService;->onSystemReady$frameworks__base__services__permission__android_common__services_permission_pre_jarjar()V

    .line 2313
    const-class v0, Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    .line 2314
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    .line 2313
    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->virtualDeviceManagerInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    .line 2315
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->virtualDeviceManagerInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    if-eqz v0, :cond_66

    invoke-virtual {v0}, Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;->getAllPersistentDeviceIds()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_66

    .local v0, "persistentDeviceIds":Ljava/util/Set;
    const/4 v1, 0x0

    .line 2316
    .local v1, "$i$a$-let-PermissionService$onSystemReady$1":I
    iget-object v2, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v2, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v3, 0x0

    .line 292
    .local v3, "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 293
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->stateLock:Ljava/lang/Object;
    invoke-static {v2}, Lcom/android/server/permission/access/AccessCheckingService;->access$getStateLock$p(Lcom/android/server/permission/access/AccessCheckingService;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    const/4 v5, 0x0

    .line 294
    .local v5, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :try_start_24
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v2}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v6

    if-nez v6, :cond_34

    const-string/jumbo v6, "state"

    invoke-static {v6}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v6, 0x0

    goto :goto_34

    .line 293
    .end local v5    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :catchall_32
    move-exception v5

    goto :goto_67

    .line 294
    .restart local v5    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_34
    :goto_34
    nop

    .line 295
    .local v6, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    invoke-virtual {v6}, Lcom/android/server/permission/access/AccessState;->toMutable()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v7

    .line 296
    .local v7, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    new-instance v8, Lcom/android/server/permission/access/MutateStateScope;

    invoke-direct {v8, v6, v7}, Lcom/android/server/permission/access/MutateStateScope;-><init>(Lcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/MutableAccessState;)V

    .local v8, "$this$onSystemReady_u24lambda_u24187_u24lambda_u24186":Lcom/android/server/permission/access/MutateStateScope;
    const/4 v9, 0x0

    .line 2317
    .local v9, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$onSystemReady$1$1":I
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->devicePolicy:Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    invoke-static {p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getDevicePolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/DevicePermissionPolicy;

    move-result-object v10

    .line 2876
    .local v10, "$this$onSystemReady_u24lambda_u24187_u24lambda_u24186_u24lambda_u24185":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    const/4 v11, 0x0

    .line 2317
    .local v11, "$i$a$-with-PermissionService$onSystemReady$1$1$1":I
    invoke-virtual {v10, v8, v0}, Lcom/android/server/permission/access/permission/DevicePermissionPolicy;->trimDevicePermissionStates(Lcom/android/server/permission/access/MutateStateScope;Ljava/util/Set;)V

    .line 2318
    .end local v10    # "$this$onSystemReady_u24lambda_u24187_u24lambda_u24186_u24lambda_u24185":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    .end local v11    # "$i$a$-with-PermissionService$onSystemReady$1$1$1":I
    nop

    .line 296
    .end local v8    # "$this$onSystemReady_u24lambda_u24187_u24lambda_u24186":Lcom/android/server/permission/access/MutateStateScope;
    .end local v9    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$onSystemReady$1$1":I
    nop

    .line 297
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->persistence:Lcom/android/server/permission/access/AccessPersistence;
    invoke-static {v2}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPersistence$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPersistence;

    move-result-object v8

    invoke-virtual {v8, v7}, Lcom/android/server/permission/access/AccessPersistence;->write(Lcom/android/server/permission/access/AccessState;)V

    .line 298
    invoke-static {v2, v7}, Lcom/android/server/permission/access/AccessCheckingService;->access$setState$p(Lcom/android/server/permission/access/AccessCheckingService;Lcom/android/server/permission/access/AccessState;)V

    .line 299
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->policy:Lcom/android/server/permission/access/AccessPolicy;
    invoke-static {v2}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPolicy$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPolicy;

    move-result-object v8

    .line 3371
    .local v8, "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    const/4 v9, 0x0

    .line 299
    .local v9, "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    new-instance v10, Lcom/android/server/permission/access/GetStateScope;

    invoke-direct {v10, v7}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    invoke-virtual {v8, v10}, Lcom/android/server/permission/access/AccessPolicy;->onStateMutated(Lcom/android/server/permission/access/GetStateScope;)V

    .line 300
    .end local v8    # "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    .end local v9    # "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    nop

    .end local v5    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v6    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .end local v7    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    sget-object v5, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_63
    .catchall {:try_start_24 .. :try_end_63} :catchall_32

    .line 293
    monitor-exit v4

    .line 301
    nop

    .line 2319
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v3    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 2315
    .end local v0    # "persistentDeviceIds":Ljava/util/Set;
    .end local v1    # "$i$a$-let-PermissionService$onSystemReady$1":I
    :cond_66
    goto :goto_69

    .line 293
    .restart local v0    # "persistentDeviceIds":Ljava/util/Set;
    .restart local v1    # "$i$a$-let-PermissionService$onSystemReady$1":I
    .restart local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v3    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :goto_67
    monitor-exit v4

    throw v5

    .line 2320
    .end local v0    # "persistentDeviceIds":Ljava/util/Set;
    .end local v1    # "$i$a$-let-PermissionService$onSystemReady$1":I
    .end local v2    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v3    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :goto_69
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->virtualDeviceManagerInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    if-eqz v0, :cond_75

    new-instance v1, Lcom/android/server/permission/access/permission/PermissionService$onSystemReady$2;

    invoke-direct {v1, p0}, Lcom/android/server/permission/access/permission/PermissionService$onSystemReady$2;-><init>(Lcom/android/server/permission/access/permission/PermissionService;)V

    invoke-virtual {v0, v1}, Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;->registerPersistentDeviceIdRemovedListener(Ljava/util/function/Consumer;)V

    .line 2324
    :cond_75
    nop

    .line 2325
    new-instance v0, Landroid/permission/PermissionControllerManager;

    iget-object v1, p0, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    invoke-static {}, Lcom/android/server/PermissionThread;->getHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/permission/PermissionControllerManager;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    .line 2324
    iput-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->permissionControllerManager:Landroid/permission/PermissionControllerManager;

    .line 2326
    return-void
.end method

.method public onUserCreated(I)V
    .registers 6
    .param p1, "userId"    # I

    .line 2329
    move-object v0, p0

    .local v0, "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    const/4 v1, 0x0

    .line 2458
    .local v1, "$i$f$withCorkedPackageInfoCache":I
    invoke-static {}, Landroid/content/pm/PackageManager;->corkPackageInfoCache()V

    .line 2459
    nop

    .line 2460
    const/4 v2, 0x0

    .line 2329
    .local v2, "$i$a$-withCorkedPackageInfoCache-PermissionService$onUserCreated$1":I
    :try_start_7
    iget-object v3, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    invoke-virtual {v3, p1}, Lcom/android/server/permission/access/AccessCheckingService;->onUserAdded$frameworks__base__services__permission__android_common__services_permission_pre_jarjar(I)V

    .end local v2    # "$i$a$-withCorkedPackageInfoCache-PermissionService$onUserCreated$1":I
    sget-object v2, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_14

    .line 2460
    nop

    .line 2462
    invoke-static {}, Landroid/content/pm/PackageManager;->uncorkPackageInfoCache()V

    .line 2460
    nop

    .line 2330
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .end local v1    # "$i$f$withCorkedPackageInfoCache":I
    return-void

    .line 2462
    .restart local v0    # "this_$iv":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local v1    # "$i$f$withCorkedPackageInfoCache":I
    :catchall_14
    move-exception v2

    invoke-static {}, Landroid/content/pm/PackageManager;->uncorkPackageInfoCache()V

    throw v2
.end method

.method public onUserRemoved(I)V
    .registers 3
    .param p1, "userId"    # I

    .line 2333
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    invoke-virtual {v0, p1}, Lcom/android/server/permission/access/AccessCheckingService;->onUserRemoved$frameworks__base__services__permission__android_common__services_permission_pre_jarjar(I)V

    .line 2334
    return-void
.end method

.method public queryPermissionsByGroup(Ljava/lang/String;I)Ljava/util/List;
    .registers 29
    .param p1, "permissionGroupName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p2, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Landroid/content/pm/PermissionInfo;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 288
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    iget-object v0, v7, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    const/4 v9, 0x0

    if-nez v0, :cond_10

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v9

    :cond_10
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v10

    move-object v0, v10

    .local v0, "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v11, 0x0

    .line 289
    .local v11, "$i$a$-use-PermissionService$queryPermissionsByGroup$1":I
    :try_start_16
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    move v12, v1

    .line 290
    .local v12, "callingUid":I
    invoke-direct {v7, v0, v12}, Lcom/android/server/permission/access/permission/PermissionService;->isUidInstantApp(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;I)Z

    move-result v1
    :try_end_1f
    .catchall {:try_start_16 .. :try_end_1f} :catchall_3a

    if-eqz v1, :cond_26

    .line 291
    nop

    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v11    # "$i$a$-use-PermissionService$queryPermissionsByGroup$1":I
    .end local v12    # "callingUid":I
    invoke-static {v10, v9}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v9

    .line 295
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v11    # "$i$a$-use-PermissionService$queryPermissionsByGroup$1":I
    .restart local v12    # "callingUid":I
    :cond_26
    :try_start_26
    iget-object v1, v7, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v1, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v2, 0x0

    .line 286
    .local v2, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v3, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v1}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v4

    if-nez v4, :cond_3e

    const-string/jumbo v4, "state"

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v9

    goto :goto_3e

    .line 311
    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v2    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local v11    # "$i$a$-use-PermissionService$queryPermissionsByGroup$1":I
    .end local v12    # "callingUid":I
    :catchall_3a
    move-exception v0

    move-object v1, v0

    goto/16 :goto_fc

    .line 287
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v2    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .restart local v11    # "$i$a$-use-PermissionService$queryPermissionsByGroup$1":I
    .restart local v12    # "callingUid":I
    :cond_3e
    :goto_3e
    invoke-direct {v3, v4}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v3, "$this$queryPermissionsByGroup_u24lambda_u2417_u24lambda_u2415":Lcom/android/server/permission/access/GetStateScope;
    const/4 v4, 0x0

    .line 296
    .local v4, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$queryPermissionsByGroup$1$permissions$1":I
    if-eqz v8, :cond_68

    .line 298
    iget-object v5, v7, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v5, "$this$queryPermissionsByGroup_u24lambda_u2417_u24lambda_u2415_u24lambda_u2413":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v6, 0x0

    .line 298
    .local v6, "$i$a$-with-PermissionService$queryPermissionsByGroup$1$permissions$1$permissionGroup$1":I
    invoke-virtual {v5, v3}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissionGroups(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v13

    invoke-virtual {v13, v8}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/content/pm/PermissionGroupInfo;
    :try_end_51
    .catchall {:try_start_26 .. :try_end_51} :catchall_3a

    .end local v5    # "$this$queryPermissionsByGroup_u24lambda_u2417_u24lambda_u2415_u24lambda_u2413":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v6    # "$i$a$-with-PermissionService$queryPermissionsByGroup$1$permissions$1$permissionGroup$1":I
    if-nez v13, :cond_58

    .line 299
    nop

    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v2    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local v3    # "$this$queryPermissionsByGroup_u24lambda_u2417_u24lambda_u2415":Lcom/android/server/permission/access/GetStateScope;
    .end local v4    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$queryPermissionsByGroup$1$permissions$1":I
    .end local v11    # "$i$a$-use-PermissionService$queryPermissionsByGroup$1":I
    .end local v12    # "callingUid":I
    invoke-static {v10, v9}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v9

    .line 298
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v2    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .restart local v3    # "$this$queryPermissionsByGroup_u24lambda_u2417_u24lambda_u2415":Lcom/android/server/permission/access/GetStateScope;
    .restart local v4    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$queryPermissionsByGroup$1$permissions$1":I
    .restart local v11    # "$i$a$-use-PermissionService$queryPermissionsByGroup$1":I
    .restart local v12    # "callingUid":I
    :cond_58
    nop

    .line 297
    move-object v5, v13

    .line 301
    .local v5, "permissionGroup":Landroid/content/pm/PermissionGroupInfo;
    nop

    .line 302
    :try_start_5b
    iget-object v6, v5, Landroid/content/pm/PermissionGroupInfo;->packageName:Ljava/lang/String;

    invoke-direct {v7, v0, v6, v12}, Lcom/android/server/permission/access/permission/PermissionService;->isPackageVisibleToUid(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;I)Z

    move-result v6
    :try_end_61
    .catchall {:try_start_5b .. :try_end_61} :catchall_3a

    if-nez v6, :cond_68

    .line 304
    nop

    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v2    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local v3    # "$this$queryPermissionsByGroup_u24lambda_u2417_u24lambda_u2415":Lcom/android/server/permission/access/GetStateScope;
    .end local v4    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$queryPermissionsByGroup$1$permissions$1":I
    .end local v5    # "permissionGroup":Landroid/content/pm/PermissionGroupInfo;
    .end local v11    # "$i$a$-use-PermissionService$queryPermissionsByGroup$1":I
    .end local v12    # "callingUid":I
    invoke-static {v10, v9}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v9

    .line 308
    .restart local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v2    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .restart local v3    # "$this$queryPermissionsByGroup_u24lambda_u2417_u24lambda_u2415":Lcom/android/server/permission/access/GetStateScope;
    .restart local v4    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$queryPermissionsByGroup$1$permissions$1":I
    .restart local v11    # "$i$a$-use-PermissionService$queryPermissionsByGroup$1":I
    .restart local v12    # "callingUid":I
    :cond_68
    :try_start_68
    iget-object v5, v7, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v5, "$this$queryPermissionsByGroup_u24lambda_u2417_u24lambda_u2415_u24lambda_u2414":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v6, 0x0

    .line 308
    .local v6, "$i$a$-with-PermissionService$queryPermissionsByGroup$1$permissions$1$1":I
    invoke-virtual {v5, v3}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v13

    .line 287
    .end local v3    # "$this$queryPermissionsByGroup_u24lambda_u2417_u24lambda_u2415":Lcom/android/server/permission/access/GetStateScope;
    .end local v4    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$queryPermissionsByGroup$1$permissions$1":I
    .end local v5    # "$this$queryPermissionsByGroup_u24lambda_u2417_u24lambda_u2415_u24lambda_u2414":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v6    # "$i$a$-with-PermissionService$queryPermissionsByGroup$1$permissions$1$1":I
    nop

    .line 295
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v2    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 294
    nop

    .line 311
    .local v13, "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .local v1, "destination$iv":Ljava/util/Collection;
    move-object v14, v13

    .local v14, "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    move-object v15, v1

    .end local v1    # "destination$iv":Ljava/util/Collection;
    .local v15, "destination$iv":Ljava/util/Collection;
    const/16 v16, 0x0

    .line 88
    .local v16, "$i$f$mapNotNullIndexedTo":I
    move-object v6, v14

    .local v6, "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/16 v17, 0x0

    .line 47
    .local v17, "$i$f$forEachIndexed":I
    const/4 v1, 0x0

    .local v1, "index$iv$iv":I
    invoke-virtual {v6}, Lcom/android/server/permission/access/immutable/IndexedMap;->getSize()I

    move-result v5

    move v4, v1

    .end local v1    # "index$iv$iv":I
    .local v4, "index$iv$iv":I
    :goto_84
    if-ge v4, v5, :cond_f1

    .line 48
    invoke-virtual {v6, v4}, Lcom/android/server/permission/access/immutable/IndexedMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v6, v4}, Lcom/android/server/permission/access/immutable/IndexedMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    move v3, v4

    .local v3, "index$iv":I
    move-object/from16 v18, v2

    .local v18, "value$iv":Ljava/lang/Object;
    move-object/from16 v19, v1

    .local v19, "key$iv":Ljava/lang/Object;
    move/from16 v20, v3

    .end local v3    # "index$iv":I
    .local v20, "index$iv":I
    const/16 v21, 0x0

    .line 88
    .local v21, "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    move-object/from16 v2, v18

    check-cast v2, Lcom/android/server/permission/access/permission/Permission;

    move-object/from16 v1, v19

    check-cast v1, Ljava/lang/String;

    .local v2, "permission":Lcom/android/server/permission/access/permission/Permission;
    const/16 v22, 0x0

    .line 312
    .local v22, "$i$a$-mapNotNullIndexedTo-PermissionService$queryPermissionsByGroup$1$1":I
    nop

    .line 313
    move-object v1, v2

    .local v1, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 39
    .local v3, "$i$f$getGroupName":I
    invoke-virtual {v1}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v9

    iget-object v9, v9, Landroid/content/pm/PermissionInfo;->group:Ljava/lang/String;

    .line 313
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$getGroupName":I
    invoke-static {v9, v8}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_dc

    .line 314
    move-object v1, v2

    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v3, 0x0

    .line 36
    .local v3, "$i$f$getPackageName":I
    invoke-virtual {v1}, Lcom/android/server/permission/access/permission/Permission;->getPermissionInfo()Landroid/content/pm/PermissionInfo;

    move-result-object v9

    iget-object v9, v9, Landroid/content/pm/PermissionInfo;->packageName:Ljava/lang/String;

    .line 314
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v3    # "$i$f$getPackageName":I
    invoke-direct {v7, v0, v9, v12}, Lcom/android/server/permission/access/permission/PermissionService;->isPackageVisibleToUid(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_d6

    .line 316
    const/4 v9, 0x2

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v1, p0

    move/from16 v3, p2

    move/from16 v25, v4

    .end local v4    # "index$iv$iv":I
    .local v25, "index$iv$iv":I
    move/from16 v4, v24

    move/from16 v24, v5

    move v5, v9

    move-object v9, v6

    .end local v6    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .local v9, "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    move-object/from16 v6, v23

    invoke-static/range {v1 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->generatePermissionInfo$default(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/permission/Permission;IIILjava/lang/Object;)Landroid/content/pm/PermissionInfo;

    move-result-object v1

    goto :goto_e2

    .line 314
    .end local v9    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v25    # "index$iv$iv":I
    .restart local v4    # "index$iv$iv":I
    .restart local v6    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    :cond_d6
    move/from16 v25, v4

    move/from16 v24, v5

    move-object v9, v6

    .end local v4    # "index$iv$iv":I
    .end local v6    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v9    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v25    # "index$iv$iv":I
    goto :goto_e1

    .line 313
    .end local v9    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v25    # "index$iv$iv":I
    .restart local v4    # "index$iv$iv":I
    .restart local v6    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    :cond_dc
    move/from16 v25, v4

    move/from16 v24, v5

    move-object v9, v6

    .line 318
    .end local v4    # "index$iv$iv":I
    .end local v6    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v9    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v25    # "index$iv$iv":I
    :goto_e1
    const/4 v1, 0x0

    .line 312
    :goto_e2
    nop

    .line 88
    .end local v2    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .end local v22    # "$i$a$-mapNotNullIndexedTo-PermissionService$queryPermissionsByGroup$1$1":I
    if-eqz v1, :cond_e9

    .line 2897
    .local v1, "it$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 88
    .local v2, "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv":I
    invoke-interface {v15, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_e9
    .catchall {:try_start_68 .. :try_end_e9} :catchall_3a

    .line 48
    .end local v1    # "it$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$1$iv":I
    .end local v18    # "value$iv":Ljava/lang/Object;
    .end local v19    # "key$iv":Ljava/lang/Object;
    .end local v20    # "index$iv":I
    .end local v21    # "$i$a$-forEachIndexed-IndexedMapExtensionsKt$mapNotNullIndexedTo$1$iv":I
    :cond_e9
    nop

    .line 47
    add-int/lit8 v4, v25, 0x1

    move-object v6, v9

    move/from16 v5, v24

    const/4 v9, 0x0

    .end local v25    # "index$iv$iv":I
    .restart local v4    # "index$iv$iv":I
    goto :goto_84

    .end local v9    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v6    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    :cond_f1
    move/from16 v25, v4

    move-object v9, v6

    .line 50
    .end local v4    # "index$iv$iv":I
    .end local v6    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .restart local v9    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    nop

    .line 89
    .end local v9    # "$this$forEachIndexed$iv$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v17    # "$i$f$forEachIndexed":I
    nop

    .end local v14    # "$this$mapNotNullIndexedTo$iv":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v15    # "destination$iv":Ljava/util/Collection;
    .end local v16    # "$i$f$mapNotNullIndexedTo":I
    nop

    .line 311
    .end local v0    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v11    # "$i$a$-use-PermissionService$queryPermissionsByGroup$1":I
    .end local v12    # "callingUid":I
    .end local v13    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    const/4 v0, 0x0

    invoke-static {v10, v0}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    return-object v15

    :goto_fc
    nop

    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "permissionGroupName":Ljava/lang/String;
    .end local p2    # "flags":I
    :try_start_fd
    throw v1
    :try_end_fe
    .catchall {:try_start_fd .. :try_end_fe} :catchall_fe

    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "permissionGroupName":Ljava/lang/String;
    .restart local p2    # "flags":I
    :catchall_fe
    move-exception v0

    move-object v2, v0

    invoke-static {v10, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method public readLegacyPermissionStateTEMP()V
    .registers 1

    .line 2297
    return-void
.end method

.method public readLegacyPermissionsTEMP(Lcom/android/server/pm/permission/LegacyPermissionSettings;)V
    .registers 3
    .param p1, "legacyPermissionSettings"    # Lcom/android/server/pm/permission/LegacyPermissionSettings;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 2252
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    invoke-virtual {v0}, Lcom/android/server/permission/access/AccessCheckingService;->initialize()V

    .line 2253
    return-void
.end method

.method public removeAllowlistedRestrictedPermission(Ljava/lang/String;Ljava/lang/String;II)Z
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "allowlistedFlags"    # I
    .param p4, "userId"    # I

    .line 1742
    if-eqz p2, :cond_2b

    .line 1743
    invoke-direct {p0, p2}, Lcom/android/server/permission/access/permission/PermissionService;->enforceRestrictedPermission(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 1744
    return v1

    .line 1748
    :cond_a
    invoke-virtual {p0, p1, p3, p4}, Lcom/android/server/permission/access/permission/PermissionService;->getAllowlistedRestrictedPermissions(Ljava/lang/String;II)Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_11

    .line 1749
    return v1

    .line 1748
    :cond_11
    nop

    .line 1747
    nop

    .line 1751
    .local v0, "permissions":Ljava/util/ArrayList;
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 1752
    nop

    .line 1753
    nop

    .line 1754
    nop

    .line 1755
    nop

    .line 1756
    nop

    .line 1757
    nop

    .line 1752
    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, v0

    move v5, p3

    move v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/android/server/permission/access/permission/PermissionService;->setAllowlistedRestrictedPermissions(Ljava/lang/String;Ljava/util/List;IIZ)Z

    move-result v1

    return v1

    .line 1761
    :cond_2a
    return v1

    .line 2876
    .end local v0    # "permissions":Ljava/util/ArrayList;
    :cond_2b
    const/4 v0, 0x0

    .line 1742
    .local v0, "$i$a$-requireNotNull-PermissionService$removeAllowlistedRestrictedPermission$1":I
    nop

    .end local v0    # "$i$a$-requireNotNull-PermissionService$removeAllowlistedRestrictedPermission$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "permissionName cannot be null"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removeOnPermissionsChangeListener(Landroid/permission/IOnPermissionsChangeListener;)V
    .registers 5
    .param p1, "listener"    # Landroid/permission/IOnPermissionsChangeListener;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 1914
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    .line 1915
    nop

    .line 1916
    nop

    .line 1914
    const-string v1, "android.permission.OBSERVE_GRANT_REVOKE_PERMISSIONS"

    const-string/jumbo v2, "removeOnPermissionsChangeListener"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1919
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->onPermissionsChangeListeners:Lcom/android/server/permission/access/permission/PermissionService$OnPermissionsChangeListeners;

    if-nez v0, :cond_17

    const-string/jumbo v0, "onPermissionsChangeListeners"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_17
    invoke-virtual {v0, p1}, Lcom/android/server/permission/access/permission/PermissionService$OnPermissionsChangeListeners;->removeListener(Landroid/permission/IOnPermissionsChangeListener;)V

    .line 1920
    return-void
.end method

.method public removePermission(Ljava/lang/String;)V
    .registers 16
    .param p1, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 407
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 408
    .local v0, "callingUid":I
    iget-object v1, p0, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    const/4 v2, 0x0

    if-nez v1, :cond_10

    const-string/jumbo v1, "packageManagerLocal"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_10
    invoke-interface {v1}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v1

    move-object v3, v1

    .line 2876
    .local v3, "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v4, 0x0

    .line 408
    .local v4, "$i$a$-use-PermissionService$removePermission$1":I
    :try_start_16
    invoke-direct {p0, v3, v0}, Lcom/android/server/permission/access/permission/PermissionService;->isUidInstantApp(Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;I)Z

    move-result v5
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_af

    .end local v3    # "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v4    # "$i$a$-use-PermissionService$removePermission$1":I
    invoke-static {v1, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    if-nez v5, :cond_a7

    .line 411
    iget-object v1, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v1, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v3, 0x0

    .line 292
    .local v3, "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 293
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->stateLock:Ljava/lang/Object;
    invoke-static {v1}, Lcom/android/server/permission/access/AccessCheckingService;->access$getStateLock$p(Lcom/android/server/permission/access/AccessCheckingService;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    const/4 v5, 0x0

    .line 294
    .local v5, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :try_start_29
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v1}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v6

    if-nez v6, :cond_38

    const-string/jumbo v6, "state"

    invoke-static {v6}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_39

    .line 293
    .end local v5    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :catchall_36
    move-exception v2

    goto :goto_a5

    .line 294
    .restart local v5    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_38
    move-object v2, v6

    .line 295
    .local v2, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    :goto_39
    invoke-virtual {v2}, Lcom/android/server/permission/access/AccessState;->toMutable()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v6

    .line 296
    .local v6, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    new-instance v7, Lcom/android/server/permission/access/MutateStateScope;

    invoke-direct {v7, v2, v6}, Lcom/android/server/permission/access/MutateStateScope;-><init>(Lcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/MutableAccessState;)V

    .local v7, "$this$removePermission_u24lambda_u2437":Lcom/android/server/permission/access/MutateStateScope;
    const/4 v8, 0x0

    .line 412
    .local v8, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$removePermission$2":I
    # invokes: Lcom/android/server/permission/access/permission/PermissionService;->getAndEnforcePermissionTree(Lcom/android/server/permission/access/GetStateScope;Ljava/lang/String;)Lcom/android/server/permission/access/permission/Permission;
    invoke-static {p0, v7, p1}, Lcom/android/server/permission/access/permission/PermissionService;->access$getAndEnforcePermissionTree(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/GetStateScope;Ljava/lang/String;)Lcom/android/server/permission/access/permission/Permission;

    .line 413
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    invoke-static {p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getPolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    move-result-object v9

    .line 2876
    .local v9, "$this$removePermission_u24lambda_u2437_u24lambda_u2435":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v10, 0x0

    .line 413
    .local v10, "$i$a$-with-PermissionService$removePermission$2$permission$1":I
    invoke-virtual {v9, v7}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v11

    invoke-virtual {v11, p1}, Lcom/android/server/permission/access/immutable/IndexedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/permission/access/permission/Permission;

    .end local v9    # "$this$removePermission_u24lambda_u2437_u24lambda_u2435":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v10    # "$i$a$-with-PermissionService$removePermission$2$permission$1":I
    if-nez v11, :cond_58

    goto :goto_70

    :cond_58
    move-object v9, v11

    .line 415
    .local v9, "permission":Lcom/android/server/permission/access/permission/Permission;
    move-object v10, v9

    .local v10, "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    const/4 v11, 0x0

    .line 42
    .local v11, "$i$f$isDynamic":I
    invoke-virtual {v10}, Lcom/android/server/permission/access/permission/Permission;->getType()I

    move-result v12

    const/4 v13, 0x2

    if-ne v12, v13, :cond_64

    const/4 v12, 0x1

    goto :goto_65

    :cond_64
    const/4 v12, 0x0

    .line 415
    .end local v10    # "this_$iv":Lcom/android/server/permission/access/permission/Permission;
    .end local v11    # "$i$f$isDynamic":I
    :goto_65
    if-eqz v12, :cond_8e

    .line 422
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    invoke-static {p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getPolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    move-result-object v10

    .line 2876
    .local v10, "$this$removePermission_u24lambda_u2437_u24lambda_u2436":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v11, 0x0

    .line 422
    .local v11, "$i$a$-with-PermissionService$removePermission$2$1":I
    invoke-virtual {v10, v7, v9}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->removePermission(Lcom/android/server/permission/access/MutateStateScope;Lcom/android/server/permission/access/permission/Permission;)V

    .line 423
    .end local v10    # "$this$removePermission_u24lambda_u2437_u24lambda_u2436":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v11    # "$i$a$-with-PermissionService$removePermission$2$1":I
    nop

    .line 296
    .end local v7    # "$this$removePermission_u24lambda_u2437":Lcom/android/server/permission/access/MutateStateScope;
    .end local v8    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$removePermission$2":I
    .end local v9    # "permission":Lcom/android/server/permission/access/permission/Permission;
    :goto_70
    nop

    .line 297
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->persistence:Lcom/android/server/permission/access/AccessPersistence;
    invoke-static {v1}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPersistence$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPersistence;

    move-result-object v7

    invoke-virtual {v7, v6}, Lcom/android/server/permission/access/AccessPersistence;->write(Lcom/android/server/permission/access/AccessState;)V

    .line 298
    invoke-static {v1, v6}, Lcom/android/server/permission/access/AccessCheckingService;->access$setState$p(Lcom/android/server/permission/access/AccessCheckingService;Lcom/android/server/permission/access/AccessState;)V

    .line 299
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->policy:Lcom/android/server/permission/access/AccessPolicy;
    invoke-static {v1}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPolicy$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPolicy;

    move-result-object v7

    .line 2971
    .local v7, "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    const/4 v8, 0x0

    .line 299
    .local v8, "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    new-instance v9, Lcom/android/server/permission/access/GetStateScope;

    invoke-direct {v9, v6}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    invoke-virtual {v7, v9}, Lcom/android/server/permission/access/AccessPolicy;->onStateMutated(Lcom/android/server/permission/access/GetStateScope;)V

    .line 300
    .end local v7    # "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    .end local v8    # "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    nop

    .end local v2    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .end local v5    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v6    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    sget-object v2, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_8b
    .catchall {:try_start_29 .. :try_end_8b} :catchall_36

    .line 293
    monitor-exit v4

    .line 301
    nop

    .line 424
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v3    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    return-void

    .line 417
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v2    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .restart local v3    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .restart local v5    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .restart local v6    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v7, "$this$removePermission_u24lambda_u2437":Lcom/android/server/permission/access/MutateStateScope;
    .local v8, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$removePermission$2":I
    .restart local v9    # "permission":Lcom/android/server/permission/access/permission/Permission;
    :cond_8e
    :try_start_8e
    new-instance v10, Ljava/lang/SecurityException;

    .line 418
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Not allowed to modify non-dynamic permission "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 417
    invoke-direct {v10, v11}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v0    # "callingUid":I
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v3    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "permissionName":Ljava/lang/String;
    throw v10
    :try_end_a5
    .catchall {:try_start_8e .. :try_end_a5} :catchall_36

    .line 293
    .end local v2    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .end local v5    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v6    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v7    # "$this$removePermission_u24lambda_u2437":Lcom/android/server/permission/access/MutateStateScope;
    .end local v8    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$removePermission$2":I
    .end local v9    # "permission":Lcom/android/server/permission/access/permission/Permission;
    .restart local v0    # "callingUid":I
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v3    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "permissionName":Ljava/lang/String;
    :goto_a5
    monitor-exit v4

    throw v2

    .line 409
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v3    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :cond_a7
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Instant applications don\'t have access to this method"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 408
    :catchall_af
    move-exception v2

    .end local v0    # "callingUid":I
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "permissionName":Ljava/lang/String;
    :try_start_b0
    throw v2
    :try_end_b1
    .catchall {:try_start_b0 .. :try_end_b1} :catchall_b1

    .restart local v0    # "callingUid":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "permissionName":Ljava/lang/String;
    :catchall_b1
    move-exception v3

    invoke-static {v1, v2}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public resetRuntimePermissions(Lcom/android/server/pm/pkg/AndroidPackage;I)V
    .registers 14
    .param p1, "androidPackage"    # Lcom/android/server/pm/pkg/AndroidPackage;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 1884
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v1, 0x0

    .line 292
    .local v1, "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 293
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->stateLock:Ljava/lang/Object;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getStateLock$p(Lcom/android/server/permission/access/AccessCheckingService;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    const/4 v3, 0x0

    .line 294
    .local v3, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :try_start_a
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v4

    if-nez v4, :cond_1a

    const-string/jumbo v4, "state"

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    goto :goto_1a

    .line 293
    .end local v3    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :catchall_18
    move-exception v3

    goto :goto_5c

    .line 294
    .restart local v3    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_1a
    :goto_1a
    nop

    .line 295
    .local v4, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    invoke-virtual {v4}, Lcom/android/server/permission/access/AccessState;->toMutable()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v5

    .line 296
    .local v5, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    new-instance v6, Lcom/android/server/permission/access/MutateStateScope;

    invoke-direct {v6, v4, v5}, Lcom/android/server/permission/access/MutateStateScope;-><init>(Lcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/MutableAccessState;)V

    .local v6, "$this$resetRuntimePermissions_u24lambda_u24114":Lcom/android/server/permission/access/MutateStateScope;
    const/4 v7, 0x0

    .line 1885
    .local v7, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$resetRuntimePermissions$1":I
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    invoke-static {p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getPolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    move-result-object v8

    .line 2876
    .local v8, "$this$resetRuntimePermissions_u24lambda_u24114_u24lambda_u24112":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v9, 0x0

    .line 1885
    .local v9, "$i$a$-with-PermissionService$resetRuntimePermissions$1$1":I
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v6, v10, p2}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->resetRuntimePermissions(Lcom/android/server/permission/access/MutateStateScope;Ljava/lang/String;I)V

    .line 1886
    .end local v8    # "$this$resetRuntimePermissions_u24lambda_u24114_u24lambda_u24112":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v9    # "$i$a$-with-PermissionService$resetRuntimePermissions$1$1":I
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->devicePolicy:Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    invoke-static {p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getDevicePolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/DevicePermissionPolicy;

    move-result-object v8

    .line 2876
    .local v8, "$this$resetRuntimePermissions_u24lambda_u24114_u24lambda_u24113":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    const/4 v9, 0x0

    .line 1886
    .local v9, "$i$a$-with-PermissionService$resetRuntimePermissions$1$2":I
    invoke-interface {p1}, Lcom/android/server/pm/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v6, v10, p2}, Lcom/android/server/permission/access/permission/DevicePermissionPolicy;->resetRuntimePermissions(Lcom/android/server/permission/access/MutateStateScope;Ljava/lang/String;I)V

    .line 1887
    .end local v8    # "$this$resetRuntimePermissions_u24lambda_u24114_u24lambda_u24113":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    .end local v9    # "$i$a$-with-PermissionService$resetRuntimePermissions$1$2":I
    nop

    .line 296
    .end local v6    # "$this$resetRuntimePermissions_u24lambda_u24114":Lcom/android/server/permission/access/MutateStateScope;
    .end local v7    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$resetRuntimePermissions$1":I
    nop

    .line 297
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->persistence:Lcom/android/server/permission/access/AccessPersistence;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPersistence$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPersistence;

    move-result-object v6

    invoke-virtual {v6, v5}, Lcom/android/server/permission/access/AccessPersistence;->write(Lcom/android/server/permission/access/AccessState;)V

    .line 298
    invoke-static {v0, v5}, Lcom/android/server/permission/access/AccessCheckingService;->access$setState$p(Lcom/android/server/permission/access/AccessCheckingService;Lcom/android/server/permission/access/AccessState;)V

    .line 299
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->policy:Lcom/android/server/permission/access/AccessPolicy;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPolicy$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPolicy;

    move-result-object v6

    .line 3153
    .local v6, "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    const/4 v7, 0x0

    .line 299
    .local v7, "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    new-instance v8, Lcom/android/server/permission/access/GetStateScope;

    invoke-direct {v8, v5}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    invoke-virtual {v6, v8}, Lcom/android/server/permission/access/AccessPolicy;->onStateMutated(Lcom/android/server/permission/access/GetStateScope;)V

    .line 300
    .end local v6    # "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    .end local v7    # "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    nop

    .end local v3    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v4    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .end local v5    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    sget-object v3, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_59
    .catchall {:try_start_a .. :try_end_59} :catchall_18

    .line 293
    monitor-exit v2

    .line 301
    nop

    .line 1888
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v1    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    return-void

    .line 293
    .restart local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v1    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :goto_5c
    monitor-exit v2

    throw v3
.end method

.method public resetRuntimePermissionsForUser(I)V
    .registers 25
    .param p1, "userId"    # I

    .line 1891
    move-object/from16 v1, p0

    move/from16 v2, p1

    iget-object v0, v1, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v0, :cond_f

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_f
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v4

    move-object v5, v4

    .local v5, "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v6, 0x0

    .line 1892
    .local v6, "$i$a$-use-PermissionService$resetRuntimePermissionsForUser$1":I
    :try_start_15
    iget-object v0, v1, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    move-object v7, v0

    .local v7, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v8, 0x0

    .line 292
    .local v8, "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 293
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->stateLock:Ljava/lang/Object;
    invoke-static {v7}, Lcom/android/server/permission/access/AccessCheckingService;->access$getStateLock$p(Lcom/android/server/permission/access/AccessCheckingService;)Ljava/lang/Object;

    move-result-object v9

    monitor-enter v9
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_b3

    const/4 v0, 0x0

    .line 294
    .local v0, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :try_start_20
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v7}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v10

    if-nez v10, :cond_31

    const-string/jumbo v10, "state"

    invoke-static {v10}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v10, 0x0

    goto :goto_31

    .line 293
    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :catchall_2e
    move-exception v0

    goto/16 :goto_b6

    .line 294
    .restart local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_31
    :goto_31
    nop

    .line 295
    .local v10, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    invoke-virtual {v10}, Lcom/android/server/permission/access/AccessState;->toMutable()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v11

    .line 296
    .local v11, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    new-instance v12, Lcom/android/server/permission/access/MutateStateScope;

    invoke-direct {v12, v10, v11}, Lcom/android/server/permission/access/MutateStateScope;-><init>(Lcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/MutableAccessState;)V

    .local v12, "$this$resetRuntimePermissionsForUser_u24lambda_u24119_u24lambda_u24118":Lcom/android/server/permission/access/MutateStateScope;
    const/4 v13, 0x0

    .line 1893
    .local v13, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$resetRuntimePermissionsForUser$1$1":I
    invoke-interface {v5}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v14

    .local v14, "$this$forEach$iv":Ljava/util/Map;
    const/4 v15, 0x0

    .line 3161
    .local v15, "$i$f$forEach":I
    invoke-interface {v14}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_49
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_8b

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/util/Map$Entry;

    .local v17, "element$iv":Ljava/util/Map$Entry;
    const/16 v18, 0x0

    .line 1893
    .local v18, "$i$a$-forEach-PermissionService$resetRuntimePermissionsForUser$1$1$1":I
    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/android/server/pm/pkg/PackageState;

    .line 1894
    .local v19, "packageState":Lcom/android/server/pm/pkg/PackageState;
    invoke-interface/range {v19 .. v19}, Lcom/android/server/pm/pkg/PackageState;->isApex()Z

    move-result v20

    if-eqz v20, :cond_66

    .line 1895
    move/from16 v22, v0

    goto :goto_86

    .line 1897
    :cond_66
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    invoke-static/range {p0 .. p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getPolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    move-result-object v20

    move-object/from16 v21, v20

    .line 2876
    .local v21, "$this$resetRuntimePermissionsForUser_u24lambda_u24119_u24lambda_u24118_u24lambda_u24117_u24lambda_u24115":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/16 v20, 0x0

    .line 1897
    .local v20, "$i$a$-with-PermissionService$resetRuntimePermissionsForUser$1$1$1$1":I
    invoke-interface/range {v19 .. v19}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v3

    move/from16 v22, v0

    move-object/from16 v0, v21

    .end local v21    # "$this$resetRuntimePermissionsForUser_u24lambda_u24119_u24lambda_u24118_u24lambda_u24117_u24lambda_u24115":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .local v0, "$this$resetRuntimePermissionsForUser_u24lambda_u24119_u24lambda_u24118_u24lambda_u24117_u24lambda_u24115":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .local v22, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    invoke-virtual {v0, v12, v3, v2}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->resetRuntimePermissions(Lcom/android/server/permission/access/MutateStateScope;Ljava/lang/String;I)V

    .line 1898
    .end local v0    # "$this$resetRuntimePermissionsForUser_u24lambda_u24119_u24lambda_u24118_u24lambda_u24117_u24lambda_u24115":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    .end local v20    # "$i$a$-with-PermissionService$resetRuntimePermissionsForUser$1$1$1$1":I
    # getter for: Lcom/android/server/permission/access/permission/PermissionService;->devicePolicy:Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    invoke-static/range {p0 .. p0}, Lcom/android/server/permission/access/permission/PermissionService;->access$getDevicePolicy$p(Lcom/android/server/permission/access/permission/PermissionService;)Lcom/android/server/permission/access/permission/DevicePermissionPolicy;

    move-result-object v0

    .line 2876
    .local v0, "$this$resetRuntimePermissionsForUser_u24lambda_u24119_u24lambda_u24118_u24lambda_u24117_u24lambda_u24116":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    const/4 v3, 0x0

    .line 1898
    .local v3, "$i$a$-with-PermissionService$resetRuntimePermissionsForUser$1$1$1$2":I
    invoke-interface/range {v19 .. v19}, Lcom/android/server/pm/pkg/PackageState;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v12, v1, v2}, Lcom/android/server/permission/access/permission/DevicePermissionPolicy;->resetRuntimePermissions(Lcom/android/server/permission/access/MutateStateScope;Ljava/lang/String;I)V

    .line 1899
    .end local v0    # "$this$resetRuntimePermissionsForUser_u24lambda_u24119_u24lambda_u24118_u24lambda_u24117_u24lambda_u24116":Lcom/android/server/permission/access/permission/DevicePermissionPolicy;
    .end local v3    # "$i$a$-with-PermissionService$resetRuntimePermissionsForUser$1$1$1$2":I
    nop

    .line 3161
    .end local v18    # "$i$a$-forEach-PermissionService$resetRuntimePermissionsForUser$1$1$1":I
    .end local v19    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    :goto_86
    move-object/from16 v1, p0

    move/from16 v0, v22

    .end local v17    # "element$iv":Ljava/util/Map$Entry;
    goto :goto_49

    .line 3162
    .end local v22    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .local v0, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_8b
    move/from16 v22, v0

    .line 1900
    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v14    # "$this$forEach$iv":Ljava/util/Map;
    .end local v15    # "$i$f$forEach":I
    .restart local v22    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    nop

    .line 296
    .end local v12    # "$this$resetRuntimePermissionsForUser_u24lambda_u24119_u24lambda_u24118":Lcom/android/server/permission/access/MutateStateScope;
    .end local v13    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$resetRuntimePermissionsForUser$1$1":I
    nop

    .line 297
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->persistence:Lcom/android/server/permission/access/AccessPersistence;
    invoke-static {v7}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPersistence$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPersistence;

    move-result-object v0

    invoke-virtual {v0, v11}, Lcom/android/server/permission/access/AccessPersistence;->write(Lcom/android/server/permission/access/AccessState;)V

    .line 298
    invoke-static {v7, v11}, Lcom/android/server/permission/access/AccessCheckingService;->access$setState$p(Lcom/android/server/permission/access/AccessCheckingService;Lcom/android/server/permission/access/AccessState;)V

    .line 299
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->policy:Lcom/android/server/permission/access/AccessPolicy;
    invoke-static {v7}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPolicy$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPolicy;

    move-result-object v0

    .line 3166
    .local v0, "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    const/4 v1, 0x0

    .line 299
    .local v1, "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    new-instance v3, Lcom/android/server/permission/access/GetStateScope;

    invoke-direct {v3, v11}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    invoke-virtual {v0, v3}, Lcom/android/server/permission/access/AccessPolicy;->onStateMutated(Lcom/android/server/permission/access/GetStateScope;)V

    .line 300
    .end local v0    # "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    .end local v1    # "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    nop

    .end local v10    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .end local v11    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v22    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_a9
    .catchall {:try_start_20 .. :try_end_a9} :catchall_2e

    .line 293
    :try_start_a9
    monitor-exit v9

    .line 301
    nop

    .line 1901
    .end local v7    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v8    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .end local v5    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v6    # "$i$a$-use-PermissionService$resetRuntimePermissionsForUser$1":I
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_ae
    .catchall {:try_start_a9 .. :try_end_ae} :catchall_b3

    .line 1891
    const/4 v0, 0x0

    invoke-static {v4, v0}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 1902
    return-void

    .line 1891
    :catchall_b3
    move-exception v0

    move-object v1, v0

    goto :goto_b8

    .line 293
    .restart local v5    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .restart local v6    # "$i$a$-use-PermissionService$resetRuntimePermissionsForUser$1":I
    .restart local v7    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v8    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :goto_b6
    :try_start_b6
    monitor-exit v9

    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "userId":I
    throw v0
    :try_end_b8
    .catchall {:try_start_b6 .. :try_end_b8} :catchall_b3

    .line 1891
    .end local v5    # "snapshot":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v6    # "$i$a$-use-PermissionService$resetRuntimePermissionsForUser$1":I
    .end local v7    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v8    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "userId":I
    :goto_b8
    nop

    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "userId":I
    :try_start_b9
    throw v1
    :try_end_ba
    .catchall {:try_start_b9 .. :try_end_ba} :catchall_ba

    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "userId":I
    :catchall_ba
    move-exception v0

    move-object v3, v0

    invoke-static {v4, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public restoreDelayedRuntimePermissions(Ljava/lang/String;I)V
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 2012
    if-eqz p1, :cond_3c

    .line 2013
    const-string/jumbo v0, "userId"

    invoke-static {p2, v0}, Lcom/android/internal/util/Preconditions;->checkArgumentNonnegative(ILjava/lang/String;)I

    .line 2015
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->isDelayedPermissionBackupFinished:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    const/4 v1, 0x0

    .line 2016
    .local v1, "$i$a$-synchronized-PermissionService$restoreDelayedRuntimePermissions$2":I
    :try_start_c
    iget-object v2, p0, Lcom/android/server/permission/access/permission/PermissionService;->isDelayedPermissionBackupFinished:Landroid/util/SparseBooleanArray;

    const/4 v3, 0x0

    invoke-virtual {v2, p2, v3}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v2
    :try_end_13
    .catchall {:try_start_c .. :try_end_13} :catchall_39

    if-eqz v2, :cond_18

    .line 2017
    nop

    .end local v1    # "$i$a$-synchronized-PermissionService$restoreDelayedRuntimePermissions$2":I
    monitor-exit v0

    return-void

    .line 2019
    .restart local v1    # "$i$a$-synchronized-PermissionService$restoreDelayedRuntimePermissions$2":I
    :cond_18
    nop

    .end local v1    # "$i$a$-synchronized-PermissionService$restoreDelayedRuntimePermissions$2":I
    :try_start_19
    sget-object v1, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_1b
    .catchall {:try_start_19 .. :try_end_1b} :catchall_39

    .line 2015
    monitor-exit v0

    .line 2020
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->permissionControllerManager:Landroid/permission/PermissionControllerManager;

    if-nez v0, :cond_27

    const-string/jumbo v0, "permissionControllerManager"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2021
    :cond_27
    nop

    .line 2022
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 2023
    invoke-static {}, Lcom/android/server/PermissionThread;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 2020
    new-instance v3, Lcom/android/server/permission/access/permission/PermissionService$restoreDelayedRuntimePermissions$3;

    invoke-direct {v3, p0, p2}, Lcom/android/server/permission/access/permission/PermissionService$restoreDelayedRuntimePermissions$3;-><init>(Lcom/android/server/permission/access/permission/PermissionService;I)V

    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/permission/PermissionControllerManager;->applyStagedRuntimePermissionBackup(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 2032
    return-void

    .line 2015
    :catchall_39
    move-exception v1

    monitor-exit v0

    throw v1

    .line 2876
    :cond_3c
    const/4 v0, 0x0

    .line 2012
    .local v0, "$i$a$-requireNotNull-PermissionService$restoreDelayedRuntimePermissions$1":I
    const-string/jumbo v0, "packageName"

    .end local v0    # "$i$a$-requireNotNull-PermissionService$restoreDelayedRuntimePermissions$1":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public restoreRuntimePermissions([BI)V
    .registers 7
    .param p1, "backup"    # [B
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 1999
    if-eqz p1, :cond_2e

    .line 2000
    const-string/jumbo v0, "userId"

    invoke-static {p2, v0}, Lcom/android/internal/util/Preconditions;->checkArgumentNonnegative(ILjava/lang/String;)I

    .line 2002
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->isDelayedPermissionBackupFinished:Landroid/util/SparseBooleanArray;

    monitor-enter v0

    const/4 v1, 0x0

    .line 2003
    .local v1, "$i$a$-synchronized-PermissionService$restoreRuntimePermissions$2":I
    :try_start_c
    iget-object v2, p0, Lcom/android/server/permission/access/permission/PermissionService;->isDelayedPermissionBackupFinished:Landroid/util/SparseBooleanArray;

    .local v2, "$this$minusAssign$iv":Landroid/util/SparseBooleanArray;
    const/4 v3, 0x0

    .line 65
    .local v3, "$i$f$minusAssign":I
    invoke-virtual {v2, p2}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 66
    nop

    .line 2004
    .end local v2    # "$this$minusAssign$iv":Landroid/util/SparseBooleanArray;
    .end local v3    # "$i$f$minusAssign":I
    nop

    .end local v1    # "$i$a$-synchronized-PermissionService$restoreRuntimePermissions$2":I
    sget-object v1, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_2b

    .line 2002
    monitor-exit v0

    .line 2005
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->permissionControllerManager:Landroid/permission/PermissionControllerManager;

    if-nez v0, :cond_22

    const-string/jumbo v0, "permissionControllerManager"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2006
    :cond_22
    nop

    .line 2007
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 2005
    invoke-virtual {v0, p1, v1}, Landroid/permission/PermissionControllerManager;->stageAndApplyRuntimePermissionsBackup([BLandroid/os/UserHandle;)V

    .line 2009
    return-void

    .line 2002
    :catchall_2b
    move-exception v1

    monitor-exit v0

    throw v1

    .line 2876
    :cond_2e
    const/4 v0, 0x0

    .line 1999
    .local v0, "$i$a$-requireNotNull-PermissionService$restoreRuntimePermissions$1":I
    const-string v0, "backup"

    .end local v0    # "$i$a$-requireNotNull-PermissionService$restoreRuntimePermissions$1":I
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public revokePostNotificationPermissionWithoutKillForTest(Ljava/lang/String;I)V
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 716
    nop

    .line 717
    nop

    .line 718
    nop

    .line 719
    nop

    .line 720
    nop

    .line 721
    nop

    .line 722
    nop

    .line 716
    const/16 v8, 0x40

    const/4 v9, 0x0

    const-string v3, "android.permission.POST_NOTIFICATIONS"

    const-string v4, "default:0"

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-static/range {v0 .. v9}, Lcom/android/server/permission/access/permission/PermissionService;->setRuntimePermissionGranted$default(Lcom/android/server/permission/access/permission/PermissionService;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZLjava/lang/String;ILjava/lang/Object;)V

    .line 724
    return-void
.end method

.method public revokeRuntimePermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 18
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "deviceId"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p4, "userId"    # I
    .param p5, "reason"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 687
    move-object v10, p2

    const-string v0, "com.google.android.dialer"

    move-object v11, p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 688
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 689
    const-string v0, "android.permission.ACCESS_BACKGROUND_LOCATION"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 690
    :cond_1a
    nop

    .line 691
    nop

    .line 692
    nop

    .line 693
    nop

    .line 694
    nop

    .line 695
    nop

    .line 696
    nop

    .line 697
    nop

    .line 690
    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p4

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/android/server/permission/access/permission/PermissionService;->setRuntimePermissionGranted(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V

    goto :goto_48

    .line 700
    :cond_30
    nop

    .line 701
    nop

    .line 702
    nop

    .line 703
    nop

    .line 704
    nop

    .line 705
    nop

    .line 700
    nop

    .line 706
    nop

    .line 700
    const/16 v8, 0x20

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p4

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v7, p5

    invoke-static/range {v0 .. v9}, Lcom/android/server/permission/access/permission/PermissionService;->setRuntimePermissionGranted$default(Lcom/android/server/permission/access/permission/PermissionService;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZZLjava/lang/String;ILjava/lang/Object;)V

    .line 710
    :goto_48
    return-void
.end method

.method public setDefaultPermissionGrantFingerprint(Ljava/lang/String;I)V
    .registers 15
    .param p1, "fingerprint"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 2305
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v1, 0x0

    .line 292
    .local v1, "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 293
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->stateLock:Ljava/lang/Object;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getStateLock$p(Lcom/android/server/permission/access/AccessCheckingService;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    const/4 v3, 0x0

    .line 294
    .local v3, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :try_start_a
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v4

    const/4 v5, 0x0

    if-nez v4, :cond_1b

    const-string/jumbo v4, "state"

    invoke-static {v4}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v5

    goto :goto_1b

    .line 293
    .end local v3    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :catchall_19
    move-exception v3

    goto :goto_55

    .line 294
    .restart local v3    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_1b
    :goto_1b
    nop

    .line 295
    .local v4, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    invoke-virtual {v4}, Lcom/android/server/permission/access/AccessState;->toMutable()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v6

    .line 296
    .local v6, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    new-instance v7, Lcom/android/server/permission/access/MutateStateScope;

    invoke-direct {v7, v4, v6}, Lcom/android/server/permission/access/MutateStateScope;-><init>(Lcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/MutableAccessState;)V

    .local v7, "$this$setDefaultPermissionGrantFingerprint_u24lambda_u24184":Lcom/android/server/permission/access/MutateStateScope;
    const/4 v8, 0x0

    .line 2306
    .local v8, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$setDefaultPermissionGrantFingerprint$1":I
    invoke-virtual {v7}, Lcom/android/server/permission/access/MutateStateScope;->getNewState()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x2

    invoke-static {v9, p2, v10, v11, v5}, Lcom/android/server/permission/access/MutableAccessState;->mutateUserState$default(Lcom/android/server/permission/access/MutableAccessState;IIILjava/lang/Object;)Lcom/android/server/permission/access/MutableUserState;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v5, p1}, Lcom/android/server/permission/access/MutableUserState;->setDefaultPermissionGrantFingerprintPublic(Ljava/lang/String;)V

    .line 2307
    nop

    .line 296
    .end local v7    # "$this$setDefaultPermissionGrantFingerprint_u24lambda_u24184":Lcom/android/server/permission/access/MutateStateScope;
    .end local v8    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$setDefaultPermissionGrantFingerprint$1":I
    nop

    .line 297
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->persistence:Lcom/android/server/permission/access/AccessPersistence;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPersistence$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPersistence;

    move-result-object v5

    invoke-virtual {v5, v6}, Lcom/android/server/permission/access/AccessPersistence;->write(Lcom/android/server/permission/access/AccessState;)V

    .line 298
    invoke-static {v0, v6}, Lcom/android/server/permission/access/AccessCheckingService;->access$setState$p(Lcom/android/server/permission/access/AccessCheckingService;Lcom/android/server/permission/access/AccessState;)V

    .line 299
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->policy:Lcom/android/server/permission/access/AccessPolicy;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPolicy$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPolicy;

    move-result-object v5

    .line 3360
    .local v5, "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    const/4 v7, 0x0

    .line 299
    .local v7, "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    new-instance v8, Lcom/android/server/permission/access/GetStateScope;

    invoke-direct {v8, v6}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    invoke-virtual {v5, v8}, Lcom/android/server/permission/access/AccessPolicy;->onStateMutated(Lcom/android/server/permission/access/GetStateScope;)V

    .line 300
    .end local v5    # "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    .end local v7    # "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    nop

    .end local v3    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v4    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .end local v6    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    sget-object v3, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_52
    .catchall {:try_start_a .. :try_end_52} :catchall_19

    .line 293
    monitor-exit v2

    .line 301
    nop

    .line 2308
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v1    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    return-void

    .line 293
    .restart local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v1    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :goto_55
    monitor-exit v2

    throw v3
.end method

.method public shouldShowRequestPermissionRationale(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 25
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "deviceId"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p4, "userId"    # I

    .line 1217
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move/from16 v12, p4

    iget-object v0, v10, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    const/4 v13, 0x0

    if-nez v0, :cond_12

    const-string/jumbo v0, "userManagerInternal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v13

    :cond_12
    invoke-virtual {v0, v12}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    const/4 v14, 0x0

    if-nez v0, :cond_31

    .line 1218
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "shouldShowRequestPermissionRationale: Unknown user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1219
    return v14

    .line 1222
    :cond_31
    nop

    .line 1223
    nop

    .line 1224
    nop

    .line 1225
    nop

    .line 1226
    nop

    .line 1222
    const/4 v15, 0x1

    const-string/jumbo v0, "shouldShowRequestPermissionRationale"

    invoke-direct {v10, v12, v15, v14, v0}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfCrossUserPermission(IZZLjava/lang/String;)V

    .line 1229
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v9

    .line 1231
    .local v9, "callingUid":I
    iget-object v0, v10, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v0, :cond_4c

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v13

    :cond_4c
    invoke-direct {v10, v0, v9, v12}, Lcom/android/server/permission/access/permission/PermissionService;->withFilteredSnapshot(Lcom/android/server/pm/PackageManagerLocal;II)Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v1

    move-object v0, v1

    .local v0, "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    const/4 v2, 0x0

    .line 1232
    .local v2, "$i$a$-use-PermissionService$shouldShowRequestPermissionRationale$packageState$1":I
    :try_start_52
    invoke-interface {v0, v11}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->getPackageState(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageState;

    move-result-object v3
    :try_end_56
    .catchall {:try_start_52 .. :try_end_56} :catchall_102

    .line 1231
    .end local v0    # "it":Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;
    .end local v2    # "$i$a$-use-PermissionService$shouldShowRequestPermissionRationale$packageState$1":I
    invoke-static {v1, v13}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    if-nez v3, :cond_5c

    .line 1233
    return v14

    .line 1231
    :cond_5c
    nop

    .line 1230
    nop

    .line 1234
    .local v3, "packageState":Lcom/android/server/pm/pkg/PackageState;
    invoke-interface {v3}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v8

    .line 1235
    .local v8, "appId":I
    invoke-static {v9}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    if-eq v0, v8, :cond_69

    .line 1236
    return v14

    .line 1239
    :cond_69
    const/4 v0, 0x0

    .line 1240
    .local v0, "flags":I
    iget-object v7, v10, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v7, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/16 v16, 0x0

    .line 286
    .local v16, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v2, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v7}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v1

    if-nez v1, :cond_7e

    const-string/jumbo v1, "state"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v13

    :cond_7e
    invoke-direct {v2, v1}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v2, "$this$shouldShowRequestPermissionRationale_u24lambda_u2480":Lcom/android/server/permission/access/GetStateScope;
    const/16 v17, 0x0

    .line 1241
    .local v17, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$shouldShowRequestPermissionRationale$1":I
    move-object/from16 v1, p0

    move/from16 v4, p4

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/android/server/permission/access/permission/PermissionService;->isPermissionGranted(Lcom/android/server/permission/access/GetStateScope;Lcom/android/server/pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_92

    .line 1242
    return v14

    .line 1245
    :cond_92
    move-object/from16 v4, p0

    move-object v5, v2

    move v6, v8

    move-object v1, v7

    .end local v7    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .local v1, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    move/from16 v7, p4

    move/from16 v18, v8

    .end local v8    # "appId":I
    .local v18, "appId":I
    move-object/from16 v8, p2

    move/from16 v19, v9

    .end local v9    # "callingUid":I
    .local v19, "callingUid":I
    move-object/from16 v9, p3

    invoke-direct/range {v4 .. v9}, Lcom/android/server/permission/access/permission/PermissionService;->getPermissionFlagsWithPolicy(Lcom/android/server/permission/access/GetStateScope;IILjava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 1246
    .end local v0    # "flags":I
    .local v4, "flags":I
    nop

    .line 287
    .end local v2    # "$this$shouldShowRequestPermissionRationale_u24lambda_u2480":Lcom/android/server/permission/access/GetStateScope;
    .end local v17    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$shouldShowRequestPermissionRationale$1":I
    nop

    .line 1247
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v16    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    const v0, 0x401c0

    invoke-static {v4, v0}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasAnyBit(II)Z

    move-result v0

    if-eqz v0, :cond_b1

    .line 1248
    return v14

    .line 1251
    :cond_b1
    const-string v0, "android.permission.ACCESS_BACKGROUND_LOCATION"

    move-object/from16 v2, p2

    invoke-static {v2, v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    nop

    if-eqz v0, :cond_fb

    const-class v0, Landroid/os/Binder;

    .line 1253
    move-object v1, v0

    .local v1, "$this$withClearedCallingIdentity$iv":Ljava/lang/Class;
    const/4 v5, 0x0

    .line 23
    .local v5, "$i$f$withClearedCallingIdentity":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v6

    .line 24
    .local v6, "token$iv":J
    nop

    .line 25
    const/4 v8, 0x0

    .line 1254
    .local v8, "$i$a$-withClearedCallingIdentity-PermissionService$shouldShowRequestPermissionRationale$isBackgroundRationaleChangeEnabled$1":I
    nop

    .line 1255
    :try_start_c7
    iget-object v0, v10, Lcom/android/server/permission/access/permission/PermissionService;->platformCompat:Lcom/android/internal/compat/IPlatformCompat;

    if-nez v0, :cond_d6

    const-string/jumbo v0, "platformCompat"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_d7

    .line 27
    .end local v8    # "$i$a$-withClearedCallingIdentity-PermissionService$shouldShowRequestPermissionRationale$isBackgroundRationaleChangeEnabled$1":I
    :catchall_d2
    move-exception v0

    goto :goto_f7

    .line 1260
    .restart local v8    # "$i$a$-withClearedCallingIdentity-PermissionService$shouldShowRequestPermissionRationale$isBackgroundRationaleChangeEnabled$1":I
    :catch_d4
    move-exception v0

    goto :goto_e0

    .line 1255
    :cond_d6
    move-object v13, v0

    .line 1256
    :goto_d7
    sget-wide v14, Lcom/android/server/permission/access/permission/PermissionService;->BACKGROUND_RATIONALE_CHANGE_ID:J

    .line 1257
    nop

    .line 1258
    nop

    .line 1255
    invoke-interface {v13, v14, v15, v11, v12}, Lcom/android/internal/compat/IPlatformCompat;->isChangeEnabledByPackageName(JLjava/lang/String;I)Z

    move-result v14
    :try_end_df
    .catch Landroid/os/RemoteException; {:try_start_c7 .. :try_end_df} :catch_d4
    .catchall {:try_start_c7 .. :try_end_df} :catchall_d2

    goto :goto_eb

    .line 1260
    :goto_e0
    nop

    .line 1262
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_e1
    sget-object v13, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    .line 1263
    const-string/jumbo v14, "shouldShowRequestPermissionRationale: Unable to check if compatibility change is enabled"

    .line 1265
    nop

    .line 1261
    invoke-static {v13, v14, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_ea
    .catchall {:try_start_e1 .. :try_end_ea} :catchall_d2

    .line 1267
    const/4 v14, 0x0

    .line 1254
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_eb
    nop

    .line 25
    .end local v8    # "$i$a$-withClearedCallingIdentity-PermissionService$shouldShowRequestPermissionRationale$isBackgroundRationaleChangeEnabled$1":I
    nop

    .line 27
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 25
    nop

    .line 1253
    .end local v1    # "$this$withClearedCallingIdentity$iv":Ljava/lang/Class;
    .end local v5    # "$i$f$withClearedCallingIdentity":I
    .end local v6    # "token$iv":J
    nop

    .line 1252
    move v0, v14

    .line 1270
    .local v0, "isBackgroundRationaleChangeEnabled":Z
    if-eqz v0, :cond_fb

    .line 1271
    const/4 v1, 0x1

    return v1

    .line 27
    .end local v0    # "isBackgroundRationaleChangeEnabled":Z
    .restart local v1    # "$this$withClearedCallingIdentity$iv":Ljava/lang/Class;
    .restart local v5    # "$i$f$withClearedCallingIdentity":I
    .restart local v6    # "token$iv":J
    :goto_f7
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v0

    .line 1275
    .end local v1    # "$this$withClearedCallingIdentity$iv":Ljava/lang/Class;
    .end local v5    # "$i$f$withClearedCallingIdentity":I
    .end local v6    # "token$iv":J
    :cond_fb
    const/16 v0, 0x20

    invoke-static {v4, v0}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v0

    return v0

    .line 1231
    .end local v3    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v4    # "flags":I
    .end local v18    # "appId":I
    .end local v19    # "callingUid":I
    .restart local v9    # "callingUid":I
    :catchall_102
    move-exception v0

    move-object/from16 v2, p2

    move/from16 v19, v9

    move-object v3, v0

    .end local v9    # "callingUid":I
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "permissionName":Ljava/lang/String;
    .end local p3    # "deviceId":Ljava/lang/String;
    .end local p4    # "userId":I
    :try_start_108
    throw v3
    :try_end_109
    .catchall {:try_start_108 .. :try_end_109} :catchall_109

    .restart local v19    # "callingUid":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "permissionName":Ljava/lang/String;
    .restart local p3    # "deviceId":Ljava/lang/String;
    .restart local p4    # "userId":I
    :catchall_109
    move-exception v0

    move-object v4, v0

    invoke-static {v1, v3}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v4
.end method

.method public updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IIZLjava/lang/String;I)V
    .registers 37
    .param p1, "packageName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2, "permissionName"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3, "flagMask"    # I
    .param p4, "flagValues"    # I
    .param p5, "enforceAdjustPolicyPermission"    # Z
    .param p6, "deviceId"    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p7, "userId"    # I

    .line 1287
    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move-object/from16 v13, p2

    move/from16 v12, p7

    const/4 v0, 0x1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v10

    .line 1288
    .local v10, "callingUid":I
    nop

    .line 1289
    nop

    .line 1316
    iget-object v1, v14, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    if-nez v1, :cond_1a

    const-string/jumbo v1, "userManagerInternal"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_1a
    invoke-virtual {v1, v12}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v1

    if-nez v1, :cond_38

    .line 1317
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updatePermissionFlags: Unknown user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1318
    return-void

    .line 1321
    :cond_38
    nop

    .line 1322
    nop

    .line 1323
    nop

    .line 1324
    nop

    .line 1325
    const-string/jumbo v1, "updatePermissionFlags"

    .line 1321
    invoke-direct {v14, v12, v0, v0, v1}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfCrossUserPermission(IZZLjava/lang/String;)V

    .line 1327
    nop

    .line 1328
    const-string/jumbo v1, "updatePermissionFlags"

    .line 1329
    const-string v3, "android.permission.GRANT_RUNTIME_PERMISSIONS"

    .line 1330
    const-string v4, "android.permission.REVOKE_RUNTIME_PERMISSIONS"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 1329
    nop

    .line 1327
    invoke-direct {v14, v1, v3}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfAnyPermission(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1337
    invoke-direct {v14, v10}, Lcom/android/server/permission/access/permission/PermissionService;->isRootOrSystemUid(I)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_94

    .line 1338
    const/4 v1, 0x4

    move/from16 v9, p3

    invoke-static {v9, v1}, Lcom/android/server/permission/access/util/IntExtensionsKt;->hasBits(II)Z

    move-result v1

    if-eqz v1, :cond_96

    .line 1339
    if-eqz p5, :cond_6e

    .line 1340
    iget-object v1, v14, Lcom/android/server/permission/access/permission/PermissionService;->context:Landroid/content/Context;

    .line 1341
    const-string v4, "android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY"

    .line 1342
    const-string v5, "Need android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY to change policy flags"

    .line 1340
    invoke-virtual {v1, v4, v5}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_96

    .line 1346
    :cond_6e
    iget-object v1, v14, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v1, :cond_79

    const-string/jumbo v1, "packageManagerInternal"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_79
    invoke-virtual {v1, v10}, Landroid/content/pm/PackageManagerInternal;->getUidTargetSdkVersion(I)I

    move-result v1

    .line 1347
    .local v1, "targetSdkVersion":I
    const/16 v4, 0x1d

    if-ge v1, v4, :cond_83

    move v4, v0

    goto :goto_84

    :cond_83
    move v4, v3

    :goto_84
    if-eqz v4, :cond_87

    goto :goto_96

    :cond_87
    const/4 v0, 0x0

    .line 1348
    .local v0, "$i$a$-require-PermissionService$updatePermissionFlags$1":I
    const-string v0, "android.permission.ADJUST_RUNTIME_PERMISSIONS_POLICY needs to be checked for packages targeting 29 or later when changing policy flags"

    .line 1347
    .end local v0    # "$i$a$-require-PermissionService$updatePermissionFlags$1":I
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1337
    .end local v1    # "targetSdkVersion":I
    :cond_94
    move/from16 v9, p3

    .line 1361
    :cond_96
    :goto_96
    iget-object v1, v14, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v1, :cond_a1

    const-string/jumbo v1, "packageManagerInternal"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_a1
    invoke-virtual {v1, v15}, Landroid/content/pm/PackageManagerInternal;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v16

    .line 1362
    .local v16, "packageState":Lcom/android/server/pm/pkg/PackageStateInternal;
    if-eqz v16, :cond_ac

    invoke-interface/range {v16 .. v16}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v1

    goto :goto_ad

    :cond_ac
    const/4 v1, 0x0

    :goto_ad
    move-object/from16 v17, v1

    .line 1366
    .local v17, "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    nop

    .line 1367
    if-eqz v17, :cond_1ac

    .line 1368
    iget-object v1, v14, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v1, :cond_bd

    const-string/jumbo v1, "packageManagerInternal"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_bd
    invoke-virtual {v1, v15, v10, v12, v3}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;IIZ)Z

    move-result v1

    if-eqz v1, :cond_c7

    move/from16 v28, v10

    goto/16 :goto_1ae

    .line 1377
    :cond_c7
    invoke-direct {v14, v10}, Lcom/android/server/permission/access/permission/PermissionService;->isRootOrSystemUid(I)Z

    move-result v18

    .line 1380
    .local v18, "canUpdateSystemFlags":Z
    invoke-interface/range {v17 .. v17}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d7

    .line 1382
    move v11, v0

    goto :goto_119

    .line 1386
    :cond_d7
    iget-object v1, v14, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v1, :cond_e2

    const-string/jumbo v1, "packageManagerInternal"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_e2
    invoke-virtual {v1, v15, v12}, Landroid/content/pm/PackageManagerInternal;->getSharedUserPackagesForPackage(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 1385
    nop

    .line 1387
    .local v1, "sharedUserPackageNames":[Ljava/lang/String;
    move-object v4, v1

    .local v4, "$this$any$iv":[Ljava/lang/Object;
    const/4 v5, 0x0

    .line 3069
    .local v5, "$i$f$any":I
    array-length v6, v4

    move v7, v3

    :goto_eb
    if-ge v7, v6, :cond_118

    aget-object v8, v4, v7

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v11, v8

    .local v11, "sharedUserPackageName":Ljava/lang/String;
    const/16 v19, 0x0

    .line 1388
    .local v19, "$i$a$-any-PermissionService$updatePermissionFlags$isPermissionRequested$1":I
    iget-object v2, v14, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    if-nez v2, :cond_fd

    const-string/jumbo v2, "packageManagerInternal"

    invoke-static {v2}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_fd
    invoke-virtual {v2, v11}, Landroid/content/pm/PackageManagerInternal;->getPackage(Ljava/lang/String;)Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v2

    .line 1389
    .local v2, "sharedUserPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    if-eqz v2, :cond_10f

    .line 1390
    invoke-interface {v2}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10f

    move v3, v0

    goto :goto_110

    :cond_10f
    const/4 v3, 0x0

    .line 1389
    :goto_110
    nop

    .line 3069
    .end local v2    # "sharedUserPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v11    # "sharedUserPackageName":Ljava/lang/String;
    .end local v19    # "$i$a$-any-PermissionService$updatePermissionFlags$isPermissionRequested$1":I
    if-eqz v3, :cond_115

    move v11, v0

    goto :goto_119

    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_115
    add-int/2addr v7, v0

    const/4 v3, 0x0

    goto :goto_eb

    .line 3070
    :cond_118
    const/4 v11, 0x0

    .line 1380
    .end local v1    # "sharedUserPackageNames":[Ljava/lang/String;
    .end local v4    # "$this$any$iv":[Ljava/lang/Object;
    .end local v5    # "$i$f$any":I
    :goto_119
    nop

    .line 1379
    nop

    .line 1394
    .local v11, "isPermissionRequested":Z
    invoke-interface/range {v16 .. v16}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v19

    .line 1395
    .local v19, "appId":I
    iget-object v8, v14, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v8, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/16 v21, 0x0

    .line 292
    .local v21, "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 293
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->stateLock:Ljava/lang/Object;
    invoke-static {v8}, Lcom/android/server/permission/access/AccessCheckingService;->access$getStateLock$p(Lcom/android/server/permission/access/AccessCheckingService;)Ljava/lang/Object;

    move-result-object v22

    monitor-enter v22

    const/4 v0, 0x0

    .line 294
    .local v0, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :try_start_12a
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v8}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v1
    :try_end_12e
    .catchall {:try_start_12a .. :try_end_12e} :catchall_1a6

    if-nez v1, :cond_13e

    :try_start_130
    const-string/jumbo v1, "state"

    invoke-static {v1}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    :try_end_136
    .catchall {:try_start_130 .. :try_end_136} :catchall_138

    const/4 v2, 0x0

    goto :goto_13f

    .line 293
    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :catchall_138
    move-exception v0

    move-object v1, v8

    move/from16 v28, v10

    goto/16 :goto_1aa

    .line 294
    .restart local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_13e
    move-object v2, v1

    :goto_13f
    move-object v7, v2

    .line 295
    .local v7, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    :try_start_140
    invoke-virtual {v7}, Lcom/android/server/permission/access/AccessState;->toMutable()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v1

    move-object v6, v1

    .line 296
    .local v6, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    new-instance v2, Lcom/android/server/permission/access/MutateStateScope;

    invoke-direct {v2, v7, v6}, Lcom/android/server/permission/access/MutateStateScope;-><init>(Lcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/MutableAccessState;)V

    .local v2, "$this$updatePermissionFlags_u24lambda_u2484":Lcom/android/server/permission/access/MutateStateScope;
    const/16 v20, 0x0

    .line 1396
    .local v20, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$updatePermissionFlags$2":I
    nop

    .line 1397
    nop

    .line 1398
    nop

    .line 1399
    nop

    .line 1400
    nop

    .line 1401
    nop

    .line 1402
    nop

    .line 1403
    nop

    .line 1404
    nop

    .line 1405
    nop

    .line 1406
    const-string/jumbo v23, "updatePermissionFlags"
    :try_end_159
    .catchall {:try_start_140 .. :try_end_159} :catchall_1a6

    .line 1407
    nop

    .line 1396
    const/16 v24, 0x1

    move-object/from16 v1, p0

    move/from16 v3, v19

    move/from16 v4, p7

    move-object/from16 v5, p2

    move-object/from16 v25, v6

    .end local v6    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v25, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    move-object/from16 v6, p6

    move-object/from16 v26, v7

    .end local v7    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .local v26, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    move/from16 v7, p3

    move-object/from16 v27, v8

    .end local v8    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .local v27, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    move/from16 v8, p4

    move/from16 v9, v18

    move/from16 v28, v10

    .end local v10    # "callingUid":I
    .local v28, "callingUid":I
    move/from16 v10, v24

    move-object/from16 v12, v23

    move-object/from16 v13, p1

    :try_start_17a
    # invokes: Lcom/android/server/permission/access/permission/PermissionService;->updatePermissionFlags(Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;IIZZZLjava/lang/String;Ljava/lang/String;)V
    invoke-static/range {v1 .. v13}, Lcom/android/server/permission/access/permission/PermissionService;->access$updatePermissionFlags(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;IIZZZLjava/lang/String;Ljava/lang/String;)V

    .line 1409
    nop

    .line 296
    .end local v2    # "$this$updatePermissionFlags_u24lambda_u2484":Lcom/android/server/permission/access/MutateStateScope;
    .end local v20    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$updatePermissionFlags$2":I
    nop

    .line 297
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->persistence:Lcom/android/server/permission/access/AccessPersistence;
    invoke-static/range {v27 .. v27}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPersistence$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPersistence;

    move-result-object v1

    move-object/from16 v2, v25

    .end local v25    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v2, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    invoke-virtual {v1, v2}, Lcom/android/server/permission/access/AccessPersistence;->write(Lcom/android/server/permission/access/AccessState;)V
    :try_end_188
    .catchall {:try_start_17a .. :try_end_188} :catchall_1a2

    .line 298
    move-object/from16 v1, v27

    .end local v27    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .local v1, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    :try_start_18a
    invoke-static {v1, v2}, Lcom/android/server/permission/access/AccessCheckingService;->access$setState$p(Lcom/android/server/permission/access/AccessCheckingService;Lcom/android/server/permission/access/AccessState;)V

    .line 299
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->policy:Lcom/android/server/permission/access/AccessPolicy;
    invoke-static {v1}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPolicy$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPolicy;

    move-result-object v3

    .line 3079
    .local v3, "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    const/4 v4, 0x0

    .line 299
    .local v4, "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    new-instance v5, Lcom/android/server/permission/access/GetStateScope;

    invoke-direct {v5, v2}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    invoke-virtual {v3, v5}, Lcom/android/server/permission/access/AccessPolicy;->onStateMutated(Lcom/android/server/permission/access/GetStateScope;)V

    .line 300
    .end local v3    # "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    .end local v4    # "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    nop

    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v2    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v26    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_19d
    .catchall {:try_start_18a .. :try_end_19d} :catchall_1a0

    .line 293
    monitor-exit v22

    .line 301
    nop

    .line 1410
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v21    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    return-void

    .line 293
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v21    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :catchall_1a0
    move-exception v0

    goto :goto_1aa

    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v27    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    :catchall_1a2
    move-exception v0

    move-object/from16 v1, v27

    .end local v27    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    goto :goto_1aa

    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v28    # "callingUid":I
    .restart local v8    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v10    # "callingUid":I
    :catchall_1a6
    move-exception v0

    move-object v1, v8

    move/from16 v28, v10

    .end local v8    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v10    # "callingUid":I
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v28    # "callingUid":I
    :goto_1aa
    monitor-exit v22

    throw v0

    .line 1367
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v11    # "isPermissionRequested":Z
    .end local v18    # "canUpdateSystemFlags":Z
    .end local v19    # "appId":I
    .end local v21    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local v28    # "callingUid":I
    .restart local v10    # "callingUid":I
    :cond_1ac
    move/from16 v28, v10

    .line 1370
    .end local v10    # "callingUid":I
    .restart local v28    # "callingUid":I
    :goto_1ae
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updatePermissionFlags: Unknown package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1371
    return-void
.end method

.method public updatePermissionFlagsForAllApps(III)V
    .registers 42
    .param p1, "flagMask"    # I
    .param p2, "flagValues"    # I
    .param p3, "userId"    # I

    .line 1413
    move-object/from16 v14, p0

    move/from16 v15, p3

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v12

    .line 1414
    .local v12, "callingUid":I
    nop

    .line 1437
    iget-object v0, v14, Lcom/android/server/permission/access/permission/PermissionService;->userManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    const/4 v1, 0x0

    if-nez v0, :cond_15

    const-string/jumbo v0, "userManagerInternal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_15
    invoke-virtual {v0, v15}, Lcom/android/server/pm/UserManagerInternal;->exists(I)Z

    move-result v0

    if-nez v0, :cond_33

    .line 1438
    sget-object v0, Lcom/android/server/permission/access/permission/PermissionService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updatePermissionFlagsForAllApps: Unknown user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1439
    return-void

    .line 1442
    :cond_33
    nop

    .line 1443
    nop

    .line 1444
    nop

    .line 1445
    nop

    .line 1446
    const-string/jumbo v0, "updatePermissionFlagsForAllApps"

    .line 1442
    const/4 v2, 0x1

    invoke-direct {v14, v15, v2, v2, v0}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfCrossUserPermission(IZZLjava/lang/String;)V

    .line 1448
    nop

    .line 1449
    const-string/jumbo v0, "updatePermissionFlagsForAllApps"

    .line 1450
    const-string v2, "android.permission.GRANT_RUNTIME_PERMISSIONS"

    .line 1451
    const-string v3, "android.permission.REVOKE_RUNTIME_PERMISSIONS"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 1450
    nop

    .line 1448
    invoke-direct {v14, v0, v2}, Lcom/android/server/permission/access/permission/PermissionService;->enforceCallingOrSelfAnyPermission(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1456
    invoke-direct {v14, v12}, Lcom/android/server/permission/access/permission/PermissionService;->isRootOrSystemUid(I)Z

    move-result v16

    .line 1458
    .local v16, "canUpdateSystemFlags":Z
    iget-object v0, v14, Lcom/android/server/permission/access/permission/PermissionService;->packageManagerLocal:Lcom/android/server/pm/PackageManagerLocal;

    if-nez v0, :cond_5d

    const-string/jumbo v0, "packageManagerLocal"

    invoke-static {v0}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_5d
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withUnfilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;

    move-result-object v2

    move-object v0, v2

    .line 2876
    .local v0, "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    const/4 v3, 0x0

    .line 1458
    .local v3, "$i$a$-use-PermissionService$updatePermissionFlagsForAllApps$packageStates$1":I
    :try_start_63
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;->getPackageStates()Ljava/util/Map;

    move-result-object v4
    :try_end_67
    .catchall {:try_start_63 .. :try_end_67} :catchall_194

    .end local v0    # "it":Lcom/android/server/pm/PackageManagerLocal$UnfilteredSnapshot;
    .end local v3    # "$i$a$-use-PermissionService$updatePermissionFlagsForAllApps$packageStates$1":I
    invoke-static {v2, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    move-object/from16 v17, v4

    .line 1459
    .local v17, "packageStates":Ljava/util/Map;
    iget-object v11, v14, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v11, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/16 v18, 0x0

    .line 292
    .local v18, "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 293
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->stateLock:Ljava/lang/Object;
    invoke-static {v11}, Lcom/android/server/permission/access/AccessCheckingService;->access$getStateLock$p(Lcom/android/server/permission/access/AccessCheckingService;)Ljava/lang/Object;

    move-result-object v19

    monitor-enter v19

    const/4 v0, 0x0

    .line 294
    .local v0, "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :try_start_77
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v11}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v2
    :try_end_7b
    .catchall {:try_start_77 .. :try_end_7b} :catchall_18e

    if-nez v2, :cond_8a

    :try_start_7d
    const-string/jumbo v2, "state"

    invoke-static {v2}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    :try_end_83
    .catchall {:try_start_7d .. :try_end_83} :catchall_84

    goto :goto_8b

    .line 293
    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :catchall_84
    move-exception v0

    move-object v1, v11

    move/from16 v35, v12

    goto/16 :goto_192

    .line 294
    .restart local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    :cond_8a
    move-object v1, v2

    :goto_8b
    move-object v10, v1

    .line 295
    .local v10, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    :try_start_8c
    invoke-virtual {v10}, Lcom/android/server/permission/access/AccessState;->toMutable()Lcom/android/server/permission/access/MutableAccessState;

    move-result-object v1

    move-object v9, v1

    .line 296
    .local v9, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    new-instance v2, Lcom/android/server/permission/access/MutateStateScope;

    invoke-direct {v2, v10, v9}, Lcom/android/server/permission/access/MutateStateScope;-><init>(Lcom/android/server/permission/access/AccessState;Lcom/android/server/permission/access/MutableAccessState;)V

    .local v2, "$this$updatePermissionFlagsForAllApps_u24lambda_u2488":Lcom/android/server/permission/access/MutateStateScope;
    const/16 v20, 0x0

    .line 1460
    .local v20, "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$updatePermissionFlagsForAllApps$1":I
    move-object/from16 v21, v17

    .local v21, "$this$forEach$iv":Ljava/util/Map;
    const/16 v22, 0x0

    .line 3087
    .local v22, "$i$f$forEach":I
    invoke-interface/range {v21 .. v21}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v23

    :goto_a4
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_a8
    .catchall {:try_start_8c .. :try_end_a8} :catchall_18e

    if-eqz v1, :cond_15d

    :try_start_aa
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    move-object/from16 v24, v1

    .local v24, "element$iv":Ljava/util/Map$Entry;
    const/16 v25, 0x0

    .line 1460
    .local v25, "$i$a$-forEach-PermissionService$updatePermissionFlagsForAllApps$1$1":I
    invoke-interface/range {v24 .. v24}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Ljava/lang/String;

    .local v13, "packageName":Ljava/lang/String;
    invoke-interface/range {v24 .. v24}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/pkg/PackageState;

    move-object/from16 v26, v1

    .line 1461
    .local v26, "packageState":Lcom/android/server/pm/pkg/PackageState;
    invoke-interface/range {v26 .. v26}, Lcom/android/server/pm/pkg/PackageState;->isApex()Z

    move-result v1

    if-eqz v1, :cond_d3

    .line 1462
    move-object/from16 v36, v9

    move-object/from16 v37, v10

    move-object/from16 v34, v11

    move/from16 v35, v12

    goto/16 :goto_153

    .line 1464
    :cond_d3
    invoke-interface/range {v26 .. v26}, Lcom/android/server/pm/pkg/PackageState;->getAndroidPackage()Lcom/android/server/pm/pkg/AndroidPackage;

    move-result-object v1

    if-nez v1, :cond_e3

    move-object/from16 v36, v9

    move-object/from16 v37, v10

    move-object/from16 v34, v11

    move/from16 v35, v12

    goto/16 :goto_153

    :cond_e3
    move-object/from16 v27, v1

    .line 1465
    .local v27, "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    invoke-interface/range {v27 .. v27}, Lcom/android/server/pm/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/Set;

    move-result-object v1

    move-object/from16 v28, v1

    .local v28, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v29, 0x0

    .line 3088
    .local v29, "$i$f$forEach":I
    invoke-interface/range {v28 .. v28}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v30

    :goto_f1
    invoke-interface/range {v30 .. v30}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_14a

    invoke-interface/range {v30 .. v30}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v31, v1

    .local v31, "element$iv":Ljava/lang/Object;
    move-object/from16 v5, v31

    check-cast v5, Ljava/lang/String;

    .local v5, "permissionName":Ljava/lang/String;
    const/16 v32, 0x0

    .line 1466
    .local v32, "$i$a$-forEach-PermissionService$updatePermissionFlagsForAllApps$1$1$1":I
    nop

    .line 1467
    invoke-interface/range {v26 .. v26}, Lcom/android/server/pm/pkg/PackageState;->getAppId()I

    move-result v3

    .line 1468
    nop

    .line 1469
    nop

    .line 1470
    const-string v6, "default:0"

    .line 1471
    nop

    .line 1472
    nop

    .line 1473
    nop

    .line 1474
    nop

    .line 1475
    nop

    .line 1476
    const-string/jumbo v33, "updatePermissionFlagsForAllApps"
    :try_end_114
    .catchall {:try_start_aa .. :try_end_114} :catchall_142

    .line 1477
    nop

    .line 1466
    const/16 v34, 0x0

    const/16 v35, 0x1

    move-object/from16 v1, p0

    move/from16 v4, p3

    move/from16 v7, p1

    move/from16 v8, p2

    move-object/from16 v36, v9

    .end local v9    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v36, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    move/from16 v9, v16

    move-object/from16 v37, v10

    .end local v10    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .local v37, "oldState$iv":Lcom/android/server/permission/access/AccessState;
    move/from16 v10, v34

    move-object/from16 v34, v11

    .end local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .local v34, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    move/from16 v11, v35

    move/from16 v35, v12

    .end local v12    # "callingUid":I
    .local v35, "callingUid":I
    move-object/from16 v12, v33

    :try_start_131
    # invokes: Lcom/android/server/permission/access/permission/PermissionService;->updatePermissionFlags(Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;IIZZZLjava/lang/String;Ljava/lang/String;)V
    invoke-static/range {v1 .. v13}, Lcom/android/server/permission/access/permission/PermissionService;->access$updatePermissionFlags(Lcom/android/server/permission/access/permission/PermissionService;Lcom/android/server/permission/access/MutateStateScope;IILjava/lang/String;Ljava/lang/String;IIZZZLjava/lang/String;Ljava/lang/String;)V
    :try_end_134
    .catchall {:try_start_131 .. :try_end_134} :catchall_13e

    .line 1479
    nop

    .line 3088
    .end local v5    # "permissionName":Ljava/lang/String;
    .end local v32    # "$i$a$-forEach-PermissionService$updatePermissionFlagsForAllApps$1$1$1":I
    move-object/from16 v11, v34

    move/from16 v12, v35

    move-object/from16 v9, v36

    move-object/from16 v10, v37

    .end local v31    # "element$iv":Ljava/lang/Object;
    goto :goto_f1

    .line 293
    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v2    # "$this$updatePermissionFlagsForAllApps_u24lambda_u2488":Lcom/android/server/permission/access/MutateStateScope;
    .end local v13    # "packageName":Ljava/lang/String;
    .end local v20    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$updatePermissionFlagsForAllApps$1":I
    .end local v21    # "$this$forEach$iv":Ljava/util/Map;
    .end local v22    # "$i$f$forEach":I
    .end local v24    # "element$iv":Ljava/util/Map$Entry;
    .end local v25    # "$i$a$-forEach-PermissionService$updatePermissionFlagsForAllApps$1$1":I
    .end local v26    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v27    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    .end local v28    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v29    # "$i$f$forEach":I
    .end local v36    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v37    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    :catchall_13e
    move-exception v0

    move-object/from16 v1, v34

    goto :goto_192

    .end local v34    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v35    # "callingUid":I
    .restart local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v12    # "callingUid":I
    :catchall_142
    move-exception v0

    move-object/from16 v34, v11

    move/from16 v35, v12

    move-object/from16 v1, v34

    .end local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v12    # "callingUid":I
    .restart local v34    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v35    # "callingUid":I
    goto :goto_192

    .line 3089
    .end local v34    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v35    # "callingUid":I
    .restart local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .restart local v2    # "$this$updatePermissionFlagsForAllApps_u24lambda_u2488":Lcom/android/server/permission/access/MutateStateScope;
    .restart local v9    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v10    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .restart local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v12    # "callingUid":I
    .restart local v13    # "packageName":Ljava/lang/String;
    .restart local v20    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$updatePermissionFlagsForAllApps$1":I
    .restart local v21    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v22    # "$i$f$forEach":I
    .restart local v24    # "element$iv":Ljava/util/Map$Entry;
    .restart local v25    # "$i$a$-forEach-PermissionService$updatePermissionFlagsForAllApps$1$1":I
    .restart local v26    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .restart local v27    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    .restart local v28    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v29    # "$i$f$forEach":I
    :cond_14a
    move-object/from16 v36, v9

    move-object/from16 v37, v10

    move-object/from16 v34, v11

    move/from16 v35, v12

    .line 1480
    .end local v9    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v10    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .end local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v12    # "callingUid":I
    .end local v28    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v29    # "$i$f$forEach":I
    .restart local v34    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v35    # "callingUid":I
    .restart local v36    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v37    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    nop

    .line 3087
    .end local v13    # "packageName":Ljava/lang/String;
    .end local v25    # "$i$a$-forEach-PermissionService$updatePermissionFlagsForAllApps$1$1":I
    .end local v26    # "packageState":Lcom/android/server/pm/pkg/PackageState;
    .end local v27    # "androidPackage":Lcom/android/server/pm/pkg/AndroidPackage;
    :goto_153
    move-object/from16 v11, v34

    move/from16 v12, v35

    move-object/from16 v9, v36

    move-object/from16 v10, v37

    .end local v24    # "element$iv":Ljava/util/Map$Entry;
    goto/16 :goto_a4

    .line 3090
    .end local v34    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v35    # "callingUid":I
    .end local v36    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v37    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .restart local v9    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v10    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .restart local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v12    # "callingUid":I
    :cond_15d
    move-object/from16 v36, v9

    move-object/from16 v37, v10

    move-object/from16 v34, v11

    move/from16 v35, v12

    .line 1481
    .end local v9    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v10    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    .end local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v12    # "callingUid":I
    .end local v21    # "$this$forEach$iv":Ljava/util/Map;
    .end local v22    # "$i$f$forEach":I
    .restart local v34    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v35    # "callingUid":I
    .restart local v36    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .restart local v37    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    nop

    .line 296
    .end local v2    # "$this$updatePermissionFlagsForAllApps_u24lambda_u2488":Lcom/android/server/permission/access/MutateStateScope;
    .end local v20    # "$i$a$-mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$updatePermissionFlagsForAllApps$1":I
    nop

    .line 297
    :try_start_167
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->persistence:Lcom/android/server/permission/access/AccessPersistence;
    invoke-static/range {v34 .. v34}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPersistence$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPersistence;

    move-result-object v1

    move-object/from16 v2, v36

    .end local v36    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .local v2, "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    invoke-virtual {v1, v2}, Lcom/android/server/permission/access/AccessPersistence;->write(Lcom/android/server/permission/access/AccessState;)V
    :try_end_170
    .catchall {:try_start_167 .. :try_end_170} :catchall_18a

    .line 298
    move-object/from16 v1, v34

    .end local v34    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .local v1, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    :try_start_172
    invoke-static {v1, v2}, Lcom/android/server/permission/access/AccessCheckingService;->access$setState$p(Lcom/android/server/permission/access/AccessCheckingService;Lcom/android/server/permission/access/AccessState;)V

    .line 299
    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->policy:Lcom/android/server/permission/access/AccessPolicy;
    invoke-static {v1}, Lcom/android/server/permission/access/AccessCheckingService;->access$getPolicy$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessPolicy;

    move-result-object v3

    .line 3094
    .local v3, "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    const/4 v4, 0x0

    .line 299
    .local v4, "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    new-instance v5, Lcom/android/server/permission/access/GetStateScope;

    invoke-direct {v5, v2}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    invoke-virtual {v3, v5}, Lcom/android/server/permission/access/AccessPolicy;->onStateMutated(Lcom/android/server/permission/access/GetStateScope;)V

    .line 300
    .end local v3    # "$this$mutateState_u24lambda_u2426_u24lambda_u2425$iv":Lcom/android/server/permission/access/AccessPolicy;
    .end local v4    # "$i$a$-with-AccessCheckingService$mutateState$2$1$iv":I
    nop

    .end local v0    # "$i$a$-synchronized-AccessCheckingService$mutateState$2$iv":I
    .end local v2    # "newState$iv":Lcom/android/server/permission/access/MutableAccessState;
    .end local v37    # "oldState$iv":Lcom/android/server/permission/access/AccessState;
    sget-object v0, Lcom/android/server/permission/jarjar/kotlin/Unit;->INSTANCE:Lcom/android/server/permission/jarjar/kotlin/Unit;
    :try_end_185
    .catchall {:try_start_172 .. :try_end_185} :catchall_188

    .line 293
    monitor-exit v19

    .line 301
    nop

    .line 1482
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v18    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    return-void

    .line 293
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v18    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    :catchall_188
    move-exception v0

    goto :goto_192

    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v34    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    :catchall_18a
    move-exception v0

    move-object/from16 v1, v34

    .end local v34    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    goto :goto_192

    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v35    # "callingUid":I
    .restart local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v12    # "callingUid":I
    :catchall_18e
    move-exception v0

    move-object v1, v11

    move/from16 v35, v12

    .end local v11    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v12    # "callingUid":I
    .restart local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .restart local v35    # "callingUid":I
    :goto_192
    monitor-exit v19

    throw v0

    .line 1458
    .end local v1    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v17    # "packageStates":Ljava/util/Map;
    .end local v18    # "$i$f$mutateState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    .end local v35    # "callingUid":I
    .restart local v12    # "callingUid":I
    :catchall_194
    move-exception v0

    move/from16 v35, v12

    move-object v1, v0

    .end local v12    # "callingUid":I
    .end local v16    # "canUpdateSystemFlags":Z
    .end local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .end local p1    # "flagMask":I
    .end local p2    # "flagValues":I
    .end local p3    # "userId":I
    :try_start_198
    throw v1
    :try_end_199
    .catchall {:try_start_198 .. :try_end_199} :catchall_199

    .restart local v16    # "canUpdateSystemFlags":Z
    .restart local v35    # "callingUid":I
    .restart local p0    # "this":Lcom/android/server/permission/access/permission/PermissionService;
    .restart local p1    # "flagMask":I
    .restart local p2    # "flagValues":I
    .restart local p3    # "userId":I
    :catchall_199
    move-exception v0

    move-object v3, v0

    invoke-static {v2, v1}, Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;->closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public writeLegacyPermissionStateTEMP()V
    .registers 1

    .line 2299
    return-void
.end method

.method public writeLegacyPermissionsTEMP(Lcom/android/server/pm/permission/LegacyPermissionSettings;)V
    .registers 9
    .param p1, "legacyPermissionSettings"    # Lcom/android/server/pm/permission/LegacyPermissionSettings;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 2256
    iget-object v0, p0, Lcom/android/server/permission/access/permission/PermissionService;->service:Lcom/android/server/permission/access/AccessCheckingService;

    .local v0, "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    const/4 v1, 0x0

    .line 286
    .local v1, "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    nop

    .line 287
    new-instance v2, Lcom/android/server/permission/access/GetStateScope;

    # getter for: Lcom/android/server/permission/access/AccessCheckingService;->state:Lcom/android/server/permission/access/AccessState;
    invoke-static {v0}, Lcom/android/server/permission/access/AccessCheckingService;->access$getState$p(Lcom/android/server/permission/access/AccessCheckingService;)Lcom/android/server/permission/access/AccessState;

    move-result-object v3

    if-nez v3, :cond_13

    const-string/jumbo v3, "state"

    invoke-static {v3}, Lcom/android/server/permission/jarjar/kotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_13
    invoke-direct {v2, v3}, Lcom/android/server/permission/access/GetStateScope;-><init>(Lcom/android/server/permission/access/AccessState;)V

    .local v2, "$this$writeLegacyPermissionsTEMP_u24lambda_u24176":Lcom/android/server/permission/access/GetStateScope;
    const/4 v3, 0x0

    .line 2257
    .local v3, "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$writeLegacyPermissionsTEMP$1":I
    iget-object v4, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v4, "$this$writeLegacyPermissionsTEMP_u24lambda_u24176_u24lambda_u24174":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v5, 0x0

    .line 2257
    .local v5, "$i$a$-with-PermissionService$writeLegacyPermissionsTEMP$1$permissions$1":I
    invoke-virtual {v4, v2}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissions(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v4

    .line 2258
    .end local v5    # "$i$a$-with-PermissionService$writeLegacyPermissionsTEMP$1$permissions$1":I
    .local v4, "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-direct {p0, v4}, Lcom/android/server/permission/access/permission/PermissionService;->toLegacyPermissions(Lcom/android/server/permission/access/immutable/IndexedMap;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/android/server/pm/permission/LegacyPermissionSettings;->replacePermissions(Ljava/util/List;)V

    .line 2259
    iget-object v5, p0, Lcom/android/server/permission/access/permission/PermissionService;->policy:Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;

    .line 2876
    .local v5, "$this$writeLegacyPermissionsTEMP_u24lambda_u24176_u24lambda_u24175":Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;
    const/4 v6, 0x0

    .line 2259
    .local v6, "$i$a$-with-PermissionService$writeLegacyPermissionsTEMP$1$permissionTrees$1":I
    invoke-virtual {v5, v2}, Lcom/android/server/permission/access/permission/AppIdPermissionPolicy;->getPermissionTrees(Lcom/android/server/permission/access/GetStateScope;)Lcom/android/server/permission/access/immutable/IndexedMap;

    move-result-object v5

    .line 2260
    .end local v6    # "$i$a$-with-PermissionService$writeLegacyPermissionsTEMP$1$permissionTrees$1":I
    .local v5, "permissionTrees":Lcom/android/server/permission/access/immutable/IndexedMap;
    invoke-direct {p0, v5}, Lcom/android/server/permission/access/permission/PermissionService;->toLegacyPermissions(Lcom/android/server/permission/access/immutable/IndexedMap;)Ljava/util/List;

    move-result-object v6

    invoke-virtual {p1, v6}, Lcom/android/server/pm/permission/LegacyPermissionSettings;->replacePermissionTrees(Ljava/util/List;)V

    .line 2261
    nop

    .line 287
    .end local v2    # "$this$writeLegacyPermissionsTEMP_u24lambda_u24176":Lcom/android/server/permission/access/GetStateScope;
    .end local v3    # "$i$a$-getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar-PermissionService$writeLegacyPermissionsTEMP$1":I
    .end local v4    # "permissions":Lcom/android/server/permission/access/immutable/IndexedMap;
    .end local v5    # "permissionTrees":Lcom/android/server/permission/access/immutable/IndexedMap;
    nop

    .line 2262
    .end local v0    # "this_$iv":Lcom/android/server/permission/access/AccessCheckingService;
    .end local v1    # "$i$f$getState$frameworks__base__services__permission__android_common__services_permission_pre_jarjar":I
    return-void
.end method
