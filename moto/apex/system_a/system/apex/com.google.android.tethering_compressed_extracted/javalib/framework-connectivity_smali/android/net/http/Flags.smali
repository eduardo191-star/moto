.class public final Landroid/net/http/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Landroid/net/http/FeatureFlags; = null

.field public static final blacklist FLAG_PRELOAD_HTTPENGINE_IN_ZYGOTE:Ljava/lang/String; = "android.net.http.preload_httpengine_in_zygote"

.field public static final blacklist FLAG_PROXY_APIS:Ljava/lang/String; = "android.net.http.proxy_apis"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 24
    new-instance v0, Landroid/net/http/FeatureFlagsImpl;

    invoke-direct {v0}, Landroid/net/http/FeatureFlagsImpl;-><init>()V

    sput-object v0, Landroid/net/http/Flags;->FEATURE_FLAGS:Landroid/net/http/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist preloadHttpengineInZygote()Z
    .registers 1

    .line 15
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist proxyApis()Z
    .registers 1

    .line 21
    const/4 v0, 0x0

    return v0
.end method
