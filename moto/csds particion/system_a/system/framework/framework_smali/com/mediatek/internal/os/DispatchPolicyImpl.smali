.class public Lcom/mediatek/internal/os/DispatchPolicyImpl;
.super Ljava/lang/Object;
.source "DispatchPolicyImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/os/DispatchPolicyImpl$PackageList;,
        Lcom/mediatek/internal/os/DispatchPolicyImpl$ConfigLoader;
    }
.end annotation


# static fields
.field private static final blacklist APP32_BOOST_CONFIG:Ljava/lang/String;

.field private static final blacklist DEFAULT_BOOST_CONFIG:Ljava/lang/String; = "empty"

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "app32_boost"

.field private static final blacklist PROP_APP32_BOOST_CONFIG:Ljava/lang/String; = "vendor.mtk.app32_boost_config"


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetAPP32_BOOST_CONFIG()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/mediatek/internal/os/DispatchPolicyImpl;->APP32_BOOST_CONFIG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 29
    invoke-static {}, Lcom/mediatek/internal/os/DispatchPolicyImpl;->getConfig()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/os/DispatchPolicyImpl;->APP32_BOOST_CONFIG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist getConfig()Ljava/lang/String;
    .registers 2

    .line 37
    const-string v0, "empty"

    .line 39
    .local v0, "config":Ljava/lang/String;
    const/16 v1, 0x21

    invoke-static {v1}, Lcom/mediatek/internal/os/BoardApiLevelChecker;->check(I)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 40
    const-string v1, "vendor.mtk.app32_boost_config"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 42
    :cond_10
    return-object v0
.end method
