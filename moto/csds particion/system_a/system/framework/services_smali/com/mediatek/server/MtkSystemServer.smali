.class public Lcom/mediatek/server/MtkSystemServer;
.super Ljava/lang/Object;
.source "MtkSystemServer.java"


# static fields
.field public static sClassLoader:Ldalvik/system/PathClassLoader;

.field private static sInstance:Lcom/mediatek/server/MtkSystemServer;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/mediatek/server/MtkSystemServer;
    .registers 6

    .line 52
    sget-object v0, Lcom/mediatek/server/MtkSystemServer;->sInstance:Lcom/mediatek/server/MtkSystemServer;

    if-nez v0, :cond_51

    .line 53
    const-string v0, "com.mediatek.server.MtkSystemServerImpl"

    .line 54
    .local v0, "className":Ljava/lang/String;
    const-string v1, "/system_ext/framework/mediatek-services.jar"

    .line 55
    .local v1, "classPackage":Ljava/lang/String;
    const/4 v2, 0x0

    .line 57
    .local v2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_9
    new-instance v3, Ldalvik/system/PathClassLoader;

    const-class v4, Lcom/mediatek/server/MtkSystemServer;

    .line 58
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    sput-object v3, Lcom/mediatek/server/MtkSystemServer;->sClassLoader:Ldalvik/system/PathClassLoader;

    .line 59
    sget-object v3, Lcom/mediatek/server/MtkSystemServer;->sClassLoader:Ldalvik/system/PathClassLoader;

    const/4 v4, 0x0

    invoke-static {v0, v4, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    move-object v2, v3

    .line 60
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 61
    .local v3, "constructor":Ljava/lang/reflect/Constructor;
    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/server/MtkSystemServer;

    sput-object v4, Lcom/mediatek/server/MtkSystemServer;->sInstance:Lcom/mediatek/server/MtkSystemServer;
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_2e} :catch_2f

    .line 65
    .end local v3    # "constructor":Ljava/lang/reflect/Constructor;
    goto :goto_51

    .line 62
    :catch_2f
    move-exception v3

    .line 63
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getInstance: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MtkSystemServer"

    invoke-static {v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    new-instance v4, Lcom/mediatek/server/MtkSystemServer;

    invoke-direct {v4}, Lcom/mediatek/server/MtkSystemServer;-><init>()V

    sput-object v4, Lcom/mediatek/server/MtkSystemServer;->sInstance:Lcom/mediatek/server/MtkSystemServer;

    .line 67
    .end local v0    # "className":Ljava/lang/String;
    .end local v1    # "classPackage":Ljava/lang/String;
    .end local v2    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v3    # "e":Ljava/lang/Exception;
    :cond_51
    :goto_51
    sget-object v0, Lcom/mediatek/server/MtkSystemServer;->sInstance:Lcom/mediatek/server/MtkSystemServer;

    return-object v0
.end method


# virtual methods
.method public addBootEvent(Ljava/lang/String;)V
    .registers 2
    .param p1, "bootEvent"    # Ljava/lang/String;

    .line 94
    return-void
.end method

.method public setPrameters(Lcom/android/server/utils/TimingsTraceAndSlog;Lcom/android/server/SystemServiceManager;Landroid/content/Context;)V
    .registers 4
    .param p1, "btt"    # Lcom/android/server/utils/TimingsTraceAndSlog;
    .param p2, "ssm"    # Lcom/android/server/SystemServiceManager;
    .param p3, "context"    # Landroid/content/Context;

    .line 72
    return-void
.end method

.method public startMtkAlarmManagerService()Z
    .registers 2

    .line 84
    const/4 v0, 0x0

    return v0
.end method

.method public startMtkBootstrapServices()V
    .registers 1

    .line 75
    return-void
.end method

.method public startMtkCoreServices()V
    .registers 1

    .line 78
    return-void
.end method

.method public startMtkOtherServices()V
    .registers 1

    .line 81
    return-void
.end method

.method public startMtkStorageManagerService()Z
    .registers 2

    .line 90
    const/4 v0, 0x0

    return v0
.end method
