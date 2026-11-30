.class public Lcom/android/server/art/prereboot/PreRebootStatsReporter;
.super Ljava/lang/Object;
.source "PreRebootStatsReporter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;,
        Lcom/android/server/art/prereboot/PreRebootStatsReporter$AfterRebootSession;,
        Lcom/android/server/art/prereboot/PreRebootStatsReporter$ProgressSession;
    }
.end annotation


# instance fields
.field private final mInjector:Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;


# direct methods
.method public static synthetic $r8$lambda$QVypAbGJwB0JfZASHGKWy4eyBYo(Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;)Z
    .registers 2

    .line 335
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getCompilationReason()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ab-ota"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmInjector(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->mInjector:Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdelete(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->delete()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mload(Lcom/android/server/art/prereboot/PreRebootStatsReporter;)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->load()Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mload(Lcom/android/server/art/prereboot/PreRebootStatsReporter;Z)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->load(Z)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msave(Lcom/android/server/art/prereboot/PreRebootStatsReporter;Lcom/android/server/art/proto/PreRebootStats$Builder;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->save(Lcom/android/server/art/proto/PreRebootStats$Builder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetFailureReasonForStatsd(Lcom/android/server/art/proto/PreRebootStats$FailureReason;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->getFailureReasonForStatsd(Lcom/android/server/art/proto/PreRebootStats$FailureReason;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetJobTypeForStatsd(Lcom/android/server/art/proto/PreRebootStats$JobType;)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->getJobTypeForStatsd(Lcom/android/server/art/proto/PreRebootStats$JobType;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smhasUsablePreRebootArtifacts(Lcom/android/server/art/model/DexoptStatus;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->hasUsablePreRebootArtifacts(Lcom/android/server/art/model/DexoptStatus;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 93
    new-instance v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    invoke-direct {v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;-><init>(Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;)V
    .registers 2

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->mInjector:Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    return-void
.end method

.method private delete()V
    .registers 2

    .line 376
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->mInjector:Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;->getFilename()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/server/art/Utils;->deleteIfExistsSafe(Ljava/io/File;)V

    return-void
.end method

.method private static getFailureReasonForStatsd(Lcom/android/server/art/proto/PreRebootStats$FailureReason;)I
    .registers 4

    .line 316
    sget-object v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$FailureReason:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_32

    const/4 v2, 0x2

    if-eq v0, v2, :cond_31

    const/4 v1, 0x3

    if-eq v0, v1, :cond_30

    const/4 v2, 0x4

    if-ne v0, v2, :cond_15

    return v1

    .line 326
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown failure reason: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 327
    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->getNumber()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_30
    return v2

    :cond_31
    return v1

    :cond_32
    const/4 p0, 0x0

    return p0
.end method

.method private static getJobTypeForStatsd(Lcom/android/server/art/proto/PreRebootStats$JobType;)I
    .registers 4

    .line 305
    sget-object v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$JobType:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2e

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2d

    const/4 v1, 0x3

    if-ne v0, v1, :cond_12

    return v2

    .line 311
    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown job type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats$JobType;->getNumber()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2d
    return v1

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method

.method public static getStatusForStatsd(Lcom/android/server/art/proto/PreRebootStats$Status;)I
    .registers 4

    .line 284
    sget-object v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$1;->$SwitchMap$com$android$server$art$proto$PreRebootStats$Status:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_3a

    .line 300
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown status: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/art/proto/PreRebootStats$Status;->getNumber()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_26
    const/16 p0, 0x8

    return p0

    :pswitch_29
    const/4 p0, 0x7

    return p0

    :pswitch_2b
    const/4 p0, 0x6

    return p0

    :pswitch_2d
    const/4 p0, 0x4

    return p0

    :pswitch_2f
    const/4 p0, 0x3

    return p0

    :pswitch_31
    const/4 p0, 0x2

    return p0

    :pswitch_33
    const/4 p0, 0x5

    return p0

    :pswitch_35
    const/4 p0, 0x1

    return p0

    :pswitch_37
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_3a
    .packed-switch 0x1
        :pswitch_37
        :pswitch_35
        :pswitch_33
        :pswitch_31
        :pswitch_2f
        :pswitch_2d
        :pswitch_2b
        :pswitch_29
        :pswitch_26
    .end packed-switch
.end method

.method private static hasUsablePreRebootArtifacts(Lcom/android/server/art/model/DexoptStatus;)Z
    .registers 2

    .line 334
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptStatus;->getDexContainerFileDexoptStatuses()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/art/prereboot/PreRebootStatsReporter$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private load()Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 2

    const/4 v0, 0x1

    .line 341
    invoke-direct {p0, v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->load(Z)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object p0

    return-object p0
.end method

.method private load(Z)Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 4

    .line 346
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats;->newBuilder()Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v0

    .line 347
    :try_start_4
    new-instance v1, Ljava/io/FileInputStream;

    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->mInjector:Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;->getFilename()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_f} :catch_16

    .line 348
    :try_start_f
    invoke-virtual {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;->mergeFrom(Ljava/io/InputStream;)Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite$Builder;
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_18

    .line 349
    :try_start_12
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_15} :catch_16

    return-object v0

    :catch_16
    move-exception p0

    goto :goto_22

    :catchall_18
    move-exception p0

    .line 347
    :try_start_19
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_1d

    goto :goto_21

    :catchall_1d
    move-exception v1

    :try_start_1e
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_21
    throw p0
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_22} :catch_16

    :goto_22
    if-nez p1, :cond_28

    .line 351
    instance-of p1, p0, Ljava/io/FileNotFoundException;

    if-nez p1, :cond_2d

    .line 352
    :cond_28
    const-string p1, "Failed to load pre-reboot stats"

    invoke-static {p1, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2d
    return-object v0
.end method

.method private save(Lcom/android/server/art/proto/PreRebootStats$Builder;)V
    .registers 6

    .line 359
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->mInjector:Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    invoke-virtual {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;->getFilename()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 362
    :try_start_c
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-static {v1, p0, v2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 363
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_21} :catch_4b
    .catchall {:try_start_c .. :try_end_21} :catchall_49

    .line 364
    :try_start_21
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->writeTo(Ljava/io/OutputStream;)V
    :try_end_2a
    .catchall {:try_start_21 .. :try_end_2a} :catchall_4d

    .line 365
    :try_start_2a
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 366
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/nio/file/CopyOption;

    sget-object v2, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-static {p1, v0, v1}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_45
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_45} :catch_4b
    .catchall {:try_start_2a .. :try_end_45} :catchall_49

    .line 371
    invoke-static {p0}, Lcom/android/server/art/Utils;->deleteIfExistsSafe(Ljava/io/File;)V

    return-void

    :catchall_49
    move-exception p1

    goto :goto_60

    :catch_4b
    move-exception p1

    goto :goto_57

    :catchall_4d
    move-exception p1

    .line 363
    :try_start_4e
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    goto :goto_56

    :catchall_52
    move-exception v0

    :try_start_53
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_56
    throw p1
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_57} :catch_4b
    .catchall {:try_start_53 .. :try_end_57} :catchall_49

    .line 369
    :goto_57
    :try_start_57
    const-string v0, "Failed to save pre-reboot stats"

    invoke-static {v0, p1}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_5c
    .catchall {:try_start_57 .. :try_end_5c} :catchall_49

    .line 371
    invoke-static {p0}, Lcom/android/server/art/Utils;->deleteIfExistsSafe(Ljava/io/File;)V

    return-void

    :goto_60
    invoke-static {p0}, Lcom/android/server/art/Utils;->deleteIfExistsSafe(Ljava/io/File;)V

    .line 372
    throw p1
.end method


# virtual methods
.method public recordJobEnded(Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;)V
    .registers 11

    .line 166
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->load()Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v0

    .line 167
    invoke-virtual {v0}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getStatus()Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v1

    sget-object v2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$Status;

    if-ne v1, v2, :cond_d

    return-void

    .line 172
    :cond_d
    invoke-virtual {v0}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getJobRunsList()Ljava/util/List;

    move-result-object v1

    .line 173
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lez v2, :cond_1b

    move v2, v4

    goto :goto_1c

    :cond_1b
    move v2, v3

    :goto_1c
    invoke-static {v2}, Lcom/android/server/art/Utils;->check(Z)V

    .line 174
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v4

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    .line 175
    invoke-virtual {v2}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->getJobEndedTimestampMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-nez v5, :cond_36

    move v5, v4

    goto :goto_37

    :cond_36
    move v5, v3

    :goto_37
    invoke-static {v5}, Lcom/android/server/art/Utils;->check(Z)V

    .line 177
    invoke-static {v2}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->newBuilder(Lcom/android/server/art/proto/PreRebootStats$JobRun;)Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;

    move-result-object v2

    iget-object v5, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->mInjector:Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    .line 178
    invoke-virtual {v5}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;->getCurrentTimeMillis()J

    move-result-wide v5

    .line 177
    invoke-virtual {v2, v5, v6}, Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;->setJobEndedTimestampMillis(J)Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;

    move-result-object v2

    .line 180
    invoke-virtual {p1}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->status()Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v5

    sget-object v6, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FINISHED:Lcom/android/server/art/proto/PreRebootStats$Status;

    if-eq v5, v6, :cond_60

    .line 181
    invoke-virtual {p1}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->status()Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v5

    sget-object v6, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    if-eq v5, v6, :cond_60

    .line 182
    invoke-virtual {p1}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->status()Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v5

    sget-object v6, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_ABORTED_SYSTEM_REQUIREMENTS:Lcom/android/server/art/proto/PreRebootStats$Status;

    if-ne v5, v6, :cond_61

    :cond_60
    move v3, v4

    .line 180
    :cond_61
    invoke-static {v3}, Lcom/android/server/art/Utils;->check(Z)V

    .line 184
    invoke-virtual {p1}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->status()Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setStatus(Lcom/android/server/art/proto/PreRebootStats$Status;)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v3

    .line 185
    invoke-virtual {p1}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->status()Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v5

    sget-object v6, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_FAILED:Lcom/android/server/art/proto/PreRebootStats$Status;

    if-ne v5, v6, :cond_79

    .line 186
    invoke-virtual {p1}, Lcom/android/server/art/prereboot/PreRebootDriver$PreRebootResult;->failureReason()Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    move-result-object p1

    goto :goto_7b

    .line 187
    :cond_79
    sget-object p1, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->FAILURE_UNSPECIFIED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    .line 185
    :goto_7b
    invoke-virtual {v3, p1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setFailureReason(Lcom/android/server/art/proto/PreRebootStats$FailureReason;)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object p1

    .line 188
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v4

    invoke-virtual {p1, v1, v2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setJobRuns(ILcom/android/server/art/proto/PreRebootStats$JobRun$Builder;)Lcom/android/server/art/proto/PreRebootStats$Builder;

    .line 189
    invoke-direct {p0, v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->save(Lcom/android/server/art/proto/PreRebootStats$Builder;)V

    return-void
.end method

.method public recordJobNotScheduled(Lcom/android/server/art/proto/PreRebootStats$Status;Z)V
    .registers 4

    .line 114
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_DISABLED:Lcom/android/server/art/proto/PreRebootStats$Status;

    if-eq p1, v0, :cond_b

    sget-object v0, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_NOT_SCHEDULED_JOB_SCHEDULER:Lcom/android/server/art/proto/PreRebootStats$Status;

    if-ne p1, v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    .line 116
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats;->newBuilder()Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v0

    .line 117
    invoke-virtual {v0, p1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setStatus(Lcom/android/server/art/proto/PreRebootStats$Status;)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object p1

    if-eqz p2, :cond_1c

    .line 118
    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_OTA:Lcom/android/server/art/proto/PreRebootStats$JobType;

    goto :goto_1e

    :cond_1c
    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_MAINLINE:Lcom/android/server/art/proto/PreRebootStats$JobType;

    .line 117
    :goto_1e
    invoke-virtual {p1, p2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setJobType(Lcom/android/server/art/proto/PreRebootStats$JobType;)Lcom/android/server/art/proto/PreRebootStats$Builder;

    .line 119
    invoke-direct {p0, v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->save(Lcom/android/server/art/proto/PreRebootStats$Builder;)V

    return-void
.end method

.method public recordJobScheduled(ZZ)V
    .registers 5

    .line 103
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats;->newBuilder()Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v0

    .line 104
    sget-object v1, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_SCHEDULED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v0, v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setStatus(Lcom/android/server/art/proto/PreRebootStats$Status;)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v1

    if-eqz p2, :cond_f

    .line 105
    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_OTA:Lcom/android/server/art/proto/PreRebootStats$JobType;

    goto :goto_11

    :cond_f
    sget-object p2, Lcom/android/server/art/proto/PreRebootStats$JobType;->JOB_TYPE_MAINLINE:Lcom/android/server/art/proto/PreRebootStats$JobType;

    :goto_11
    invoke-virtual {v1, p2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setJobType(Lcom/android/server/art/proto/PreRebootStats$JobType;)Lcom/android/server/art/proto/PreRebootStats$Builder;

    if-eqz p1, :cond_1f

    .line 108
    iget-object p1, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->mInjector:Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    invoke-virtual {p1}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;->getCurrentTimeMillis()J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setJobScheduledTimestampMillis(J)Lcom/android/server/art/proto/PreRebootStats$Builder;

    .line 110
    :cond_1f
    invoke-direct {p0, v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->save(Lcom/android/server/art/proto/PreRebootStats$Builder;)V

    return-void
.end method

.method public recordJobStarted()V
    .registers 5

    .line 123
    invoke-direct {p0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->load()Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v0

    .line 124
    invoke-virtual {v0}, Lcom/android/server/art/proto/PreRebootStats$Builder;->getStatus()Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object v1

    sget-object v2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_UNKNOWN:Lcom/android/server/art/proto/PreRebootStats$Status;

    if-ne v1, v2, :cond_d

    return-void

    .line 130
    :cond_d
    invoke-static {}, Lcom/android/server/art/proto/PreRebootStats$JobRun;->newBuilder()Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->mInjector:Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;

    invoke-virtual {v2}, Lcom/android/server/art/prereboot/PreRebootStatsReporter$Injector;->getCurrentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;->setJobStartedTimestampMillis(J)Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;

    move-result-object v1

    .line 131
    sget-object v2, Lcom/android/server/art/proto/PreRebootStats$Status;->STATUS_STARTED:Lcom/android/server/art/proto/PreRebootStats$Status;

    invoke-virtual {v0, v2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setStatus(Lcom/android/server/art/proto/PreRebootStats$Status;)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v2

    .line 132
    invoke-virtual {v2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->clearFailureReason()Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v2

    .line 133
    invoke-virtual {v2, v1}, Lcom/android/server/art/proto/PreRebootStats$Builder;->addJobRuns(Lcom/android/server/art/proto/PreRebootStats$JobRun$Builder;)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v1

    const/4 v2, 0x0

    .line 134
    invoke-virtual {v1, v2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setSkippedPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v1

    .line 135
    invoke-virtual {v1, v2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setOptimizedPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v1

    .line 136
    invoke-virtual {v1, v2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setFailedPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v1

    .line 137
    invoke-virtual {v1, v2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setTotalPackageCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;

    move-result-object v1

    .line 140
    invoke-virtual {v1, v2}, Lcom/android/server/art/proto/PreRebootStats$Builder;->setPackagesWithArtifactsBeforeRebootCount(I)Lcom/android/server/art/proto/PreRebootStats$Builder;

    .line 141
    invoke-direct {p0, v0}, Lcom/android/server/art/prereboot/PreRebootStatsReporter;->save(Lcom/android/server/art/proto/PreRebootStats$Builder;)V

    return-void
.end method
