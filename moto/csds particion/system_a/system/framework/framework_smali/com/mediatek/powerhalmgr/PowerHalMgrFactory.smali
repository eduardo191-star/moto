.class public Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;
.super Ljava/lang/Object;
.source "PowerHalMgrFactory.java"


# static fields
.field private static blacklist lock:Ljava/lang/Object;

.field private static blacklist sInstance:Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;

.field protected static blacklist sPowerHalMgr:Lcom/mediatek/powerhalmgr/PowerHalMgr;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 41
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->lock:Ljava/lang/Object;

    .line 42
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->sPowerHalMgr:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;
    .registers 5

    .line 45
    sget-object v0, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 46
    :try_start_3
    sget-object v1, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->sInstance:Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;

    if-nez v1, :cond_2a

    .line 47
    const-string v1, "com.mediatek.powerhalmgr.PowerHalMgrFactoryImpl"
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_2e

    .line 48
    .local v1, "className":Ljava/lang/String;
    const/4 v2, 0x0

    .line 50
    .local v2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_c
    invoke-static {v1, v4, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    move-object v2, v3

    .line 51
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 52
    .local v3, "constructor":Ljava/lang/reflect/Constructor;
    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;

    sput-object v4, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->sInstance:Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_21} :catch_22
    .catchall {:try_start_c .. :try_end_21} :catchall_2e

    .line 55
    .end local v3    # "constructor":Ljava/lang/reflect/Constructor;
    goto :goto_2a

    .line 53
    :catch_22
    move-exception v3

    .line 54
    .local v3, "e":Ljava/lang/Exception;
    :try_start_23
    new-instance v4, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;

    invoke-direct {v4}, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;-><init>()V

    sput-object v4, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->sInstance:Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;

    .line 57
    .end local v1    # "className":Ljava/lang/String;
    .end local v2    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v3    # "e":Ljava/lang/Exception;
    :cond_2a
    :goto_2a
    sget-object v1, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->sInstance:Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;

    monitor-exit v0

    return-object v1

    .line 58
    :catchall_2e
    move-exception v1

    monitor-exit v0
    :try_end_30
    .catchall {:try_start_23 .. :try_end_30} :catchall_2e

    throw v1
.end method


# virtual methods
.method public blacklist makePowerHalMgr()Lcom/mediatek/powerhalmgr/PowerHalMgr;
    .registers 2

    .line 62
    sget-object v0, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->sPowerHalMgr:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    if-nez v0, :cond_c

    .line 63
    new-instance v0, Lcom/mediatek/powerhalmgr/PowerHalMgr;

    invoke-direct {v0}, Lcom/mediatek/powerhalmgr/PowerHalMgr;-><init>()V

    sput-object v0, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->sPowerHalMgr:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    return-object v0

    .line 65
    :cond_c
    sget-object v0, Lcom/mediatek/powerhalmgr/PowerHalMgrFactory;->sPowerHalMgr:Lcom/mediatek/powerhalmgr/PowerHalMgr;

    return-object v0
.end method
