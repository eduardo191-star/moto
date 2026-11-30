.class Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;
.super Landroid/os/UEventObserver;
.source "CpuLoadingObserver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/cpuloading/CpuLoadingObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MyUEventObserver"
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 328
    invoke-direct {p0}, Landroid/os/UEventObserver;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$onUEvent$0(ILjava/lang/Object;Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;)V
    .registers 6
    .param p0, "cpuToRelease"    # I
    .param p1, "k"    # Ljava/lang/Object;
    .param p2, "v"    # Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;

    .line 352
    invoke-static {}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->-$$Nest$sfgetmDuraSpeedObj()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_f

    .line 353
    invoke-static {}, Lcom/journey/system/JourneyCustomFeature;->isDuraSpeedCpuTriggerEnable()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_10

    :cond_d
    const/4 v0, 0x0

    goto :goto_11

    .line 354
    :cond_f
    nop

    :goto_10
    move-object v0, p2

    :goto_11
    nop

    .line 356
    .local v0, "obs":Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;
    if-eqz v0, :cond_2f

    .line 357
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Notify high cpu loading to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CpuLoadingObserver"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    invoke-interface {v0, p0}, Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;->onHighCpuLoading(I)V

    .line 360
    :cond_2f
    return-void
.end method


# virtual methods
.method public blacklist onUEvent(Landroid/os/UEventObserver$UEvent;)V
    .registers 10
    .param p1, "event"    # Landroid/os/UEventObserver$UEvent;

    .line 331
    const-string v0, "over"

    invoke-virtual {p1, v0}, Landroid/os/UEventObserver$UEvent;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 332
    .local v0, "over":Ljava/lang/String;
    const-string v1, "specify_over"

    invoke-virtual {p1, v1}, Landroid/os/UEventObserver$UEvent;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 333
    .local v1, "specify_over":Ljava/lang/String;
    const-string v2, "cpu_cores_over"

    invoke-virtual {p1, v2}, Landroid/os/UEventObserver$UEvent;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 334
    .local v2, "cpu_cores_over":Ljava/lang/String;
    const-string v3, "CpuLoadingObserver"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ver:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " specify_over:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " cpu_cores_over:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    const/4 v3, 0x0

    .line 337
    .local v3, "release":I
    if-eqz v0, :cond_4b

    const-string v4, "1"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4b

    .line 338
    const/4 v3, -0x1

    goto :goto_68

    .line 339
    :cond_4b
    if-eqz v1, :cond_5a

    const-string v4, "1"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5a

    .line 340
    invoke-static {}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->-$$Nest$sfgetSPECIFY_RELEASE_TARGET()I

    move-result v3

    goto :goto_68

    .line 341
    :cond_5a
    if-eqz v2, :cond_68

    const-string v4, "1"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_68

    .line 342
    invoke-static {}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->-$$Nest$sfgetSPECIFY_RELEASE_TARGET()I

    move-result v3

    .line 345
    :cond_68
    :goto_68
    if-nez v3, :cond_6b

    .line 346
    return-void

    .line 349
    :cond_6b
    move v4, v3

    .line 350
    .local v4, "cpuToRelease":I
    invoke-static {}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->-$$Nest$sfgetmObservers()Ljava/util/Map;

    move-result-object v5

    monitor-enter v5

    .line 351
    :try_start_71
    invoke-static {}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->-$$Nest$sfgetmObservers()Ljava/util/Map;

    move-result-object v6

    new-instance v7, Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver$$ExternalSyntheticLambda0;

    invoke-direct {v7, v4}, Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-interface {v6, v7}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 361
    monitor-exit v5

    .line 362
    return-void

    .line 361
    :catchall_7f
    move-exception v6

    monitor-exit v5
    :try_end_81
    .catchall {:try_start_71 .. :try_end_81} :catchall_7f

    throw v6
.end method
