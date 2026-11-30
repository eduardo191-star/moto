.class public abstract Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;
.super Ljava/lang/Object;
.source "UwbHwSwitchHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "UwbHwSwitchHelper"

.field private static sHwToggleExecutorService:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$1MdQ7asih1WrTq6JegvCGcPB-yY(Landroid/uwb/UwbManager;Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;)V
    .registers 2

    .line 154
    invoke-virtual {p0, p1}, Landroid/uwb/UwbManager;->unregisterAdapterStateCallback(Landroid/uwb/UwbManager$AdapterStateCallback;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public static disable(Landroid/content/Context;Landroid/content/AttributionSource;)Z
    .registers 3

    const/4 v0, 0x0

    .line 74
    invoke-static {p0, p1, v0}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->toggleUwbHw(Landroid/content/Context;Landroid/content/AttributionSource;Z)Z

    move-result p0

    return p0
.end method

.method public static enable(Landroid/content/Context;Landroid/content/AttributionSource;)Z
    .registers 3

    const/4 v0, 0x1

    .line 63
    invoke-static {p0, p1, v0}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->toggleUwbHw(Landroid/content/Context;Landroid/content/AttributionSource;Z)Z

    move-result p0

    return p0
.end method

.method private static toggleUwbHw(Landroid/content/Context;Landroid/content/AttributionSource;Z)Z
    .registers 11

    .line 102
    const-string v0, "Failed to toggle UWB hardware"

    sget-object v1, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->sHwToggleExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_c

    .line 103
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->sHwToggleExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 106
    :cond_c
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x23

    const/4 v3, 0x1

    if-ge v1, v2, :cond_14

    return v3

    .line 109
    :cond_14
    new-instance v1, Landroid/content/ContextParams$Builder;

    invoke-direct {v1}, Landroid/content/ContextParams$Builder;-><init>()V

    .line 112
    invoke-virtual {v1, p1}, Landroid/content/ContextParams$Builder;->setNextAttributionSource(Landroid/content/AttributionSource;)Landroid/content/ContextParams$Builder;

    move-result-object p1

    .line 113
    invoke-virtual {p1}, Landroid/content/ContextParams$Builder;->build()Landroid/content/ContextParams;

    move-result-object p1

    .line 110
    invoke-virtual {p0, p1}, Landroid/content/Context;->createContext(Landroid/content/ContextParams;)Landroid/content/Context;

    move-result-object p0

    .line 114
    const-class p1, Landroid/uwb/UwbManager;

    .line 115
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/uwb/UwbManager;

    .line 116
    invoke-virtual {p0}, Landroid/uwb/UwbManager;->getAdapterState()I

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_3c

    .line 118
    sget-object p0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->TAG:Ljava/lang/String;

    const-string p1, "User has disabled UWB"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 122
    :cond_3c
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    .line 125
    :try_start_43
    invoke-virtual {p0}, Landroid/uwb/UwbManager;->isUwbHwIdleTurnOffEnabled()Z

    move-result v6

    if-nez v6, :cond_5f

    .line 127
    sget-object p2, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->TAG:Ljava/lang/String;

    const-string v2, "Device does not support hw_idle turn off"

    invoke-static {p2, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_50
    .catch Ljava/lang/IllegalArgumentException; {:try_start_43 .. :try_end_50} :catch_a4
    .catch Ljava/lang/InterruptedException; {:try_start_43 .. :try_end_50} :catch_a4
    .catchall {:try_start_43 .. :try_end_50} :catchall_5d

    if-ne p1, v4, :cond_5c

    .line 153
    sget-object p1, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->sHwToggleExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, v5}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;-><init>(Landroid/uwb/UwbManager;Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_5c
    return v1

    :catchall_5d
    move-exception p2

    goto :goto_b6

    :cond_5f
    if-ne p1, v4, :cond_76

    .line 132
    :try_start_61
    new-instance v6, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;

    .line 135
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v6, v2, v7}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;-><init>(Ljava/util/concurrent/CountDownLatch;Ljava/lang/Integer;)V
    :try_end_6a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_61 .. :try_end_6a} :catch_a4
    .catch Ljava/lang/InterruptedException; {:try_start_61 .. :try_end_6a} :catch_a4
    .catchall {:try_start_61 .. :try_end_6a} :catchall_5d

    .line 136
    :try_start_6a
    sget-object v5, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->sHwToggleExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-virtual {p0, v5, v6}, Landroid/uwb/UwbManager;->registerAdapterStateCallback(Ljava/util/concurrent/Executor;Landroid/uwb/UwbManager$AdapterStateCallback;)V
    :try_end_6f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6a .. :try_end_6f} :catch_74
    .catch Ljava/lang/InterruptedException; {:try_start_6a .. :try_end_6f} :catch_74
    .catchall {:try_start_6a .. :try_end_6f} :catchall_71

    move-object v5, v6

    goto :goto_76

    :catchall_71
    move-exception p2

    move-object v5, v6

    goto :goto_b6

    :catch_74
    move-object v5, v6

    goto :goto_a4

    .line 139
    :cond_76
    :goto_76
    :try_start_76
    invoke-virtual {p0, p2}, Landroid/uwb/UwbManager;->requestUwbHwEnabled(Z)V

    if-ne p1, v4, :cond_97

    .line 141
    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x7d0

    invoke-virtual {v2, v6, v7, p2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p2

    if-nez p2, :cond_97

    .line 142
    sget-object p2, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->TAG:Ljava/lang/String;

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_76 .. :try_end_8a} :catch_a4
    .catch Ljava/lang/InterruptedException; {:try_start_76 .. :try_end_8a} :catch_a4
    .catchall {:try_start_76 .. :try_end_8a} :catchall_5d

    if-ne p1, v4, :cond_96

    .line 153
    sget-object p1, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->sHwToggleExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, v5}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;-><init>(Landroid/uwb/UwbManager;Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_96
    return v1

    :cond_97
    if-ne p1, v4, :cond_a3

    sget-object p1, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->sHwToggleExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, v5}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;-><init>(Landroid/uwb/UwbManager;Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_a3
    return v3

    .line 148
    :catch_a4
    :goto_a4
    :try_start_a4
    sget-object p2, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->TAG:Ljava/lang/String;

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a9
    .catchall {:try_start_a4 .. :try_end_a9} :catchall_5d

    if-ne p1, v4, :cond_b5

    .line 153
    sget-object p1, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->sHwToggleExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, v5}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;-><init>(Landroid/uwb/UwbManager;Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_b5
    return v1

    :goto_b6
    if-ne p1, v4, :cond_c2

    sget-object p1, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper;->sHwToggleExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v5}, Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$$ExternalSyntheticLambda0;-><init>(Landroid/uwb/UwbManager;Lcom/android/ranging/uwb/backend/internal/UwbHwSwitchHelper$AdapterStateCallback;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 157
    :cond_c2
    throw p2
.end method
