.class Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;
.super Landroid/net/INetworkStatsSession$Stub;
.source "NetworkStatsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->openSessionInternal(ILjava/lang/String;)Landroid/net/INetworkStatsSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final mAccessLevel:I

.field private final mCallingPackage:Ljava/lang/String;

.field private final mCallingUid:I

.field private mUidComplete:Landroid/net/NetworkStatsCollection;

.field private mUidTagComplete:Landroid/net/NetworkStatsCollection;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

.field final synthetic val$callingPackage:Ljava/lang/String;

.field final synthetic val$restrictedFlags:I


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Ljava/lang/String;I)V
    .registers 4

    .line 1634
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$callingPackage:Ljava/lang/String;

    iput p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$restrictedFlags:I

    invoke-direct {p0}, Landroid/net/INetworkStatsSession$Stub;-><init>()V

    .line 1635
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p3

    iput p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    .line 1636
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingPackage:Ljava/lang/String;

    .line 1638
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$mcheckAccessLevel(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    return-void
.end method

.method private getUidComplete()Landroid/net/NetworkStatsCollection;
    .registers 3

    .line 1645
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmStatsLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1646
    :try_start_7
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mUidComplete:Landroid/net/NetworkStatsCollection;

    if-nez v1, :cond_1a

    .line 1647
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmUidRecorder(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getOrLoadCompleteLocked()Landroid/net/NetworkStatsCollection;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mUidComplete:Landroid/net/NetworkStatsCollection;

    goto :goto_1a

    :catchall_18
    move-exception p0

    goto :goto_1e

    .line 1649
    :cond_1a
    :goto_1a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mUidComplete:Landroid/net/NetworkStatsCollection;

    monitor-exit v0

    return-object p0

    .line 1650
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_18

    throw p0
.end method

.method private getUidTagComplete()Landroid/net/NetworkStatsCollection;
    .registers 3

    .line 1654
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmStatsLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1655
    :try_start_7
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mUidTagComplete:Landroid/net/NetworkStatsCollection;

    if-nez v1, :cond_1a

    .line 1656
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$fgetmUidTagRecorder(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getOrLoadCompleteLocked()Landroid/net/NetworkStatsCollection;

    move-result-object v1

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mUidTagComplete:Landroid/net/NetworkStatsCollection;

    goto :goto_1a

    :catchall_18
    move-exception p0

    goto :goto_1e

    .line 1658
    :cond_1a
    :goto_1a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mUidTagComplete:Landroid/net/NetworkStatsCollection;

    monitor-exit v0

    return-object p0

    .line 1659
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_18

    throw p0
.end method


# virtual methods
.method public close()V
    .registers 2

    const/4 v0, 0x0

    .line 1768
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mUidComplete:Landroid/net/NetworkStatsCollection;

    .line 1769
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mUidTagComplete:Landroid/net/NetworkStatsCollection;

    return-void
.end method

.method public getDeviceSummaryForNetwork(Landroid/net/NetworkTemplate;JJ)Landroid/net/NetworkStats;
    .registers 17

    .line 1670
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$callingPackage:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$menforceTemplatePermissions(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;Ljava/lang/String;)V

    .line 1671
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$restrictedFlags:I

    iget v9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    iget v10, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    move-object v3, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-static/range {v2 .. v10}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$minternalGetSummaryForNetwork(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;IJJII)Landroid/net/NetworkStats;

    move-result-object p0

    return-object p0
.end method

.method public getHistoryForNetwork(Landroid/net/NetworkTemplate;I)Landroid/net/NetworkStatsHistory;
    .registers 15

    .line 1686
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$callingPackage:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$menforceTemplatePermissions(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;Ljava/lang/String;)V

    .line 1687
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$restrictedFlags:I

    iget v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    iget v7, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    const-wide/high16 v8, -0x8000000000000000L

    const-wide v10, 0x7fffffffffffffffL

    move-object v3, p1

    move v5, p2

    invoke-static/range {v2 .. v11}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$minternalGetHistoryForNetwork(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;IIIIJJ)Landroid/net/NetworkStatsHistory;

    move-result-object p0

    return-object p0
.end method

.method public getHistoryForUid(Landroid/net/NetworkTemplate;IIII)Landroid/net/NetworkStatsHistory;
    .registers 22

    move-object/from16 v0, p0

    .line 1735
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$callingPackage:Ljava/lang/String;

    move-object/from16 v4, p1

    invoke-static {v1, v4, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$menforceTemplatePermissions(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;Ljava/lang/String;)V

    if-nez p4, :cond_2a

    .line 1738
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->getUidComplete()Landroid/net/NetworkStatsCollection;

    move-result-object v3

    iget v14, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    iget v15, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    const/4 v5, 0x0

    const-wide/high16 v10, -0x8000000000000000L

    const-wide v12, 0x7fffffffffffffffL

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    invoke-virtual/range {v3 .. v15}, Landroid/net/NetworkStatsCollection;->getHistory(Landroid/net/NetworkTemplate;Landroid/telephony/SubscriptionPlan;IIIIJJII)Landroid/net/NetworkStatsHistory;

    move-result-object v0

    return-object v0

    .line 1741
    :cond_2a
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->getUidTagComplete()Landroid/net/NetworkStatsCollection;

    move-result-object v3

    iget v14, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    iget v15, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    const/4 v5, 0x0

    const-wide/high16 v10, -0x8000000000000000L

    const-wide v12, 0x7fffffffffffffffL

    move-object/from16 v4, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    invoke-virtual/range {v3 .. v15}, Landroid/net/NetworkStatsCollection;->getHistory(Landroid/net/NetworkTemplate;Landroid/telephony/SubscriptionPlan;IIIIJJII)Landroid/net/NetworkStatsHistory;

    move-result-object v0

    return-object v0
.end method

.method public getHistoryIntervalForNetwork(Landroid/net/NetworkTemplate;IJJ)Landroid/net/NetworkStatsHistory;
    .registers 19

    .line 1694
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$callingPackage:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$menforceTemplatePermissions(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;Ljava/lang/String;)V

    .line 1697
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$restrictedFlags:I

    iget v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    iget v7, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    move-object v3, p1

    move v5, p2

    move-wide v8, p3

    move-wide/from16 v10, p5

    invoke-static/range {v2 .. v11}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$minternalGetHistoryForNetwork(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;IIIIJJ)Landroid/net/NetworkStatsHistory;

    move-result-object p0

    return-object p0
.end method

.method public getHistoryIntervalForUid(Landroid/net/NetworkTemplate;IIIIJJ)Landroid/net/NetworkStatsHistory;
    .registers 26

    move-object/from16 v0, p0

    .line 1750
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$callingPackage:Ljava/lang/String;

    move-object/from16 v4, p1

    invoke-static {v1, v4, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$menforceTemplatePermissions(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;Ljava/lang/String;)V

    if-nez p4, :cond_27

    .line 1755
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->getUidComplete()Landroid/net/NetworkStatsCollection;

    move-result-object v3

    iget v14, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    iget v15, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    const/4 v5, 0x0

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move-wide/from16 v10, p6

    move-wide/from16 v12, p8

    invoke-virtual/range {v3 .. v15}, Landroid/net/NetworkStatsCollection;->getHistory(Landroid/net/NetworkTemplate;Landroid/telephony/SubscriptionPlan;IIIIJJII)Landroid/net/NetworkStatsHistory;

    move-result-object v0

    return-object v0

    .line 1757
    :cond_27
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    move/from16 v6, p2

    if-ne v6, v1, :cond_49

    .line 1758
    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->getUidTagComplete()Landroid/net/NetworkStatsCollection;

    move-result-object v3

    iget v14, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    iget v15, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    const/4 v5, 0x0

    move-object/from16 v4, p1

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move-wide/from16 v10, p6

    move-wide/from16 v12, p8

    invoke-virtual/range {v3 .. v15}, Landroid/net/NetworkStatsCollection;->getHistory(Landroid/net/NetworkTemplate;Landroid/telephony/SubscriptionPlan;IIIIJJII)Landroid/net/NetworkStatsHistory;

    move-result-object v0

    return-object v0

    .line 1761
    :cond_49
    new-instance v1, Ljava/lang/SecurityException;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingPackage:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Calling package "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " cannot access tag information from a different uid"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getRelevantUids()[I
    .registers 2

    .line 1664
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->getUidComplete()Landroid/net/NetworkStatsCollection;

    move-result-object v0

    iget p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    invoke-virtual {v0, p0}, Landroid/net/NetworkStatsCollection;->getRelevantUids(I)[I

    move-result-object p0

    return-object p0
.end method

.method public getSummaryForAllUid(Landroid/net/NetworkTemplate;JJZ)Landroid/net/NetworkStats;
    .registers 17

    .line 1704
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$callingPackage:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$menforceTemplatePermissions(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;Ljava/lang/String;)V

    .line 1706
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->getUidComplete()Landroid/net/NetworkStatsCollection;

    move-result-object v2

    iget v8, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    iget v9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .line 1707
    invoke-virtual/range {v2 .. v9}, Landroid/net/NetworkStatsCollection;->getSummary(Landroid/net/NetworkTemplate;JJII)Landroid/net/NetworkStats;

    move-result-object v0

    if-eqz p6, :cond_2a

    .line 1709
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->getUidTagComplete()Landroid/net/NetworkStatsCollection;

    move-result-object v1

    iget v7, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    iget v8, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 1710
    invoke-virtual/range {v1 .. v8}, Landroid/net/NetworkStatsCollection;->getSummary(Landroid/net/NetworkTemplate;JJII)Landroid/net/NetworkStats;

    move-result-object p0

    .line 1711
    invoke-virtual {v0, p0}, Landroid/net/NetworkStats;->combineAllValues(Landroid/net/NetworkStats;)V

    :cond_2a
    return-object v0
.end method

.method public getSummaryForNetwork(Landroid/net/NetworkTemplate;JJ)Landroid/net/NetworkStats;
    .registers 17

    .line 1678
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$callingPackage:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$menforceTemplatePermissions(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;Ljava/lang/String;)V

    .line 1679
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$restrictedFlags:I

    iget v9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    iget v10, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    move-object v3, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-static/range {v2 .. v10}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$minternalGetSummaryForNetwork(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;IJJII)Landroid/net/NetworkStats;

    move-result-object p0

    return-object p0
.end method

.method public getTaggedSummaryForAllUid(Landroid/net/NetworkTemplate;JJ)Landroid/net/NetworkStats;
    .registers 16

    .line 1722
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->this$0:Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->val$callingPackage:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->-$$Nest$menforceTemplatePermissions(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;Ljava/lang/String;)V

    .line 1724
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->getUidTagComplete()Landroid/net/NetworkStatsCollection;

    move-result-object v2

    iget v8, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mAccessLevel:I

    iget v9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;->mCallingUid:I

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    .line 1725
    invoke-virtual/range {v2 .. v9}, Landroid/net/NetworkStatsCollection;->getSummary(Landroid/net/NetworkTemplate;JJII)Landroid/net/NetworkStats;

    move-result-object p0

    return-object p0
.end method
