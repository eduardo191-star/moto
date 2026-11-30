.class public Lcom/mediatek/server/MtkSystemServiceFactory;
.super Ljava/lang/Object;
.source "MtkSystemServiceFactory.java"


# static fields
.field private static lock:Ljava/lang/Object;

.field private static sInstance:Lcom/mediatek/server/MtkSystemServiceFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 58
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/server/MtkSystemServiceFactory;->lock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/mediatek/server/MtkSystemServiceFactory;
    .registers 5

    .line 61
    sget-object v0, Lcom/mediatek/server/MtkSystemServiceFactory;->sInstance:Lcom/mediatek/server/MtkSystemServiceFactory;

    if-nez v0, :cond_42

    .line 62
    const-string v0, "com.mediatek.server.MtkSystemServiceFactoryImpl"

    .line 63
    .local v0, "className":Ljava/lang/String;
    const/4 v1, 0x0

    .line 65
    .local v1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_7
    sget-object v2, Lcom/mediatek/server/MtkSystemServer;->sClassLoader:Ldalvik/system/PathClassLoader;

    .line 66
    .local v2, "classLoader":Ldalvik/system/PathClassLoader;
    const/4 v3, 0x0

    invoke-static {v0, v3, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    move-object v1, v4

    .line 67
    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 68
    .local v4, "constructor":Ljava/lang/reflect/Constructor;
    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/server/MtkSystemServiceFactory;

    sput-object v3, Lcom/mediatek/server/MtkSystemServiceFactory;->sInstance:Lcom/mediatek/server/MtkSystemServiceFactory;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_1f} :catch_20

    .line 72
    .end local v2    # "classLoader":Ldalvik/system/PathClassLoader;
    .end local v4    # "constructor":Ljava/lang/reflect/Constructor;
    goto :goto_42

    .line 69
    :catch_20
    move-exception v2

    .line 70
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getInstance: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MtkSystemServiceFactory"

    invoke-static {v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    new-instance v3, Lcom/mediatek/server/MtkSystemServiceFactory;

    invoke-direct {v3}, Lcom/mediatek/server/MtkSystemServiceFactory;-><init>()V

    sput-object v3, Lcom/mediatek/server/MtkSystemServiceFactory;->sInstance:Lcom/mediatek/server/MtkSystemServiceFactory;

    .line 74
    .end local v0    # "className":Ljava/lang/String;
    .end local v1    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_42
    :goto_42
    sget-object v0, Lcom/mediatek/server/MtkSystemServiceFactory;->sInstance:Lcom/mediatek/server/MtkSystemServiceFactory;

    return-object v0
.end method


# virtual methods
.method public makeAmsExt()Lcom/mediatek/server/am/AmsExt;
    .registers 2

    .line 95
    new-instance v0, Lcom/mediatek/server/am/AmsExt;

    invoke-direct {v0}, Lcom/mediatek/server/am/AmsExt;-><init>()V

    return-object v0
.end method

.method public makeAnrManager()Lcom/mediatek/server/anr/AnrManager;
    .registers 2

    .line 78
    new-instance v0, Lcom/mediatek/server/anr/AnrManager;

    invoke-direct {v0}, Lcom/mediatek/server/anr/AnrManager;-><init>()V

    return-object v0
.end method

.method public makeAudioServiceExt()Lcom/mediatek/server/audio/AudioServiceExt;
    .registers 2

    .line 99
    new-instance v0, Lcom/mediatek/server/audio/AudioServiceExt;

    invoke-direct {v0}, Lcom/mediatek/server/audio/AudioServiceExt;-><init>()V

    return-object v0
.end method

.method public makeMtkPplManager()Lcom/mediatek/server/ppl/MtkPplManager;
    .registers 2

    .line 91
    new-instance v0, Lcom/mediatek/server/ppl/MtkPplManager;

    invoke-direct {v0}, Lcom/mediatek/server/ppl/MtkPplManager;-><init>()V

    return-object v0
.end method

.method public makeMtkShutdownThread()Lcom/android/server/power/ShutdownThread;
    .registers 2

    .line 86
    new-instance v0, Lcom/android/server/power/ShutdownThread;

    invoke-direct {v0}, Lcom/android/server/power/ShutdownThread;-><init>()V

    return-object v0
.end method

.method public makePmsExt()Lcom/mediatek/server/pm/PmsExt;
    .registers 2

    .line 107
    new-instance v0, Lcom/mediatek/server/pm/PmsExt;

    invoke-direct {v0}, Lcom/mediatek/server/pm/PmsExt;-><init>()V

    return-object v0
.end method

.method public makePowerHalManager()Lcom/mediatek/server/powerhal/PowerHalManager;
    .registers 2

    .line 82
    new-instance v0, Lcom/mediatek/server/powerhal/PowerHalManager;

    invoke-direct {v0}, Lcom/mediatek/server/powerhal/PowerHalManager;-><init>()V

    return-object v0
.end method

.method public makeWindowManagerDebugger()Lcom/mediatek/server/wm/WindowManagerDebugger;
    .registers 2

    .line 111
    new-instance v0, Lcom/mediatek/server/wm/WindowManagerDebugger;

    invoke-direct {v0}, Lcom/mediatek/server/wm/WindowManagerDebugger;-><init>()V

    return-object v0
.end method

.method public makeWmsExt()Lcom/mediatek/server/wm/WmsExt;
    .registers 2

    .line 103
    new-instance v0, Lcom/mediatek/server/wm/WmsExt;

    invoke-direct {v0}, Lcom/mediatek/server/wm/WmsExt;-><init>()V

    return-object v0
.end method
