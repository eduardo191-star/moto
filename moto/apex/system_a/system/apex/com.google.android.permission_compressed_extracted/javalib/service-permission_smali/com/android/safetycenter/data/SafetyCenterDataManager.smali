.class public final Lcom/android/safetycenter/data/SafetyCenterDataManager;
.super Ljava/lang/Object;
.source "SafetyCenterDataManager.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

.field private final mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

.field private final mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

.field private final mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

.field private final mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

.field private final mSafetySourceDataValidator:Lcom/android/safetycenter/data/SafetySourceDataValidator;

.field private final mSafetySourceStateCollectedLogger:Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/safetycenter/SafetyCenterConfigReader;Lcom/android/safetycenter/SafetyCenterRefreshTracker;Lcom/android/safetycenter/ApiLock;)V
    .registers 11

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mContext:Landroid/content/Context;

    .line 87
    iput-object p3, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    .line 88
    new-instance p3, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    invoke-direct {p3, p1}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    .line 90
    new-instance v4, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-direct {v4, p4, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;-><init>(Lcom/android/safetycenter/ApiLock;Lcom/android/safetycenter/SafetyCenterConfigReader;)V

    iput-object v4, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    .line 92
    new-instance v2, Lcom/android/safetycenter/data/SafetySourceDataRepository;

    invoke-direct {v2, p3, v4}, Lcom/android/safetycenter/data/SafetySourceDataRepository;-><init>(Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;)V

    iput-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    .line 96
    new-instance v0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    new-instance v5, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;

    invoke-direct {v5, v4}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;-><init>(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;)V

    move-object v1, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;-><init>(Landroid/content/Context;Lcom/android/safetycenter/data/SafetySourceDataRepository;Lcom/android/safetycenter/SafetyCenterConfigReader;Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;)V

    iput-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    .line 103
    new-instance p1, Lcom/android/safetycenter/data/SafetySourceDataValidator;

    invoke-direct {p1, v1, v3}, Lcom/android/safetycenter/data/SafetySourceDataValidator;-><init>(Landroid/content/Context;Lcom/android/safetycenter/SafetyCenterConfigReader;)V

    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataValidator:Lcom/android/safetycenter/data/SafetySourceDataValidator;

    .line 105
    new-instance p1, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;

    invoke-direct {p1, v1, v2, v4, v0}, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;-><init>(Landroid/content/Context;Lcom/android/safetycenter/data/SafetySourceDataRepository;Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;Lcom/android/safetycenter/data/SafetyCenterIssueRepository;)V

    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceStateCollectedLogger:Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;

    return-void
.end method

.method private processSafetyEvent(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetyEvent;ZZ)Z
    .registers 10

    .line 529
    invoke-virtual {p2}, Landroid/safetycenter/SafetyEvent;->getType()I

    move-result v0

    const/16 v1, 0x64

    const/4 v2, 0x0

    if-eq v0, v1, :cond_c4

    const/16 v1, 0xc8

    const/4 v3, 0x1

    .line 530
    const-string v4, "SafetyCenterDataManager"

    if-eq v0, v1, :cond_a4

    const/16 p3, 0x12c

    if-eq v0, p3, :cond_32

    const/16 p4, 0x190

    if-eq v0, p4, :cond_32

    const/16 p0, 0x1f4

    if-eq v0, p0, :cond_c4

    const/16 p0, 0x258

    if-eq v0, p0, :cond_c4

    .line 574
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unexpected SafetyEvent.Type: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 541
    :cond_32
    invoke-virtual {p2}, Landroid/safetycenter/SafetyEvent;->getSafetySourceIssueId()Ljava/lang/String;

    move-result-object p4

    if-nez p4, :cond_4a

    .line 543
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "No safety source issue id in SafetyEvent of type: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 546
    :cond_4a
    invoke-virtual {p2}, Landroid/safetycenter/SafetyEvent;->getSafetySourceIssueActionId()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_62

    .line 548
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "No safety source issue action id in SafetyEvent of type: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 552
    :cond_62
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v1

    .line 553
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getSourceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v1

    .line 554
    invoke-virtual {v1, p4}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceIssueId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object p4

    .line 555
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result p1

    invoke-virtual {p4, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setUserId(I)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object p1

    .line 556
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 558
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;

    move-result-object p4

    .line 559
    invoke-virtual {p4, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;->setSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;

    move-result-object p4

    .line 560
    invoke-virtual {p4, p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;->setSafetySourceIssueActionId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;

    move-result-object p2

    .line 561
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p2

    check-cast p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    if-ne v0, p3, :cond_95

    move v2, v3

    .line 563
    :cond_95
    invoke-static {v2}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toSystemEventResult(Z)I

    move-result p3

    .line 564
    iget-object p4, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    .line 567
    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetySourceIssue;

    move-result-object p0

    .line 565
    invoke-virtual {p4, p2, p0, p3}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->unmarkSafetyCenterIssueActionInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Landroid/safetycenter/SafetySourceIssue;I)Z

    move-result p0

    return p0

    .line 532
    :cond_a4
    invoke-virtual {p2}, Landroid/safetycenter/SafetyEvent;->getRefreshBroadcastId()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_bc

    .line 534
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "No refresh broadcast id in SafetyEvent of type: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 537
    :cond_bc
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    xor-int/2addr p3, v3

    invoke-virtual {p0, p2, p1, p3, p4}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->reportSourceRefreshCompleted(Ljava/lang/String;Lcom/android/safetycenter/SafetySourceKey;ZZ)Z

    move-result p0

    return p0

    :cond_c4
    return v2
.end method


# virtual methods
.method public actionIsInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Z
    .registers 2

    .line 427
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->actionIsInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Z

    move-result p0

    return p0
.end method

.method public clear()V
    .registers 2

    .line 314
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    invoke-virtual {v0}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->clear()V

    .line 315
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->clear()V

    .line 316
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    invoke-virtual {v0}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->clear()V

    .line 317
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->clear()V

    return-void
.end method

.method public clearForUser(I)V
    .registers 3

    .line 306
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    invoke-virtual {v0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->clearForUser(I)V

    .line 307
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    invoke-virtual {v0, p1}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->clearForUser(I)V

    .line 308
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {v0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->clearForUser(I)V

    .line 309
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->clearForUser(I)V

    return-void
.end method

.method public countLoggableIssuesFor(Lcom/android/safetycenter/UserProfileGroup;)I
    .registers 2

    .line 391
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->countLoggableIssuesFor(Lcom/android/safetycenter/UserProfileGroup;)I

    move-result p0

    return p0
.end method

.method public dismissNotification(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 3

    .line 199
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {v0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->dismissNotification(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V

    .line 200
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->updateIssues(I)V

    return-void
.end method

.method public dismissSafetyCenterIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V
    .registers 3

    .line 188
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {v0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->dismissIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V

    .line 189
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->updateIssues(I)V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V
    .registers 4

    .line 518
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    invoke-virtual {v0, p2}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->dump(Ljava/io/PrintWriter;)V

    .line 519
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {v0, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V

    .line 520
    iget-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    invoke-virtual {p1, p2}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->dump(Ljava/io/PrintWriter;)V

    .line 521
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p0, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->dump(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public getGroupMappingFor(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/util/Set;
    .registers 2

    .line 406
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->getGroupMappingFor(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method getInFlightActions(Ljava/lang/String;I)Landroid/util/ArraySet;
    .registers 3

    .line 433
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    invoke-virtual {p0, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->getInFlightActions(Ljava/lang/String;I)Landroid/util/ArraySet;

    move-result-object p0

    return-object p0
.end method

.method public getIssueFirstSeenAt(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/time/Instant;
    .registers 2

    .line 362
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->getIssueFirstSeenAt(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method public getIssuesDedupedSortedDescFor(Lcom/android/safetycenter/UserProfileGroup;)Ljava/util/List;
    .registers 2

    .line 380
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->getIssuesDedupedSortedDescFor(Lcom/android/safetycenter/UserProfileGroup;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getIssuesForUser(I)Ljava/util/List;
    .registers 2

    .line 396
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->getIssuesForUser(I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSafetySourceData(Ljava/lang/String;Ljava/lang/String;I)Landroid/safetycenter/SafetySourceData;
    .registers 11

    .line 453
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.MANAGE_SAFETY_CENTER"

    .line 454
    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_d

    const/4 v0, 0x1

    :goto_b
    move v3, v0

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_b

    .line 455
    :goto_f
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataValidator:Lcom/android/safetycenter/data/SafetySourceDataValidator;

    const/4 v2, 0x0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    invoke-virtual/range {v1 .. v6}, Lcom/android/safetycenter/data/SafetySourceDataValidator;->validateRequest(Landroid/safetycenter/SafetySourceData;ZLjava/lang/String;Ljava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1d

    const/4 p0, 0x0

    return-object p0

    .line 463
    :cond_1d
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    .line 464
    invoke-static {v4, v6}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object p1

    .line 463
    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->getSafetySourceData(Lcom/android/safetycenter/SafetySourceKey;)Landroid/safetycenter/SafetySourceData;

    move-result-object p0

    return-object p0
.end method

.method public getSafetySourceDataInternal(Lcom/android/safetycenter/SafetySourceKey;)Landroid/safetycenter/SafetySourceData;
    .registers 2

    .line 479
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->getSafetySourceData(Lcom/android/safetycenter/SafetySourceKey;)Landroid/safetycenter/SafetySourceData;

    move-result-object p0

    return-object p0
.end method

.method public getSafetySourceIdsForIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/util/Set;
    .registers 2

    .line 418
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->getSafetySourceIdsForIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getSafetySourceIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetySourceIssue;
    .registers 2

    .line 494
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->getSafetySourceIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetySourceIssue;

    move-result-object p0

    return-object p0
.end method

.method public getSafetySourceIssueAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Landroid/safetycenter/SafetySourceIssue$Action;
    .registers 2

    .line 509
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->getSafetySourceIssueAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object p0

    return-object p0
.end method

.method public isIssueDismissed(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z
    .registers 3

    .line 336
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {p0, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->isIssueDismissed(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z

    move-result p0

    return p0
.end method

.method public isNotificationDismissedNow(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z
    .registers 3

    .line 343
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {p0, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->isNotificationDismissedNow(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z

    move-result p0

    return p0
.end method

.method public loadPersistableDataStateFromFile()V
    .registers 1

    .line 353
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->loadStateFromFile()V

    return-void
.end method

.method public logSafetySourceStateCollectedAutomatic(Lcom/android/safetycenter/SafetySourceKey;I)V
    .registers 3

    .line 583
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceStateCollectedLogger:Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;

    invoke-virtual {p0, p1, p2}, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->writeAutomaticAtom(Lcom/android/safetycenter/SafetySourceKey;I)V

    return-void
.end method

.method public markSafetyCenterIssueActionInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)V
    .registers 3

    .line 278
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    invoke-virtual {v0, p1}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->markSafetyCenterIssueActionInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)V

    .line 280
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    .line 281
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result p1

    .line 280
    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->updateIssues(I)V

    return-void
.end method

.method public markSafetySourceRefreshTimedOut(Lcom/android/safetycenter/SafetySourceKey;Z)V
    .registers 4

    .line 267
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    .line 268
    invoke-virtual {v0, p1, p2}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->markSafetySourceRefreshTimedOut(Lcom/android/safetycenter/SafetySourceKey;Z)Z

    move-result p2

    if-eqz p2, :cond_11

    .line 271
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->updateIssues(I)V

    :cond_11
    return-void
.end method

.method public reportSafetySourceError(Landroid/safetycenter/SafetySourceErrorDetails;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 12

    .line 216
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataValidator:Lcom/android/safetycenter/data/SafetySourceDataValidator;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/safetycenter/data/SafetySourceDataValidator;->validateRequest(Landroid/safetycenter/SafetySourceData;ZLjava/lang/String;Ljava/lang/String;I)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_f

    return p3

    .line 224
    :cond_f
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceErrorDetails;->getSafetyEvent()Landroid/safetycenter/SafetyEvent;

    move-result-object v6

    .line 225
    invoke-static {v3, v5}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object v1

    .line 231
    invoke-virtual {v6}, Landroid/safetycenter/SafetyEvent;->getType()I

    move-result p2

    const/16 p4, 0xc8

    if-ne p2, p4, :cond_27

    .line 232
    iget-object p2, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    invoke-virtual {p2}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->getRefreshReason()Ljava/lang/Integer;

    move-result-object p2

    :goto_25
    move-object v3, p2

    goto :goto_29

    :cond_27
    const/4 p2, 0x0

    goto :goto_25

    .line 237
    :goto_29
    iget-object p2, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    invoke-virtual {p2, v1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->sourceHasError(Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result p2

    const/4 p4, 0x1

    xor-int/2addr p2, p4

    .line 239
    invoke-direct {p0, v1, v6, p4, p2}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->processSafetyEvent(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetyEvent;ZZ)Z

    move-result p2

    .line 241
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    .line 242
    invoke-virtual {v0, v1, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->reportSafetySourceError(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceErrorDetails;)Z

    move-result v4

    if-nez v4, :cond_3f

    if-eqz p2, :cond_40

    :cond_3f
    move p3, p4

    :cond_40
    if-eqz p3, :cond_47

    .line 247
    iget-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p1, v5}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->updateIssues(I)V

    .line 250
    :cond_47
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceStateCollectedLogger:Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;

    const/4 v2, 0x0

    invoke-virtual/range {v0 .. v6}, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->writeSourceUpdatedAtom(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;Ljava/lang/Integer;ZILandroid/safetycenter/SafetyEvent;)V

    return p3
.end method

.method public setSafetySourceData(Landroid/safetycenter/SafetySourceData;Ljava/lang/String;Landroid/safetycenter/SafetyEvent;Ljava/lang/String;I)Z
    .registers 13

    .line 138
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataValidator:Lcom/android/safetycenter/data/SafetySourceDataValidator;

    const/4 v2, 0x0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/android/safetycenter/data/SafetySourceDataValidator;->validateRequest(Landroid/safetycenter/SafetySourceData;ZLjava/lang/String;Ljava/lang/String;I)Z

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_f

    return p2

    .line 146
    :cond_f
    invoke-static {v3, v5}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object p1

    .line 152
    invoke-virtual {p3}, Landroid/safetycenter/SafetyEvent;->getType()I

    move-result p4

    const/16 p5, 0xc8

    if-ne p4, p5, :cond_23

    .line 153
    iget-object p4, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    invoke-virtual {p4}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->getRefreshReason()Ljava/lang/Integer;

    move-result-object p4

    :goto_21
    move-object v3, p4

    goto :goto_25

    :cond_23
    const/4 p4, 0x0

    goto :goto_21

    .line 158
    :goto_25
    iget-object p4, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    .line 159
    invoke-virtual {p4, p1, v1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->sourceHasData(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;)Z

    move-result p4

    const/4 p5, 0x1

    xor-int/2addr p4, p5

    .line 161
    invoke-direct {p0, p1, p3, p2, p4}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->processSafetyEvent(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetyEvent;ZZ)Z

    move-result p4

    .line 163
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    .line 164
    invoke-virtual {v0, p1, v1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->setSafetySourceData(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;)Z

    move-result v4

    if-nez v4, :cond_3b

    if-eqz p4, :cond_3c

    :cond_3b
    move p2, p5

    :cond_3c
    if-eqz p2, :cond_43

    .line 168
    iget-object p4, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    invoke-virtual {p4, v5}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->updateIssues(I)V

    .line 171
    :cond_43
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceStateCollectedLogger:Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;

    move-object v6, p3

    move-object v2, v1

    move-object v1, p1

    invoke-virtual/range {v0 .. v6}, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->writeSourceUpdatedAtom(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;Ljava/lang/Integer;ZILandroid/safetycenter/SafetyEvent;)V

    return p2
.end method

.method public sourceHasError(Lcom/android/safetycenter/SafetySourceKey;)Z
    .registers 2

    .line 484
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->sourceHasError(Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result p0

    return p0
.end method

.method public unmarkSafetyCenterIssueActionInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Landroid/safetycenter/SafetySourceIssue;I)Z
    .registers 5

    .line 294
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterInFlightIssueActionRepository:Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;

    .line 295
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->unmarkSafetyCenterIssueActionInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Landroid/safetycenter/SafetySourceIssue;I)Z

    move-result p2

    if-eqz p2, :cond_15

    .line 298
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterDataManager;->mSafetyCenterIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    .line 299
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result p1

    .line 298
    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->updateIssues(I)V

    :cond_15
    return p2
.end method
