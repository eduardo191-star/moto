.class public Lcom/mediatek/anr/AnrAppFactory;
.super Ljava/lang/Object;
.source "AnrAppFactory.java"


# static fields
.field private static blacklist lock:Ljava/lang/Object;

.field private static blacklist sInstance:Lcom/mediatek/anr/AnrAppFactory;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 42
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/anr/AnrAppFactory;->lock:Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/anr/AnrAppFactory;
    .registers 7

    .line 45
    sget-object v0, Lcom/mediatek/anr/AnrAppFactory;->sInstance:Lcom/mediatek/anr/AnrAppFactory;

    if-nez v0, :cond_3f

    .line 46
    sget-object v0, Lcom/mediatek/anr/AnrAppFactory;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 47
    :try_start_7
    sget-object v1, Lcom/mediatek/anr/AnrAppFactory;->sInstance:Lcom/mediatek/anr/AnrAppFactory;

    if-nez v1, :cond_3a

    .line 48
    const-string v1, "com.mediatek.anr.AnrAppFactoryImpl"

    .line 49
    .local v1, "className":Ljava/lang/String;
    const-string v2, "/system_ext/framework/mediatek-framework.jar"
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_3c

    .line 50
    .local v2, "classPackage":Ljava/lang/String;
    const/4 v3, 0x0

    .line 52
    .local v3, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_10
    new-instance v4, Ldalvik/system/PathClassLoader;

    const-class v5, Lcom/mediatek/anr/AnrAppFactory;

    .line 53
    invoke-virtual {v5}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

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

    check-cast v5, Lcom/mediatek/anr/AnrAppFactory;

    sput-object v5, Lcom/mediatek/anr/AnrAppFactory;->sInstance:Lcom/mediatek/anr/AnrAppFactory;
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_31} :catch_32
    .catchall {:try_start_10 .. :try_end_31} :catchall_3c

    .line 59
    .end local v4    # "classLoader":Ldalvik/system/PathClassLoader;
    .end local v6    # "constructor":Ljava/lang/reflect/Constructor;
    goto :goto_3a

    .line 57
    :catch_32
    move-exception v4

    .line 58
    .local v4, "e":Ljava/lang/Exception;
    :try_start_33
    new-instance v5, Lcom/mediatek/anr/AnrAppFactory;

    invoke-direct {v5}, Lcom/mediatek/anr/AnrAppFactory;-><init>()V

    sput-object v5, Lcom/mediatek/anr/AnrAppFactory;->sInstance:Lcom/mediatek/anr/AnrAppFactory;

    .line 61
    .end local v1    # "className":Ljava/lang/String;
    .end local v2    # "classPackage":Ljava/lang/String;
    .end local v3    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "e":Ljava/lang/Exception;
    :cond_3a
    :goto_3a
    monitor-exit v0

    goto :goto_3f

    :catchall_3c
    move-exception v1

    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_33 .. :try_end_3e} :catchall_3c

    throw v1

    .line 63
    :cond_3f
    :goto_3f
    sget-object v0, Lcom/mediatek/anr/AnrAppFactory;->sInstance:Lcom/mediatek/anr/AnrAppFactory;

    return-object v0
.end method


# virtual methods
.method public blacklist makeAnrAppManager()Lcom/mediatek/anr/AnrAppManager;
    .registers 2

    .line 67
    new-instance v0, Lcom/mediatek/anr/AnrAppManager;

    invoke-direct {v0}, Lcom/mediatek/anr/AnrAppManager;-><init>()V

    return-object v0
.end method
