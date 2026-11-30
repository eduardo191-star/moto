.class public Lcom/mediatek/boostfwk/BoostFwkFactory;
.super Ljava/lang/Object;
.source "BoostFwkFactory.java"


# static fields
.field private static blacklist lock:Ljava/lang/Object;

.field protected static blacklist sBoostFwkManager:Lcom/mediatek/boostfwk/BoostFwkManager;

.field private static blacklist sInstance:Lcom/mediatek/boostfwk/BoostFwkFactory;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 41
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/boostfwk/BoostFwkFactory;->sBoostFwkManager:Lcom/mediatek/boostfwk/BoostFwkManager;

    .line 42
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/BoostFwkFactory;->lock:Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;
    .registers 5

    .line 45
    sget-object v0, Lcom/mediatek/boostfwk/BoostFwkFactory;->sInstance:Lcom/mediatek/boostfwk/BoostFwkFactory;

    if-nez v0, :cond_33

    .line 46
    sget-object v0, Lcom/mediatek/boostfwk/BoostFwkFactory;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 47
    :try_start_7
    sget-object v1, Lcom/mediatek/boostfwk/BoostFwkFactory;->sInstance:Lcom/mediatek/boostfwk/BoostFwkFactory;

    if-nez v1, :cond_2e

    .line 48
    const-string v1, "com.mediatek.boostfwk.BoostFwkFactoryImpl"
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_30

    .line 49
    .local v1, "className":Ljava/lang/String;
    const/4 v2, 0x0

    .line 51
    .local v2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_10
    invoke-static {v1, v4, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    move-object v2, v3

    .line 52
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 53
    .local v3, "constructor":Ljava/lang/reflect/Constructor;
    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/boostfwk/BoostFwkFactory;

    sput-object v4, Lcom/mediatek/boostfwk/BoostFwkFactory;->sInstance:Lcom/mediatek/boostfwk/BoostFwkFactory;
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_25} :catch_26
    .catchall {:try_start_10 .. :try_end_25} :catchall_30

    .line 56
    .end local v3    # "constructor":Ljava/lang/reflect/Constructor;
    goto :goto_2e

    .line 54
    :catch_26
    move-exception v3

    .line 55
    .local v3, "e":Ljava/lang/Exception;
    :try_start_27
    new-instance v4, Lcom/mediatek/boostfwk/BoostFwkFactory;

    invoke-direct {v4}, Lcom/mediatek/boostfwk/BoostFwkFactory;-><init>()V

    sput-object v4, Lcom/mediatek/boostfwk/BoostFwkFactory;->sInstance:Lcom/mediatek/boostfwk/BoostFwkFactory;

    .line 58
    .end local v1    # "className":Ljava/lang/String;
    .end local v2    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v3    # "e":Ljava/lang/Exception;
    :cond_2e
    :goto_2e
    monitor-exit v0

    goto :goto_33

    :catchall_30
    move-exception v1

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_27 .. :try_end_32} :catchall_30

    throw v1

    .line 60
    :cond_33
    :goto_33
    sget-object v0, Lcom/mediatek/boostfwk/BoostFwkFactory;->sInstance:Lcom/mediatek/boostfwk/BoostFwkFactory;

    return-object v0
.end method


# virtual methods
.method public blacklist makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;
    .registers 2

    .line 64
    sget-object v0, Lcom/mediatek/boostfwk/BoostFwkFactory;->sBoostFwkManager:Lcom/mediatek/boostfwk/BoostFwkManager;

    if-nez v0, :cond_b

    .line 65
    new-instance v0, Lcom/mediatek/boostfwk/BoostFwkManager;

    invoke-direct {v0}, Lcom/mediatek/boostfwk/BoostFwkManager;-><init>()V

    sput-object v0, Lcom/mediatek/boostfwk/BoostFwkFactory;->sBoostFwkManager:Lcom/mediatek/boostfwk/BoostFwkManager;

    .line 67
    :cond_b
    sget-object v0, Lcom/mediatek/boostfwk/BoostFwkFactory;->sBoostFwkManager:Lcom/mediatek/boostfwk/BoostFwkManager;

    return-object v0
.end method
