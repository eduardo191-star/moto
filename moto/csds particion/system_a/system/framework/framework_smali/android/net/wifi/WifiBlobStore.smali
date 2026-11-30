.class public Landroid/net/wifi/WifiBlobStore;
.super Lcom/android/internal/net/ConnectivityBlobStore;
.source "WifiBlobStore.java"


# static fields
.field private static final blacklist DB_NAME:Ljava/lang/String; = "WifiBlobStore.db"

.field private static final blacklist LEGACY_KEYSTORE_SERVICE_NAME:Ljava/lang/String; = "android.security.legacykeystore"

.field private static blacklist sInstance:Landroid/net/wifi/WifiBlobStore;


# direct methods
.method private constructor blacklist <init>()V
    .registers 2

    .line 33
    const-string v0, "WifiBlobStore.db"

    invoke-direct {p0, v0}, Lcom/android/internal/net/ConnectivityBlobStore;-><init>(Ljava/lang/String;)V

    .line 34
    return-void
.end method

.method public static blacklist getInstance()Landroid/net/wifi/WifiBlobStore;
    .registers 1

    .line 38
    sget-object v0, Landroid/net/wifi/WifiBlobStore;->sInstance:Landroid/net/wifi/WifiBlobStore;

    if-nez v0, :cond_b

    .line 39
    new-instance v0, Landroid/net/wifi/WifiBlobStore;

    invoke-direct {v0}, Landroid/net/wifi/WifiBlobStore;-><init>()V

    sput-object v0, Landroid/net/wifi/WifiBlobStore;->sInstance:Landroid/net/wifi/WifiBlobStore;

    .line 41
    :cond_b
    sget-object v0, Landroid/net/wifi/WifiBlobStore;->sInstance:Landroid/net/wifi/WifiBlobStore;

    return-object v0
.end method

.method public static blacklist getLegacyKeystore()Landroid/security/legacykeystore/ILegacyKeystore;
    .registers 1

    .line 46
    nop

    .line 47
    const-string v0, "android.security.legacykeystore"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 46
    invoke-static {v0}, Landroid/security/legacykeystore/ILegacyKeystore$Stub;->asInterface(Landroid/os/IBinder;)Landroid/security/legacykeystore/ILegacyKeystore;

    move-result-object v0

    return-object v0
.end method
