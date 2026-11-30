.class public Landroid/net/http/internal/org/chromium/build/BuildConfig;
.super Ljava/lang/Object;
.source "BuildConfig.java"


# static fields
.field public static blacklist APK_ASSETS_SUFFIX:Ljava/lang/String; = null

.field public static blacklist APK_ASSETS_SUFFIXED_LIST:[Ljava/lang/String; = null

.field public static blacklist CRONET_FOR_AOSP_BUILD:Z = false

.field public static blacklist DISABLE_STRICT_MODE_CONTEXT:Z = false

.field public static blacklist ENABLE_ASSERTS:Z = false

.field public static blacklist ENABLE_DEBUG_LOGS:Z = false

.field public static blacklist IS_CHROME_BRANDED:Z = false

.field public static blacklist IS_CRONET_BUILD:Z = false

.field public static blacklist IS_DESKTOP_ANDROID:Z = false

.field public static blacklist IS_FOR_TEST:Z = false

.field public static blacklist IS_INCREMENTAL_INSTALL:Z = false

.field public static blacklist IS_PROGUARD_ENABLED:Z = false

.field public static blacklist IS_UBSAN:Z = false

.field public static blacklist JAVALESS_RENDERERS_AVAILABLE:Z = false

.field public static final blacklist LOGTAG_PREFIX:Ljava/lang/String; = "cn_"

.field public static blacklist MIN_SDK_VERSION:I

.field public static blacklist R_STRING_PRODUCT_VERSION:I

.field public static blacklist VERSION_CODE:J

.field public static blacklist WRITE_CLANG_PROFILING_DATA:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 7
    const/16 v0, 0x1e

    sput v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->MIN_SDK_VERSION:I

    .line 8
    const-wide/16 v0, 0x1

    sput-wide v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->VERSION_CODE:J

    .line 11
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->IS_CRONET_BUILD:Z

    .line 12
    sput-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->CRONET_FOR_AOSP_BUILD:Z

    .line 15
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    sput-object v2, Landroid/net/http/internal/org/chromium/build/BuildConfig;->APK_ASSETS_SUFFIXED_LIST:[Ljava/lang/String;

    .line 16
    const/4 v2, 0x0

    sput-object v2, Landroid/net/http/internal/org/chromium/build/BuildConfig;->APK_ASSETS_SUFFIX:Ljava/lang/String;

    .line 18
    sput-boolean v1, Landroid/net/http/internal/org/chromium/build/BuildConfig;->IS_PROGUARD_ENABLED:Z

    .line 19
    sput-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->JAVALESS_RENDERERS_AVAILABLE:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
