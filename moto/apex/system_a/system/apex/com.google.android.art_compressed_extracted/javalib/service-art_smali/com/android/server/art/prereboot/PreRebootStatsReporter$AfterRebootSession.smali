.class public Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;
.super Ljava/lang/Object;
.source "PreRebootStatsReporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/prereboot/PreRebootStatsReporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AfterRebootSession"
.end annotation


# instance fields
.field private mArtifactsAgeMillis:J

.field private mArtifactsEndStatus:I

.field private mExpectFound:Z

.field private mPackagesWithArtifacts:Ljava/util/Set;

.field final synthetic this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;


# direct methods
.method public static synthetic $r8$lambda$DJ9WJa17yICX2qPxMAA7l0F7Kd0(Lcom/android/server/art/model/DexoptStatus;)Z
    .registers 1

    .line 244
    invoke-static {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$smhasUsablePreRebootArtifacts(Lcom/android/server/art/model/DexoptStatus;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$pWJ4QWVNiExXWuZ2FLQKfaiiH-Q(Ljava/lang/Throwable;)Ljava/lang/Void;
    .registers 2

    .line 215
    const-string v0, "Failed to report stats"

    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sA7XBBYqSLmZxPO42IxXuTvKgrQ(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/art/model/DexoptStatus;
    .registers 3

    .line 242
    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/ArtManagerLocal;->getDexoptStatus(Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;Ljava/lang/String;)Lcom/android/server/art/model/DexoptStatus;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)V
    .registers 4

    .line 192
    iput-object p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mPackagesWithArtifacts:Ljava/util/Set;

    const/4 p1, 0x0

    .line 194
    iput p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mArtifactsEndStatus:I

    const-wide/16 v0, 0x0

    .line 195
    iput-wide v0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mArtifactsAgeMillis:J

    const/4 p1, 0x1

    .line 196
    iput-boolean p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mExpectFound:Z

    return-void
.end method


# virtual methods
.method public recordArtifactsEndStatus(IJ)V
    .registers 4

    .line 203
    iput p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mArtifactsEndStatus:I

    .line 204
    iput-wide p2, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mArtifactsAgeMillis:J

    return-void
.end method

.method public recordPackageWithArtifacts(Ljava/lang/String;)V
    .registers 2

    .line 199
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mPackagesWithArtifacts:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public report()V
    .registers 23

    move-object/from16 v0, p0

    .line 221
    iget v1, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mArtifactsEndStatus:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_a

    move v1, v2

    goto :goto_b

    :cond_a
    move v1, v3

    :goto_b
    invoke-static {v1}, Lcom/android/server/art/Utils;->check(Z)V

    .line 223
    iget-object v1, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    iget-boolean v4, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mExpectFound:Z

    invoke-static {v1, v4}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$mload(Lcom/android/server/art/prereboot/PreRebootStatsReporter;Z)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v1

    .line 224
    iget-object v4, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    invoke-static {v4}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$mdelete(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)V

    .line 226
    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getStatus()Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v4

    sget-object v5, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$Status;

    if-ne v4, v5, :cond_24

    return-void

    .line 231
    :cond_24
    iget-object v4, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    invoke-static {v4}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$fgetmInjector(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;->getArtManagerLocal()Lcom/android/server/art/ArtManagerLocal;

    move-result-object v4

    .line 234
    iget v5, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mArtifactsEndStatus:I

    if-ne v5, v2, :cond_8f

    .line 237
    iget-object v2, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    invoke-static {v2}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$fgetmInjector(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/server/pm/PackageManagerLocal;->withFilteredSnapshot()Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;

    move-result-object v2

    .line 238
    :try_start_40
    iget-object v5, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    invoke-static {v5}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$fgetmInjector(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;->createArtdPin()Lcom/android/server/art/ArtdRefCache$Pin;

    move-result-object v5
    :try_end_4a
    .catchall {:try_start_40 .. :try_end_4a} :catchall_6d

    .line 239
    :try_start_4a
    iget-object v6, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mPackagesWithArtifacts:Ljava/util/Set;

    .line 240
    invoke-interface {v6}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v6

    new-instance v7, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda2;

    invoke-direct {v7, v4, v2}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/art/ArtManagerLocal;Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;)V

    .line 241
    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v6, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda3;

    invoke-direct {v6}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda3;-><init>()V

    .line 244
    invoke-interface {v4, v6}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v4

    .line 245
    invoke-interface {v4}, Ljava/util/stream/Stream;->count()J

    move-result-wide v6
    :try_end_66
    .catchall {:try_start_4a .. :try_end_66} :catchall_77

    long-to-int v4, v6

    if-eqz v5, :cond_70

    .line 246
    :try_start_69
    invoke-virtual {v5}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_6d

    goto :goto_70

    :catchall_6d
    move-exception v0

    move-object v1, v0

    goto :goto_84

    :cond_70
    :goto_70
    if-eqz v2, :cond_75

    invoke-interface {v2}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V

    :cond_75
    move v14, v4

    goto :goto_90

    :catchall_77
    move-exception v0

    move-object v1, v0

    if-eqz v5, :cond_83

    .line 237
    :try_start_7b
    invoke-virtual {v5}, Lcom/android/server/art/ArtdRefCache$Pin;->close()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_7f

    goto :goto_83

    :catchall_7f
    move-exception v0

    :try_start_80
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_83
    :goto_83
    throw v1
    :try_end_84
    .catchall {:try_start_80 .. :try_end_84} :catchall_6d

    :goto_84
    if-eqz v2, :cond_8e

    :try_start_86
    invoke-interface {v2}, Lcom/android/server/pm/PackageManagerLocal$FilteredSnapshot;->close()V
    :try_end_89
    .catchall {:try_start_86 .. :try_end_89} :catchall_8a

    goto :goto_8e

    :catchall_8a
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8e
    :goto_8e
    throw v1

    :cond_8f
    move v14, v3

    .line 249
    :goto_90
    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getJobRunsList()Ljava/util/List;

    move-result-object v2

    .line 252
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const-wide/16 v5, 0x0

    move-wide v7, v5

    :goto_9b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-wide/16 v10, -0x1

    if-eqz v9, :cond_be

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    .line 253
    invoke-virtual {v9}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->getJobEndedTimestampMillis()J

    move-result-wide v12

    cmp-long v12, v12, v5

    if-nez v12, :cond_b3

    move-wide v7, v10

    goto :goto_be

    .line 258
    :cond_b3
    invoke-virtual {v9}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->getJobEndedTimestampMillis()J

    move-result-wide v10

    invoke-virtual {v9}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->getJobStartedTimestampMillis()J

    move-result-wide v12

    sub-long/2addr v10, v12

    add-long/2addr v7, v10

    goto :goto_9b

    .line 260
    :cond_be
    :goto_be
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_c5

    move-wide v7, v10

    .line 264
    :cond_c5
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_e3

    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getJobScheduledTimestampMillis()J

    move-result-wide v12

    cmp-long v4, v12, v5

    if-lez v4, :cond_e3

    .line 265
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    invoke-virtual {v3}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->getJobStartedTimestampMillis()J

    move-result-wide v3

    .line 266
    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getJobScheduledTimestampMillis()J

    move-result-wide v5

    sub-long v10, v3, v5

    :cond_e3
    move-wide v11, v10

    .line 269
    iget-object v3, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    invoke-static {v3}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$fgetmInjector(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    move-result-object v3

    .line 270
    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getStatus()Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->getStatusForStatsd(Lcom/android/server/art/proto/PreRebootStats$Status;)I

    move-result v4

    .line 271
    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getOptimizedPackageCount()I

    move-result v5

    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getFailedPackageCount()I

    move-result v6

    move-wide v9, v7

    .line 272
    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getSkippedPackageCount()I

    move-result v7

    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getTotalPackageCount()I

    move-result v8

    iget-object v13, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mPackagesWithArtifacts:Ljava/util/Set;

    .line 273
    invoke-interface {v13}, Ljava/util/Set;->size()I

    move-result v13

    .line 274
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v15

    .line 275
    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getPackagesWithArtifactsBeforeRebootCount()I

    move-result v16

    .line 276
    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getJobType()Lcom/android/server/art/proto/PreRebootStats$JobType;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$smgetJobTypeForStatsd(Lcom/android/server/art/proto/PreRebootStats$JobType;)I

    move-result v17

    .line 277
    invoke-virtual {v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getFailureReason()Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$smgetFailureReasonForStatsd(Lcom/android/server/art/proto/PreRebootStats$FailureReason;)I

    move-result v18

    iget v1, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mArtifactsEndStatus:I

    move/from16 v19, v1

    iget-wide v0, v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mArtifactsAgeMillis:J

    move-object v2, v3

    const/16 v3, 0x373

    move-wide/from16 v20, v0

    .line 269
    invoke-virtual/range {v2 .. v21}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;->writeStats(IIIIIIJJIIIIIIIJ)V

    return-void
.end method

.method public reportAsync()V
    .registers 2

    .line 212
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    new-instance v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;)V

    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->this$0:Lcom/android/server/art/prereboot/PreRebootStatsReporter;

    invoke-static {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->-$$Nest$fgetmInjector(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    move-result-object p0

    .line 213
    invoke-virtual {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object p0

    invoke-static {v0, p0}, Ljava/util/concurrent/CompletableFuture;->runAsync(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession$$ExternalSyntheticLambda1;-><init>()V

    .line 214
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->exceptionally(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    return-void
.end method

.method public setExpectFound(Z)V
    .registers 2

    .line 208
    iput-boolean p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;->mExpectFound:Z

    return-void
.end method
