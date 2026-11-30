.class public final Lcom/android/server/art/proto/PreRebootStats;
.super Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;
.source "PreRebootStats.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/proto/PreRebootStats$Status;,
        Lcom/android/server/art/proto/PreRebootStats$JobRun;,
        Lcom/android/server/art/proto/PreRebootStats$JobType;,
        Lcom/android/server/art/proto/PreRebootStats$FailureReason;,
        Lcom/android/server/art/proto/PreRebootStats$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats;

.field public static final FAILED_PACKAGE_COUNT_FIELD_NUMBER:I = 0x3

.field public static final FAILURE_REASON_FIELD_NUMBER:I = 0xa

.field public static final JOB_RUNS_FIELD_NUMBER:I = 0x7

.field public static final JOB_SCHEDULED_TIMESTAMP_MILLIS_FIELD_NUMBER:I = 0x6

.field public static final JOB_TYPE_FIELD_NUMBER:I = 0x9

.field public static final OPTIMIZED_PACKAGE_COUNT_FIELD_NUMBER:I = 0x2

.field public static final PACKAGES_WITH_ARTIFACTS_BEFORE_REBOOT_COUNT_FIELD_NUMBER:I = 0x8

.field private static volatile PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final SKIPPED_PACKAGE_COUNT_FIELD_NUMBER:I = 0x4

.field public static final STATUS_FIELD_NUMBER:I = 0x1

.field public static final TOTAL_PACKAGE_COUNT_FIELD_NUMBER:I = 0x5


# instance fields
.field private bitField0_:I

.field private failedPackageCount_:I

.field private failureReason_:I

.field private jobRuns_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private jobScheduledTimestampMillis_:J

.field private jobType_:I

.field private optimizedPackageCount_:I

.field private packagesWithArtifactsBeforeRebootCount_:I

.field private skippedPackageCount_:I

.field private status_:I

.field private totalPackageCount_:I


# direct methods
.method static bridge synthetic -$$Nest$maddJobRuns(Lcom/android/server/art/proto/PreRebootStats;Lcom/android/server/art/proto/PreRebootStats$JobRun;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PreRebootStats;->addJobRuns(Lcom/android/server/art/proto/PreRebootStats$JobRun;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearFailureReason(Lcom/android/server/art/proto/PreRebootStats;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/proto/PreRebootStats;->clearFailureReason()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetFailedPackageCount(Lcom/android/server/art/proto/PreRebootStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PreRebootStats;->setFailedPackageCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetFailureReason(Lcom/android/server/art/proto/PreRebootStats;Lcom/android/server/art/proto/PreRebootStats$FailureReason;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PreRebootStats;->setFailureReason(Lcom/android/server/art/proto/PreRebootStats$FailureReason;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetJobRuns(Lcom/android/server/art/proto/PreRebootStats;ILcom/android/server/art/proto/PreRebootStats$JobRun;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/proto/PreRebootStats;->setJobRuns(ILcom/android/server/art/proto/PreRebootStats$JobRun;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetJobScheduledTimestampMillis(Lcom/android/server/art/proto/PreRebootStats;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/art/proto/PreRebootStats;->setJobScheduledTimestampMillis(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetJobType(Lcom/android/server/art/proto/PreRebootStats;Lcom/android/server/art/proto/PreRebootStats$JobType;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PreRebootStats;->setJobType(Lcom/android/server/art/proto/PreRebootStats$JobType;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetOptimizedPackageCount(Lcom/android/server/art/proto/PreRebootStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PreRebootStats;->setOptimizedPackageCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetPackagesWithArtifactsBeforeRebootCount(Lcom/android/server/art/proto/PreRebootStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PreRebootStats;->setPackagesWithArtifactsBeforeRebootCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSkippedPackageCount(Lcom/android/server/art/proto/PreRebootStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PreRebootStats;->setSkippedPackageCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetStatus(Lcom/android/server/art/proto/PreRebootStats;Lcom/android/server/art/proto/PreRebootStats$Status;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PreRebootStats;->setStatus(Lcom/android/server/art/proto/PreRebootStats$Status;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTotalPackageCount(Lcom/android/server/art/proto/PreRebootStats;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PreRebootStats;->setTotalPackageCount(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/art/proto/PreRebootStats;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 2285
    new-instance v0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-direct {v0}, Lcom/android/server/art/proto/PreRebootStats;-><init>()V

    .line 2288
    sput-object v0, Lcom/android/server/art/proto/PreRebootStats;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats;

    .line 2289
    const-class v1, Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 20
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 21
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->emptyProtobufList()Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/PreRebootStats;->jobRuns_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-void
.end method

.method private addJobRuns(Lcom/android/server/art/proto/PreRebootStats$JobRun;)V
    .registers 2

    .line 1272
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1273
    invoke-direct {p0}, Lcom/android/server/art/proto/PreRebootStats;->ensureJobRunsIsMutable()V

    .line 1274
    iget-object p0, p0, Lcom/android/server/art/proto/PreRebootStats;->jobRuns_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private clearFailureReason()V
    .registers 2

    .line 1479
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    and-int/lit16 v0, v0, -0x101

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    const/4 v0, 0x0

    .line 1480
    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats;->failureReason_:I

    return-void
.end method

.method private ensureJobRunsIsMutable()V
    .registers 3

    .line 1242
    iget-object v0, p0, Lcom/android/server/art/proto/PreRebootStats;->jobRuns_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    .line 1243
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v1

    if-nez v1, :cond_e

    .line 1245
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->mutableCopy(Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;)Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/art/proto/PreRebootStats;->jobRuns_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    :cond_e
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/art/proto/PreRebootStats;
    .registers 1

    .line 2294
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats;

    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/art/proto/PreRebootStats$Builder;
    .registers 1

    .line 1560
    sget-object v0, Lcom/android/server/art/proto/PreRebootStats;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/art/proto/PreRebootStats$Builder;

    return-object v0
.end method

.method private setFailedPackageCount(I)V
    .registers 3

    .line 1019
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    .line 1020
    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->failedPackageCount_:I

    return-void
.end method

.method private setFailureReason(Lcom/android/server/art/proto/PreRebootStats$FailureReason;)V
    .registers 2

    .line 1472
    invoke-virtual {p1}, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->getNumber()I

    move-result p1

    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->failureReason_:I

    .line 1473
    iget p1, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit16 p1, p1, 0x100

    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    return-void
.end method

.method private setFailureReasonValue(I)V
    .registers 3

    .line 1465
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit16 v0, v0, 0x100

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->failureReason_:I

    return-void
.end method

.method private setJobRuns(ILcom/android/server/art/proto/PreRebootStats$JobRun;)V
    .registers 3

    .line 1259
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1260
    invoke-direct {p0}, Lcom/android/server/art/proto/PreRebootStats;->ensureJobRunsIsMutable()V

    .line 1261
    iget-object p0, p0, Lcom/android/server/art/proto/PreRebootStats;->jobRuns_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private setJobScheduledTimestampMillis(J)V
    .registers 4

    .line 1169
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    .line 1170
    iput-wide p1, p0, Lcom/android/server/art/proto/PreRebootStats;->jobScheduledTimestampMillis_:J

    return-void
.end method

.method private setJobType(Lcom/android/server/art/proto/PreRebootStats$JobType;)V
    .registers 2

    .line 1422
    invoke-virtual {p1}, Lcom/android/server/art/proto/PreRebootStats$JobType;->getNumber()I

    move-result p1

    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->jobType_:I

    .line 1423
    iget p1, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit16 p1, p1, 0x80

    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    return-void
.end method

.method private setJobTypeValue(I)V
    .registers 3

    .line 1415
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->jobType_:I

    return-void
.end method

.method private setOptimizedPackageCount(I)V
    .registers 3

    .line 969
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    .line 970
    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->optimizedPackageCount_:I

    return-void
.end method

.method private setPackagesWithArtifactsBeforeRebootCount(I)V
    .registers 3

    .line 1366
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x40

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    .line 1367
    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->packagesWithArtifactsBeforeRebootCount_:I

    return-void
.end method

.method private setSkippedPackageCount(I)V
    .registers 3

    .line 1069
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    .line 1070
    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->skippedPackageCount_:I

    return-void
.end method

.method private setStatus(Lcom/android/server/art/proto/PreRebootStats$Status;)V
    .registers 2

    .line 923
    invoke-virtual {p1}, Lcom/android/server/art/proto/PreRebootStats$Status;->getNumber()I

    move-result p1

    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->status_:I

    .line 924
    iget p1, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    return-void
.end method

.method private setStatusValue(I)V
    .registers 3

    .line 916
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->status_:I

    return-void
.end method

.method private setTotalPackageCount(I)V
    .registers 3

    .line 1119
    iget v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    .line 1120
    iput p1, p0, Lcom/android/server/art/proto/PreRebootStats;->totalPackageCount_:I

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    .line 2224
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x0

    packed-switch p0, :pswitch_data_6a

    .line 2278
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :pswitch_12
    return-object p1

    :pswitch_13
    const/4 p0, 0x1

    .line 2272
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    .line 2257
    :pswitch_19
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_35

    .line 2259
    const-class p1, Lcom/android/server/art/proto/PreRebootStats;

    monitor-enter p1

    .line 2260
    :try_start_20
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    if-nez p0, :cond_31

    .line 2262
    new-instance p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p2, Lcom/android/server/art/proto/PreRebootStats;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats;

    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;)V

    .line 2265
    sput-object p0, Lcom/android/server/art/proto/PreRebootStats;->PARSER:Lcom/android/server/art/jarjar/com/google/protobuf/Parser;

    goto :goto_31

    :catchall_2e
    move-exception v0

    move-object p0, v0

    goto :goto_33

    .line 2267
    :cond_31
    :goto_31
    monitor-exit p1

    return-object p0

    :goto_33
    monitor-exit p1
    :try_end_34
    .catchall {:try_start_20 .. :try_end_34} :catchall_2e

    throw p0

    :cond_35
    return-object p0

    .line 2254
    :pswitch_36
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats;

    return-object p0

    .line 2232
    :pswitch_39
    const-string v0, "bitField0_"

    const-string v1, "status_"

    const-string v2, "optimizedPackageCount_"

    const-string v3, "failedPackageCount_"

    const-string v4, "skippedPackageCount_"

    const-string v5, "totalPackageCount_"

    const-string v6, "jobScheduledTimestampMillis_"

    const-string v7, "jobRuns_"

    const-class v8, Lcom/android/server/art/proto/PreRebootStats$JobRun;

    const-string v9, "packagesWithArtifactsBeforeRebootCount_"

    const-string v10, "jobType_"

    const-string v11, "failureReason_"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/Object;

    move-result-object p0

    .line 2246
    const-string p1, "\u0000\n\u0000\u0001\u0001\n\n\u0000\u0001\u0000\u0001\u100c\u0000\u0002\u1004\u0001\u0003\u1004\u0002\u0004\u1004\u0003\u0005\u1004\u0004\u0006\u1002\u0005\u0007\u001b\u0008\u1004\u0006\t\u100c\u0007\n\u100c\u0008"

    .line 2250
    sget-object p2, Lcom/android/server/art/proto/PreRebootStats;->DEFAULT_INSTANCE:Lcom/android/server/art/proto/PreRebootStats;

    invoke-static {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 2229
    :pswitch_5e
    new-instance p0, Lcom/android/server/art/proto/PreRebootStats$Builder;

    invoke-direct {p0, p1}, Lcom/android/server/art/proto/PreRebootStats$Builder;-><init>(Lcom/android/server/art/proto/PreRebootStats-IA;)V

    return-object p0

    .line 2226
    :pswitch_64
    new-instance p0, Lcom/android/server/art/proto/PreRebootStats;

    invoke-direct {p0}, Lcom/android/server/art/proto/PreRebootStats;-><init>()V

    return-object p0

    :pswitch_data_6a
    .packed-switch 0x1
        :pswitch_64
        :pswitch_5e
        :pswitch_39
        :pswitch_36
        :pswitch_19
        :pswitch_13
        :pswitch_12
    .end packed-switch
.end method

.method public getFailedPackageCount()I
    .registers 1

    .line 1008
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->failedPackageCount_:I

    return p0
.end method

.method public getFailureReason()Lcom/android/server/art/proto/PreRebootStats$FailureReason;
    .registers 1

    .line 1457
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->failureReason_:I

    invoke-static {p0}, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->forNumber(I)Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    move-result-object p0

    if-nez p0, :cond_a

    .line 1458
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$FailureReason;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$FailureReason;

    :cond_a
    return-object p0
.end method

.method public getFailureReasonValue()I
    .registers 1

    .line 1449
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->failureReason_:I

    return p0
.end method

.method public getJobRunsCount()I
    .registers 1

    .line 1217
    iget-object p0, p0, Lcom/android/server/art/proto/PreRebootStats;->jobRuns_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getJobRunsList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/art/proto/PreRebootStats$JobRun;",
            ">;"
        }
    .end annotation

    .line 1195
    iget-object p0, p0, Lcom/android/server/art/proto/PreRebootStats;->jobRuns_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getJobRunsOrBuilderList()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1206
    iget-object p0, p0, Lcom/android/server/art/proto/PreRebootStats;->jobRuns_:Lcom/android/server/art/jarjar/com/google/protobuf/Internal$ProtobufList;

    return-object p0
.end method

.method public getJobScheduledTimestampMillis()J
    .registers 3

    .line 1158
    iget-wide v0, p0, Lcom/android/server/art/proto/PreRebootStats;->jobScheduledTimestampMillis_:J

    return-wide v0
.end method

.method public getJobType()Lcom/android/server/art/proto/PreRebootStats$JobType;
    .registers 1

    .line 1407
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->jobType_:I

    invoke-static {p0}, Lcom/android/server/art/proto/PreRebootStats$JobType;->forNumber(I)Lcom/android/server/art/proto/PreRebootStats$JobType;

    move-result-object p0

    if-nez p0, :cond_a

    .line 1408
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$JobType;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$JobType;

    :cond_a
    return-object p0
.end method

.method public getJobTypeValue()I
    .registers 1

    .line 1399
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->jobType_:I

    return p0
.end method

.method public getOptimizedPackageCount()I
    .registers 1

    .line 958
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->optimizedPackageCount_:I

    return p0
.end method

.method public getPackagesWithArtifactsBeforeRebootCount()I
    .registers 1

    .line 1353
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->packagesWithArtifactsBeforeRebootCount_:I

    return p0
.end method

.method public getSkippedPackageCount()I
    .registers 1

    .line 1058
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->skippedPackageCount_:I

    return p0
.end method

.method public getStatus()Lcom/android/server/art/proto/PreRebootStats$Status;
    .registers 1

    .line 908
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->status_:I

    invoke-static {p0}, Lcom/android/server/art/proto/PreRebootStats$Status;->forNumber(I)Lcom/android/server/art/proto/PreRebootStats$Status;

    move-result-object p0

    if-nez p0, :cond_a

    .line 909
    sget-object p0, Lcom/android/server/art/proto/PreRebootStats$Status;->UNRECOGNIZED:Lcom/android/server/art/proto/PreRebootStats$Status;

    :cond_a
    return-object p0
.end method

.method public getStatusValue()I
    .registers 1

    .line 900
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->status_:I

    return p0
.end method

.method public getTotalPackageCount()I
    .registers 1

    .line 1108
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->totalPackageCount_:I

    return p0
.end method

.method public hasFailedPackageCount()Z
    .registers 1

    .line 996
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasFailureReason()Z
    .registers 1

    .line 1441
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    and-int/lit16 p0, p0, 0x100

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasJobScheduledTimestampMillis()Z
    .registers 1

    .line 1146
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasJobType()Z
    .registers 1

    .line 1391
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasOptimizedPackageCount()Z
    .registers 1

    .line 946
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasPackagesWithArtifactsBeforeRebootCount()Z
    .registers 1

    .line 1339
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x40

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasSkippedPackageCount()Z
    .registers 1

    .line 1046
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public hasStatus()Z
    .registers 2

    .line 892
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public hasTotalPackageCount()Z
    .registers 1

    .line 1096
    iget p0, p0, Lcom/android/server/art/proto/PreRebootStats;->bitField0_:I

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
