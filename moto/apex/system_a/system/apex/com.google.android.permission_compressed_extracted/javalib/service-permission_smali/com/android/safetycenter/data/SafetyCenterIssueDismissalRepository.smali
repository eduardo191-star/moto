.class final Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;
.super Ljava/lang/Object;
.source "SafetyCenterIssueDismissalRepository.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;
    }
.end annotation


# static fields
.field private static final WRITE_DELAY:Ljava/time/Duration;


# instance fields
.field private final mApiLock:Lcom/android/safetycenter/ApiLock;

.field private final mIssues:Landroid/util/ArrayMap;

.field private final mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

.field private final mWriteHandler:Landroid/os/Handler;

.field private mWriteStateToFileScheduled:Z


# direct methods
.method public static synthetic $r8$lambda$I_2m8hccsVEyqirHM87nEHQ90QI(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->writeStateToFile()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    const-wide/16 v0, 0x1f4

    .line 79
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    sput-object v0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->WRITE_DELAY:Ljava/time/Duration;

    return-void
.end method

.method constructor <init>(Lcom/android/safetycenter/ApiLock;Lcom/android/safetycenter/SafetyCenterConfigReader;)V
    .registers 4

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mWriteHandler:Landroid/os/Handler;

    .line 87
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    const/4 v0, 0x0

    .line 88
    iput-boolean v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mWriteStateToFileScheduled:Z

    .line 92
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mApiLock:Lcom/android/safetycenter/ApiLock;

    .line 93
    iput-object p2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    return-void
.end method

.method private static getIssueDismissalRepositoryFile()Ljava/io/File;
    .registers 3

    .line 507
    const-string v0, "com.android.permission"

    invoke-static {v0}, Landroid/content/ApexEnvironment;->getApexEnvironment(Ljava/lang/String;)Landroid/content/ApexEnvironment;

    move-result-object v0

    .line 508
    invoke-virtual {v0}, Landroid/content/ApexEnvironment;->getDeviceProtectedDataDir()Ljava/io/File;

    move-result-object v0

    .line 510
    new-instance v1, Ljava/io/File;

    const-string v2, "safety_center_issues.xml"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method private getNotificationDismissedAt(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/time/Instant;
    .registers 3

    .line 214
    const-string v0, "getting notification dismissed"

    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p0

    if-nez p0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 218
    :cond_a
    invoke-static {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$mgetNotificationDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method private getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;
    .registers 4

    .line 453
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    if-nez p0, :cond_2a

    .line 455
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Issue missing when reading from dismissal repository for "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 460
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 455
    const-string p1, "SafetyCenterIssueDis"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    :cond_2a
    return-object p0
.end method

.method private load(Ljava/util/List;)V
    .registers 8

    .line 365
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    const/4 v0, 0x0

    move v1, v0

    .line 366
    :goto_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_35

    .line 367
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;

    .line 368
    invoke-virtual {v2}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->issueKeyFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v3

    .line 375
    iget-object v4, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    .line 376
    invoke-virtual {v3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object v5

    .line 375
    invoke-virtual {v4, v5}, Lcom/android/safetycenter/SafetyCenterConfigReader;->isExternalSafetySourceFromRealConfig(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_29

    const/4 v1, 0x1

    goto :goto_32

    .line 381
    :cond_29
    invoke-static {v2}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$smfromPersistedIssue(Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object v2

    .line 382
    iget-object v4, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_32
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_35
    if-eqz v1, :cond_3a

    .line 385
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->scheduleWriteStateToFile()V

    :cond_3a
    return-void
.end method

.method private printError(Ljava/lang/Throwable;Ljava/io/PrintWriter;)V
    .registers 3

    .line 448
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    return-void
.end method

.method private scheduleWriteStateToFile()V
    .registers 5

    .line 468
    iget-boolean v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mWriteStateToFileScheduled:Z

    if-nez v0, :cond_17

    .line 469
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mWriteHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$$ExternalSyntheticLambda0;-><init>(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;)V

    sget-object v2, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->WRITE_DELAY:Ljava/time/Duration;

    invoke-virtual {v2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v0, 0x1

    .line 470
    iput-boolean v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mWriteStateToFileScheduled:Z

    :cond_17
    return-void
.end method

.method private snapshot()Ljava/util/List;
    .registers 5

    .line 351
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 352
    :goto_6
    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    .line 353
    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    invoke-static {v2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;

    move-result-object v2

    .line 354
    iget-object v3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    .line 355
    invoke-static {v3}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$mtoPersistedIssueBuilder(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->setKey(Ljava/lang/String;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->build()Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_34
    return-object v0
.end method

.method private writeStateToFile()V
    .registers 3

    .line 478
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mApiLock:Lcom/android/safetycenter/ApiLock;

    monitor-enter v0

    const/4 v1, 0x0

    .line 479
    :try_start_4
    iput-boolean v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mWriteStateToFileScheduled:Z

    .line 480
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->snapshot()Ljava/util/List;

    move-result-object p0

    .line 484
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_13

    .line 487
    invoke-static {}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getIssueDismissalRepositoryFile()Ljava/io/File;

    move-result-object v0

    .line 486
    invoke-static {p0, v0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->write(Ljava/util/List;Ljava/io/File;)V

    return-void

    :catchall_13
    move-exception p0

    .line 484
    :try_start_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw p0
.end method


# virtual methods
.method public clear()V
    .registers 2

    .line 391
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 392
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->scheduleWriteStateToFile()V

    return-void
.end method

.method clearForUser(I)V
    .registers 6

    .line 399
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    :goto_9
    if-ltz v0, :cond_22

    .line 400
    iget-object v3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 401
    invoke-virtual {v3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v3

    if-ne v3, p1, :cond_1f

    .line 402
    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    move v2, v1

    :cond_1f
    add-int/lit8 v0, v0, -0x1

    goto :goto_9

    :cond_22
    if-eqz v2, :cond_27

    .line 407
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->scheduleWriteStateToFile()V

    :cond_27
    return-void
.end method

.method copyDismissalData(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 4

    .line 157
    const-string v0, "copying dismissal data"

    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p1

    .line 158
    invoke-direct {p0, p2, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p2

    if-eqz p1, :cond_20

    if-nez p2, :cond_f

    goto :goto_20

    .line 163
    :cond_f
    invoke-static {p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$mgetDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Ljava/time/Instant;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Ljava/time/Instant;)V

    .line 164
    invoke-static {p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$mgetDismissCount(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)I

    move-result p1

    invoke-static {p2, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetDismissCount(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;I)V

    .line 165
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->scheduleWriteStateToFile()V

    :cond_20
    :goto_20
    return-void
.end method

.method copyNotificationDismissalData(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 4

    .line 174
    const-string v0, "copying notification dismissal data"

    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p1

    .line 175
    invoke-direct {p0, p2, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p2

    if-eqz p1, :cond_19

    if-nez p2, :cond_f

    goto :goto_19

    .line 180
    :cond_f
    invoke-static {p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$mgetNotificationDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Ljava/time/Instant;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetNotificationDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Ljava/time/Instant;)V

    .line 181
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->scheduleWriteStateToFile()V

    :cond_19
    :goto_19
    return-void
.end method

.method dismissIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 4

    .line 139
    const-string v0, "dismissing"

    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p1

    if-nez p1, :cond_9

    return-void

    .line 143
    :cond_9
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    .line 144
    invoke-static {p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Ljava/time/Instant;)V

    .line 145
    invoke-static {p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$mgetDismissCount(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {p1, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetDismissCount(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;I)V

    .line 146
    invoke-static {p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetNotificationDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Ljava/time/Instant;)V

    .line 147
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->scheduleWriteStateToFile()V

    return-void
.end method

.method dismissNotification(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 3

    .line 191
    const-string v0, "dismissing notification"

    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p1

    if-nez p1, :cond_9

    return-void

    .line 195
    :cond_9
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetNotificationDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Ljava/time/Instant;)V

    .line 196
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->scheduleWriteStateToFile()V

    return-void
.end method

.method dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V
    .registers 10

    .line 413
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    .line 414
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ISSUE DISMISSAL REPOSITORY ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mWriteStateToFileScheduled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mWriteStateToFileScheduled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_27
    if-ge v1, v0, :cond_61

    .line 421
    iget-object v3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 422
    iget-object v4, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v4, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    .line 423
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\t["

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "] "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " -> "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    .line 425
    :cond_61
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 427
    invoke-static {}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getIssueDismissalRepositoryFile()Ljava/io/File;

    move-result-object v0

    .line 428
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "ISSUE DISMISSAL REPOSITORY FILE ("

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 430
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 428
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 432
    invoke-virtual {p2}, Ljava/io/PrintWriter;->flush()V

    .line 434
    :try_start_83
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-static {v0, v1}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/io/OutputStream;)J

    .line 435
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V
    :try_end_92
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_83 .. :try_end_92} :catch_98
    .catch Ljava/io/IOException; {:try_start_83 .. :try_end_92} :catch_93

    goto :goto_9d

    :catch_93
    move-exception p1

    .line 439
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->printError(Ljava/lang/Throwable;Ljava/io/PrintWriter;)V

    goto :goto_9d

    .line 437
    :catch_98
    const-string p0, "<No File> (equivalent to empty issue list)"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 441
    :goto_9d
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method getIssueFirstSeenAt(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/time/Instant;
    .registers 3

    .line 205
    const-string v0, "getting first seen"

    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p0

    if-nez p0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 209
    :cond_a
    invoke-static {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$mgetFirstSeenAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method hideIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 3

    .line 319
    const-string v0, "hiding issue"

    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p0

    if-eqz p0, :cond_10

    const/4 p1, 0x1

    .line 321
    invoke-static {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetHidden(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Z)V

    const/4 p1, 0x0

    .line 323
    invoke-static {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetResurfaceTimerStartTime(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Ljava/time/Instant;)V

    :cond_10
    return-void
.end method

.method isIssueDismissed(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z
    .registers 8

    .line 108
    const-string v0, "checking if dismissed"

    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_a

    return p1

    .line 113
    :cond_a
    invoke-static {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$mgetDismissedAt(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Ljava/time/Instant;

    move-result-object v0

    if-nez v0, :cond_11

    return p1

    .line 119
    :cond_11
    invoke-static {p2}, Lcom/android/safetycenter/SafetyCenterFlags;->getResurfaceIssueMaxCount(I)J

    move-result-wide v1

    .line 120
    invoke-static {p2}, Lcom/android/safetycenter/SafetyCenterFlags;->getResurfaceIssueDelay(I)Ljava/time/Duration;

    move-result-object p2

    .line 123
    invoke-static {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$mgetDismissCount(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)I

    move-result p0

    int-to-long v3, p0

    cmp-long p0, v3, v1

    const/4 v1, 0x1

    if-lez p0, :cond_24

    return v1

    .line 128
    :cond_24
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object p0

    invoke-static {v0, p0}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object p0

    .line 129
    invoke-virtual {p0, p2}, Ljava/time/Duration;->compareTo(Ljava/time/Duration;)I

    move-result p0

    if-ltz p0, :cond_33

    move p1, v1

    :cond_33
    xor-int/lit8 p0, p1, 0x1

    return p0
.end method

.method isIssueHidden(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Z
    .registers 6

    .line 295
    const-string v0, "checking if issue hidden"

    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_33

    .line 296
    invoke-static {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$misHidden(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_33

    .line 300
    :cond_10
    invoke-static {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$mgetResurfaceTimerStartTime(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Ljava/time/Instant;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_18

    return v1

    .line 305
    :cond_18
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getTemporarilyHiddenIssueResurfaceDelay()Ljava/time/Duration;

    move-result-object v2

    .line 306
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v0

    .line 307
    invoke-virtual {v0, v2}, Ljava/time/Duration;->compareTo(Ljava/time/Duration;)I

    move-result v0

    if-ltz v0, :cond_32

    .line 310
    invoke-static {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetHidden(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Z)V

    const/4 v0, 0x0

    .line 311
    invoke-static {p0, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetResurfaceTimerStartTime(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Ljava/time/Instant;)V

    return p1

    :cond_32
    return v1

    :cond_33
    :goto_33
    return p1
.end method

.method isNotificationDismissedNow(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z
    .registers 4

    .line 229
    invoke-virtual {p0, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->isIssueDismissed(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_8

    return v0

    .line 233
    :cond_8
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getNotificationDismissedAt(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/time/Instant;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    return p0

    .line 239
    :cond_10
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getNotificationResurfaceInterval()Ljava/time/Duration;

    move-result-object p1

    if-nez p1, :cond_17

    return v0

    .line 245
    :cond_17
    invoke-virtual {p0, p1}, Ljava/time/Instant;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    move-result-object p0

    .line 246
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/time/Instant;->isBefore(Ljava/time/Instant;)Z

    move-result p0

    return p0
.end method

.method loadStateFromFile()V
    .registers 5

    .line 492
    const-string v0, "SafetyCenterIssueDis"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 496
    :try_start_7
    invoke-static {}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getIssueDismissalRepositoryFile()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->read(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 497
    const-string v2, "Safety Center persisted issues read successfully"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14
    .catch Lcom/android/safetycenter/persistence/PersistenceException; {:try_start_7 .. :try_end_14} :catch_15

    goto :goto_1b

    :catch_15
    move-exception v2

    .line 499
    const-string v3, "Cannot read Safety Center persisted issues"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 502
    :goto_1b
    invoke-direct {p0, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->load(Ljava/util/List;)V

    .line 503
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->scheduleWriteStateToFile()V

    return-void
.end method

.method resurfaceHiddenIssueAfterPeriod(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 3

    .line 338
    const-string v0, "resurfacing hidden issue"

    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getOrWarn(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    move-result-object p0

    if-nez p0, :cond_9

    goto :goto_16

    .line 344
    :cond_9
    invoke-static {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$mgetResurfaceTimerStartTime(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;)Ljava/time/Instant;

    move-result-object p1

    if-nez p1, :cond_16

    .line 345
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;->-$$Nest$msetResurfaceTimerStartTime(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;Ljava/time/Instant;)V

    :cond_16
    :goto_16
    return-void
.end method

.method updateIssuesForSource(Landroid/util/ArraySet;Ljava/lang/String;I)V
    .registers 11

    .line 259
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    move v3, v2

    :goto_a
    if-ltz v0, :cond_38

    .line 260
    iget-object v4, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v4, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 262
    invoke-virtual {v4}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v5

    if-ne v5, p3, :cond_35

    .line 263
    invoke-virtual {v4}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_25

    goto :goto_35

    .line 268
    :cond_25
    invoke-virtual {v4}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceIssueId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_35

    .line 270
    iget-object v3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    move v3, v1

    :cond_35
    :goto_35
    add-int/lit8 v0, v0, -0x1

    goto :goto_a

    .line 275
    :cond_38
    :goto_38
    invoke-virtual {p1}, Landroid/util/ArraySet;->size()I

    move-result v0

    if-ge v2, v0, :cond_75

    .line 277
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v0

    .line 278
    invoke-virtual {v0, p3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setUserId(I)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v0

    .line 279
    invoke-virtual {v0, p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v0

    .line 280
    invoke-virtual {p1, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceIssueId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v0

    .line 281
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 282
    iget-object v4, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    invoke-virtual {v4, v0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_72

    .line 284
    iget-object v3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->mIssues:Landroid/util/ArrayMap;

    new-instance v4, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;

    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v5

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository$IssueData;-><init>(Ljava/time/Instant;Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository-IA;)V

    invoke-virtual {v3, v0, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v3, v1

    :cond_72
    add-int/lit8 v2, v2, 0x1

    goto :goto_38

    :cond_75
    if-eqz v3, :cond_7a

    .line 289
    invoke-direct {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->scheduleWriteStateToFile()V

    :cond_7a
    return-void
.end method
