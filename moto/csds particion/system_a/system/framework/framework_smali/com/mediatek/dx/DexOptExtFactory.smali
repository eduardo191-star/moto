.class public Lcom/mediatek/dx/DexOptExtFactory;
.super Ljava/lang/Object;
.source "DexOptExtFactory.java"


# static fields
.field private static blacklist lock:Ljava/lang/Object;

.field private static blacklist sInstance:Lcom/mediatek/dx/DexOptExtFactory;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 42
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/dx/DexOptExtFactory;->lock:Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/dx/DexOptExtFactory;
    .registers 7

    .line 45
    sget-object v0, Lcom/mediatek/dx/DexOptExtFactory;->sInstance:Lcom/mediatek/dx/DexOptExtFactory;

    if-nez v0, :cond_41

    .line 46
    sget-object v0, Lcom/mediatek/dx/DexOptExtFactory;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 47
    :try_start_7
    sget-object v1, Lcom/mediatek/dx/DexOptExtFactory;->sInstance:Lcom/mediatek/dx/DexOptExtFactory;

    if-nez v1, :cond_3c

    .line 48
    const-string v1, "com.mediatek.server.dx.DexOptExtFactoryImpl"

    .line 49
    .local v1, "className":Ljava/lang/String;
    const-string v2, "/system_ext/framework/mediatek-services.jar"
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_3e

    .line 50
    .local v2, "classPackage":Ljava/lang/String;
    const/4 v3, 0x0

    .line 52
    .local v3, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_10
    new-instance v4, Ldalvik/system/PathClassLoader;

    .line 53
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-direct {v4, v2, v5}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 54
    .local v4, "classLoader":Ldalvik/system/PathClassLoader;
    const/4 v5, 0x0

    invoke-static {v1, v5, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v6

    move-object v3, v6

    .line 55
    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v3, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    .line 56
    .local v6, "constructor":Ljava/lang/reflect/Constructor;
    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mediatek/dx/DexOptExtFactory;

    sput-object v5, Lcom/mediatek/dx/DexOptExtFactory;->sInstance:Lcom/mediatek/dx/DexOptExtFactory;
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_33} :catch_34
    .catchall {:try_start_10 .. :try_end_33} :catchall_3e

    .line 59
    .end local v4    # "classLoader":Ldalvik/system/PathClassLoader;
    .end local v6    # "constructor":Ljava/lang/reflect/Constructor;
    goto :goto_3c

    .line 57
    :catch_34
    move-exception v4

    .line 58
    .local v4, "e":Ljava/lang/Exception;
    :try_start_35
    new-instance v5, Lcom/mediatek/dx/DexOptExtFactory;

    invoke-direct {v5}, Lcom/mediatek/dx/DexOptExtFactory;-><init>()V

    sput-object v5, Lcom/mediatek/dx/DexOptExtFactory;->sInstance:Lcom/mediatek/dx/DexOptExtFactory;

    .line 61
    .end local v1    # "className":Ljava/lang/String;
    .end local v2    # "classPackage":Ljava/lang/String;
    .end local v3    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "e":Ljava/lang/Exception;
    :cond_3c
    :goto_3c
    monitor-exit v0

    goto :goto_41

    :catchall_3e
    move-exception v1

    monitor-exit v0
    :try_end_40
    .catchall {:try_start_35 .. :try_end_40} :catchall_3e

    throw v1

    .line 63
    :cond_41
    :goto_41
    sget-object v0, Lcom/mediatek/dx/DexOptExtFactory;->sInstance:Lcom/mediatek/dx/DexOptExtFactory;

    return-object v0
.end method


# virtual methods
.method public blacklist makeDexOpExt()Lcom/mediatek/dx/DexOptExt;
    .registers 2

    .line 67
    new-instance v0, Lcom/mediatek/dx/DexOptExt;

    invoke-direct {v0}, Lcom/mediatek/dx/DexOptExt;-><init>()V

    return-object v0
.end method
