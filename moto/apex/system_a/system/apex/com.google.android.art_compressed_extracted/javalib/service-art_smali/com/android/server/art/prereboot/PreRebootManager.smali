.class public Lcom/android/server/art/prereboot/PreRebootManager;
.super Ljava/lang/Object;
.source "PreRebootManager.java"


# direct methods
.method public static synthetic $r8$lambda$AmivCf5LdtM8aw7G0cfGGTQfqZg(Lcom/android/server/art/prereboot/PreRebootManager;Ljava/util/List;Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;Lcom/android/server/art/model/OperationProgress;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/prereboot/PreRebootManager;->lambda$run$0(Ljava/util/List;Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;Lcom/android/server/art/model/OperationProgress;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KMZ3vbVlPyxf9qJ1pkMpLuNQsVk(Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;)Z
    .registers 1

    .line 154
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getExtendedStatusFlags()I

    move-result p0

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private hasExistingArtifacts(Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Z
    .registers 2

    .line 153
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getDexContainerFileDexoptResults()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/android/server/art/prereboot/PreRebootManager$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/android/server/art/prereboot/PreRebootManager$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$run$0(Ljava/util/List;Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;Lcom/android/server/art/model/OperationProgress;)V
    .registers 16

    .line 96
    invoke-virtual {p3}, Lcom/android/server/art/model/OperationProgress;->getLastPackageDexoptResult()Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 100
    :cond_7
    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getStatus()I

    move-result v1

    const/16 v2, 0xa

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq v1, v2, :cond_60

    const/16 v2, 0x14

    if-eq v1, v2, :cond_4d

    const/16 v2, 0x1e

    if-eq v1, v2, :cond_3a

    const/16 v2, 0x28

    if-ne v1, v2, :cond_1f

    goto :goto_8b

    .line 117
    :cond_1f
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Unknown status: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getStatus()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 112
    :cond_3a
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v4, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_8b

    .line 109
    :cond_4d
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v5, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_8b

    .line 102
    :cond_60
    invoke-direct {p0, v0}, Lcom/android/server/art/prereboot/PreRebootManager;->hasExistingArtifacts(Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Z

    move-result v1

    if-eqz v1, :cond_79

    .line 103
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v5, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_8b

    .line 105
    :cond_79
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v3, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 119
    :goto_8b
    invoke-direct {p0, v0}, Lcom/android/server/art/prereboot/PreRebootManager;->hasExistingArtifacts(Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Z

    move-result p0

    const/4 v1, 0x3

    if-nez p0, :cond_98

    invoke-virtual {v0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->hasUpdatedArtifacts()Z

    move-result p0

    if-eqz p0, :cond_aa

    .line 120
    :cond_98
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    add-int/2addr p0, v5

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, v1, p0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 123
    :cond_aa
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 124
    invoke-virtual {p3}, Lcom/android/server/art/model/OperationProgress;->getTotal()I

    move-result v10

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v11

    move-object v6, p2

    .line 123
    invoke-virtual/range {v6 .. v11}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;->recordProgress(IIIII)V

    return-void
.end method


# virtual methods
.method public run(Landroid/os/ArtModuleServiceManager;Landroid/content/Context;Landroid/os/CancellationSignal;)V
    .registers 11

    .line 69
    const-class v0, Lcom/android/server/pm/PackageManagerLocal;

    .line 70
    invoke-static {v0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/PackageManagerLocal;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v0, Lcom/android/server/pm/PackageManagerLocal;

    .line 71
    invoke-interface {v0}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v5

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    .line 72
    :try_start_16
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/art/prereboot/PreRebootManager;->run(Landroid/os/ArtModuleServiceManager;Landroid/content/Context;Landroid/os/CancellationSignal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;[B)V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1f

    if-eqz v5, :cond_1e

    .line 74
    invoke-interface {v5}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V

    :cond_1e
    return-void

    :catchall_1f
    move-exception v0

    move-object p0, v0

    if-eqz v5, :cond_2c

    .line 71
    :try_start_23
    invoke-interface {v5}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    goto :goto_2c

    :catchall_27
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2c
    :goto_2c
    throw p0
.end method

.method public run(Landroid/os/ArtModuleServiceManager;Landroid/content/Context;Landroid/os/CancellationSignal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;[B)V
    .registers 17

    .line 81
    const-string v1, "Interrupted"

    const/4 v0, 0x0

    .line 92
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 81
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v6

    const-wide/16 v9, 0x5

    .line 83
    :try_start_d
    invoke-static/range {p1 .. p3}, Lcom/android/server/art/prereboot/PreRebootGlobalInjector;->init(Landroid/os/ArtModuleServiceManager;Landroid/content/Context;Landroid/os/CancellationSignal;)Z

    move-result p1
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_52

    if-nez p1, :cond_29

    .line 141
    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtdRefCache;->reset()V

    .line 142
    invoke-interface {v6}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 145
    :try_start_1d
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v6, v9, v10, p0}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_22
    .catch Ljava/lang/InterruptedException; {:try_start_1d .. :try_end_22} :catch_23

    return-void

    :catch_23
    move-exception v0

    move-object p0, v0

    .line 147
    invoke-static {v1, p0}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 87
    :cond_29
    :try_start_29
    new-instance v2, Lcom/android/server/art/ArtManagerLocal;

    invoke-direct {v2, p2}, Lcom/android/server/art/ArtManagerLocal;-><init>(Landroid/content/Context;)V

    .line 89
    new-instance p1, Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;

    new-instance p2, Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    invoke-direct {p2}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;-><init>()V

    invoke-direct {p1, p2}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;-><init>(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)V

    .line 92
    new-instance p2, Ljava/util/ArrayList;

    invoke-static {v0, v0, v0, v0}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 95
    new-instance v0, Lcom/android/server/art/prereboot/PreRebootManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p1}, Lcom/android/server/art/prereboot/PreRebootManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/prereboot/PreRebootManager;Ljava/util/List;Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;)V
    :try_end_46
    .catchall {:try_start_29 .. :try_end_46} :catchall_52

    if-eqz p5, :cond_5d

    .line 131
    :try_start_48
    invoke-static/range {p5 .. p5}, Lcom/android/server/art/proto/BatchDexoptParamsProto;->parseFrom([B)Lcom/android/server/art/proto/BatchDexoptParamsProto;

    move-result-object p0

    .line 130
    invoke-static {p0}, Lcom/android/server/art/model/BatchDexoptParams;->fromProto(Lcom/android/server/art/proto/BatchDexoptParamsProto;)Lcom/android/server/art/model/BatchDexoptParams;

    move-result-object p0
    :try_end_50
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException; {:try_start_48 .. :try_end_50} :catch_55
    .catchall {:try_start_48 .. :try_end_50} :catchall_52

    :goto_50
    move-object v8, p0

    goto :goto_5f

    :catchall_52
    move-exception v0

    move-object p0, v0

    goto :goto_85

    :catch_55
    move-exception v0

    move-object p0, v0

    .line 134
    :try_start_57
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_5d
    const/4 p0, 0x0

    goto :goto_50

    .line 137
    :goto_5f
    const-string v4, "ab-ota"

    const/4 p0, 0x1

    .line 139
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0, v0}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    move-object v5, p3

    move-object v3, p4

    .line 137
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/art/ArtManagerLocal;->dexoptPackagesWithParams(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/Map;Lcom/android/server/art/model/BatchDexoptParams;)Ljava/util/Map;
    :try_end_6f
    .catchall {:try_start_57 .. :try_end_6f} :catchall_52

    .line 141
    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/ArtdRefCache;->reset()V

    .line 142
    invoke-interface {v6}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 145
    :try_start_79
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v6, v9, v10, p0}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_7e
    .catch Ljava/lang/InterruptedException; {:try_start_79 .. :try_end_7e} :catch_7f

    return-void

    :catch_7f
    move-exception v0

    move-object p0, v0

    .line 147
    invoke-static {v1, p0}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 141
    :goto_85
    invoke-static {}, Lcom/android/server/art/ArtdRefCache;->getInstance()Lcom/android/server/art/ArtdRefCache;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/art/ArtdRefCache;->reset()V

    .line 142
    invoke-interface {v6}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 145
    :try_start_8f
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v6, v9, v10, p1}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_94
    .catch Ljava/lang/InterruptedException; {:try_start_8f .. :try_end_94} :catch_95

    goto :goto_9a

    :catch_95
    move-exception v0

    move-object p1, v0

    .line 147
    invoke-static {v1, p1}, Lcom/android/server/art/AsLog;->wtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 149
    :goto_9a
    throw p0
.end method
