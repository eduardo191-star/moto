.class Lcom/android/server/net/NetworkPolicyManagerService$15;
.super Ljava/lang/Object;
.source "NetworkPolicyManagerService.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/net/NetworkPolicyManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/net/NetworkPolicyManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/net/NetworkPolicyManagerService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/net/NetworkPolicyManagerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5761
    iput-object p1, p0, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 18
    .param p1, "msg"    # Landroid/os/Message;

    .line 5764
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget v0, v2, Landroid/os/Message;->what:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_406

    .line 6002
    :pswitch_b
    return v3

    .line 5837
    :pswitch_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 5838
    .local v5, "now":J
    const-wide v7, 0x7fffffffffffffffL

    .line 5839
    .local v7, "nextCheckTime":J
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    iget-object v9, v0, Lcom/android/server/net/NetworkPolicyManagerService;->mUidRulesFirstLock:Ljava/lang/Object;

    monitor-enter v9

    .line 5840
    :try_start_1a
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v0}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmBackgroundTransitioningUids(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/util/SparseLongArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseLongArray;->size()I

    move-result v0

    sub-int/2addr v0, v4

    .local v0, "i":I
    :goto_25
    if-ltz v0, :cond_5d

    .line 5841
    iget-object v10, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v10}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmBackgroundTransitioningUids(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/util/SparseLongArray;

    move-result-object v10

    invoke-virtual {v10, v0}, Landroid/util/SparseLongArray;->valueAt(I)J

    move-result-wide v10

    .line 5842
    .local v10, "completionTimeMs":J
    cmp-long v12, v10, v5

    if-lez v12, :cond_3d

    .line 5843
    invoke-static {v7, v8, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    move-wide v7, v12

    .line 5844
    goto :goto_5a

    .line 5856
    .end local v0    # "i":I
    .end local v10    # "completionTimeMs":J
    :catchall_3b
    move-exception v0

    goto :goto_77

    .line 5846
    .restart local v0    # "i":I
    .restart local v10    # "completionTimeMs":J
    :cond_3d
    iget-object v12, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v12}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmBackgroundTransitioningUids(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/util/SparseLongArray;

    move-result-object v12

    invoke-virtual {v12, v0}, Landroid/util/SparseLongArray;->keyAt(I)I

    move-result v12

    .line 5847
    .local v12, "uid":I
    iget-object v13, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v13}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmBackgroundTransitioningUids(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/util/SparseLongArray;

    move-result-object v13

    invoke-virtual {v13, v0}, Landroid/util/SparseLongArray;->removeAt(I)V

    .line 5848
    iget-object v13, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-virtual {v13, v12}, Lcom/android/server/net/NetworkPolicyManagerService;->updateRuleForBackgroundUL(I)V

    .line 5849
    iget-object v13, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v13, v12, v3}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mupdateRulesForPowerRestrictionsUL(Lcom/android/server/net/NetworkPolicyManagerService;IZ)V

    .line 5840
    .end local v10    # "completionTimeMs":J
    .end local v12    # "uid":I
    :goto_5a
    add-int/lit8 v0, v0, -0x1

    goto :goto_25

    :cond_5d
    nop

    .line 5851
    .end local v0    # "i":I
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v0, v7, v8}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fputmNextProcessBackgroundUidsTime(Lcom/android/server/net/NetworkPolicyManagerService;J)V

    .line 5852
    const-wide v10, 0x7fffffffffffffffL

    cmp-long v0, v7, v10

    if-gez v0, :cond_75

    .line 5853
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    iget-object v0, v0, Lcom/android/server/net/NetworkPolicyManagerService;->mHandler:Landroid/os/Handler;

    const/16 v3, 0x18

    invoke-virtual {v0, v3, v7, v8}, Landroid/os/Handler;->sendEmptyMessageAtTime(IJ)Z

    .line 5856
    :cond_75
    monitor-exit v9

    .line 5857
    return v4

    .line 5856
    :goto_77
    monitor-exit v9
    :try_end_78
    .catchall {:try_start_1a .. :try_end_78} :catchall_3b

    throw v0

    .line 5973
    .end local v5    # "now":J
    .end local v7    # "nextCheckTime":J
    :pswitch_79
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/util/SparseArray;

    .line 5974
    .local v0, "uidStateUpdates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/os/SomeArgs;>;"
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v3

    .line 5975
    .local v3, "uidsSize":I
    iget-object v5, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v5}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v5

    .line 5976
    .local v5, "listenersSize":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_8c
    if-ge v6, v5, :cond_e8

    .line 5977
    iget-object v7, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v7}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v7

    check-cast v7, Landroid/net/INetworkPolicyListener;

    .line 5978
    .local v7, "listener":Landroid/net/INetworkPolicyListener;
    const/4 v8, 0x0

    .local v8, "uidIndex":I
    :goto_9b
    if-ge v8, v3, :cond_e3

    .line 5979
    invoke-virtual {v0, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v9

    .line 5980
    .local v9, "uid":I
    invoke-virtual {v0, v8}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/internal/os/SomeArgs;

    .line 5981
    .local v10, "someArgs":Lcom/android/internal/os/SomeArgs;
    iget v11, v10, Lcom/android/internal/os/SomeArgs;->argi1:I

    .line 5982
    .local v11, "oldBlockedReasons":I
    iget v12, v10, Lcom/android/internal/os/SomeArgs;->argi2:I

    .line 5983
    .local v12, "newBlockedReasons":I
    iget v13, v10, Lcom/android/internal/os/SomeArgs;->argi3:I

    .line 5985
    .local v13, "uidRules":I
    iget-object v14, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v14, v7, v9, v11, v12}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mdispatchBlockedReasonChanged(Lcom/android/server/net/NetworkPolicyManagerService;Landroid/net/INetworkPolicyListener;III)V

    .line 5987
    invoke-static {}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$sfgetLOGV()Z

    move-result v14

    if-eqz v14, :cond_da

    .line 5988
    const-string v14, "NetworkPolicy"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Dispatching rules="

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Landroid/net/NetworkPolicyManager;->uidRulesToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " for uid="

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5991
    :cond_da
    iget-object v4, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v4, v7, v9, v13}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mdispatchUidRulesChanged(Lcom/android/server/net/NetworkPolicyManagerService;Landroid/net/INetworkPolicyListener;II)V

    .line 5978
    .end local v9    # "uid":I
    .end local v10    # "someArgs":Lcom/android/internal/os/SomeArgs;
    .end local v11    # "oldBlockedReasons":I
    .end local v12    # "newBlockedReasons":I
    .end local v13    # "uidRules":I
    add-int/lit8 v8, v8, 0x1

    const/4 v4, 0x1

    goto :goto_9b

    :cond_e3
    nop

    .line 5976
    .end local v7    # "listener":Landroid/net/INetworkPolicyListener;
    .end local v8    # "uidIndex":I
    add-int/lit8 v6, v6, 0x1

    const/4 v4, 0x1

    goto :goto_8c

    :cond_e8
    nop

    .line 5994
    .end local v6    # "i":I
    iget-object v4, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v4}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5996
    const/4 v4, 0x0

    .local v4, "uidIndex":I
    :goto_f3
    if-ge v4, v3, :cond_101

    .line 5997
    invoke-virtual {v0, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/internal/os/SomeArgs;

    invoke-virtual {v6}, Lcom/android/internal/os/SomeArgs;->recycle()V

    .line 5996
    add-int/lit8 v4, v4, 0x1

    goto :goto_f3

    :cond_101
    nop

    .line 5999
    .end local v4    # "uidIndex":I
    const/4 v4, 0x1

    return v4

    .line 5944
    .end local v0    # "uidStateUpdates":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/os/SomeArgs;>;"
    .end local v3    # "uidsSize":I
    .end local v5    # "listenersSize":I
    :pswitch_104
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    iget-object v4, v0, Lcom/android/server/net/NetworkPolicyManagerService;->mUidRulesFirstLock:Ljava/lang/Object;

    monitor-enter v4

    .line 5945
    :try_start_109
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    iget-object v5, v0, Lcom/android/server/net/NetworkPolicyManagerService;->mNetworkPoliciesSecondLock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_10e
    .catchall {:try_start_109 .. :try_end_10e} :catchall_14d

    .line 5946
    :try_start_10e
    iget v0, v2, Landroid/os/Message;->arg1:I

    .line 5947
    .local v0, "subId":I
    iget v6, v2, Landroid/os/Message;->arg2:I

    iget-object v7, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    iget-object v7, v7, Lcom/android/server/net/NetworkPolicyManagerService;->mSetSubscriptionPlansIds:Landroid/util/SparseIntArray;

    invoke-virtual {v7, v0}, Landroid/util/SparseIntArray;->get(I)I

    move-result v7

    if-ne v6, v7, :cond_13c

    .line 5948
    invoke-static {}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$sfgetLOGD()Z

    move-result v6

    if-eqz v6, :cond_12c

    const-string v6, "NetworkPolicy"

    const-string v7, "Clearing expired subscription plans."

    invoke-static {v6, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_12c

    .line 5955
    .end local v0    # "subId":I
    :catchall_12a
    move-exception v0

    goto :goto_14f

    .line 5949
    .restart local v0    # "subId":I
    :cond_12c
    :goto_12c
    iget-object v6, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    new-array v8, v3, [Landroid/telephony/SubscriptionPlan;

    iget-object v3, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v11, v3

    check-cast v11, Ljava/lang/String;

    const-wide/16 v9, 0x0

    move v7, v0

    invoke-static/range {v6 .. v11}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$msetSubscriptionPlansInternal(Lcom/android/server/net/NetworkPolicyManagerService;I[Landroid/telephony/SubscriptionPlan;JLjava/lang/String;)V

    goto :goto_149

    .line 5953
    :cond_13c
    invoke-static {}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$sfgetLOGD()Z

    move-result v3

    if-eqz v3, :cond_149

    const-string v3, "NetworkPolicy"

    const-string v6, "Ignoring stale CLEAR_SUBSCRIPTION_PLANS."

    invoke-static {v3, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5955
    .end local v0    # "subId":I
    :cond_149
    :goto_149
    monitor-exit v5
    :try_end_14a
    .catchall {:try_start_10e .. :try_end_14a} :catchall_12a

    .line 5956
    :try_start_14a
    monitor-exit v4
    :try_end_14b
    .catchall {:try_start_14a .. :try_end_14b} :catchall_14d

    .line 5957
    const/4 v0, 0x1

    return v0

    .line 5956
    :catchall_14d
    move-exception v0

    goto :goto_151

    .line 5955
    :goto_14f
    :try_start_14f
    monitor-exit v5
    :try_end_150
    .catchall {:try_start_14f .. :try_end_150} :catchall_12a

    .end local p0    # "this":Lcom/android/server/net/NetworkPolicyManagerService$15;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_150
    throw v0

    .line 5956
    .restart local p0    # "this":Lcom/android/server/net/NetworkPolicyManagerService$15;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_151
    monitor-exit v4
    :try_end_152
    .catchall {:try_start_150 .. :try_end_152} :catchall_14d

    throw v0

    .line 5960
    :pswitch_153
    iget v0, v2, Landroid/os/Message;->arg1:I

    .line 5961
    .local v0, "uid":I
    iget v3, v2, Landroid/os/Message;->arg2:I

    .line 5962
    .local v3, "newBlockedReasons":I
    iget-object v4, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 5963
    .local v4, "oldBlockedReasons":I
    iget-object v5, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v5}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v5

    .line 5964
    .local v5, "length":I
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_16a
    if-ge v6, v5, :cond_180

    .line 5965
    iget-object v7, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v7}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v7

    check-cast v7, Landroid/net/INetworkPolicyListener;

    .line 5966
    .restart local v7    # "listener":Landroid/net/INetworkPolicyListener;
    iget-object v8, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v8, v7, v0, v4, v3}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mdispatchBlockedReasonChanged(Lcom/android/server/net/NetworkPolicyManagerService;Landroid/net/INetworkPolicyListener;III)V

    .line 5964
    .end local v7    # "listener":Landroid/net/INetworkPolicyListener;
    add-int/lit8 v6, v6, 0x1

    goto :goto_16a

    :cond_180
    nop

    .line 5969
    .end local v6    # "i":I
    iget-object v6, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v6}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v6

    invoke-virtual {v6}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5970
    const/4 v6, 0x1

    return v6

    .line 5791
    .end local v0    # "uid":I
    .end local v3    # "newBlockedReasons":I
    .end local v4    # "oldBlockedReasons":I
    .end local v5    # "length":I
    :pswitch_18c
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v0}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmNetworkStats(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/app/usage/NetworkStatsManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/usage/NetworkStatsManager;->forceUpdate()V

    .line 5793
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    iget-object v3, v0, Lcom/android/server/net/NetworkPolicyManagerService;->mNetworkPoliciesSecondLock:Ljava/lang/Object;

    monitor-enter v3

    .line 5796
    :try_start_19a
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-virtual {v0}, Lcom/android/server/net/NetworkPolicyManagerService;->updateNetworkRulesNL()V

    .line 5797
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-virtual {v0}, Lcom/android/server/net/NetworkPolicyManagerService;->updateNetworkEnabledNL()V

    .line 5798
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-virtual {v0}, Lcom/android/server/net/NetworkPolicyManagerService;->updateNotificationsNL()V

    .line 5799
    monitor-exit v3

    .line 5800
    const/4 v0, 0x1

    return v0

    .line 5799
    :catchall_1ac
    move-exception v0

    monitor-exit v3
    :try_end_1ae
    .catchall {:try_start_19a .. :try_end_1ae} :catchall_1ac

    throw v0

    .line 5933
    :pswitch_1af
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [Landroid/telephony/SubscriptionPlan;

    .line 5934
    .local v0, "plans":[Landroid/telephony/SubscriptionPlan;
    iget v3, v2, Landroid/os/Message;->arg1:I

    .line 5935
    .local v3, "subId":I
    iget-object v4, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v4}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v4

    .line 5936
    .local v4, "length":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1c0
    if-ge v5, v4, :cond_1d6

    .line 5937
    iget-object v6, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v6}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v6

    check-cast v6, Landroid/net/INetworkPolicyListener;

    .line 5938
    .local v6, "listener":Landroid/net/INetworkPolicyListener;
    iget-object v7, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v7, v6, v3, v0}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mdispatchSubscriptionPlansChanged(Lcom/android/server/net/NetworkPolicyManagerService;Landroid/net/INetworkPolicyListener;I[Landroid/telephony/SubscriptionPlan;)V

    .line 5936
    .end local v6    # "listener":Landroid/net/INetworkPolicyListener;
    add-int/lit8 v5, v5, 0x1

    goto :goto_1c0

    :cond_1d6
    nop

    .line 5940
    .end local v5    # "i":I
    iget-object v5, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v5}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5941
    const/4 v5, 0x1

    return v5

    .line 5927
    .end local v0    # "plans":[Landroid/telephony/SubscriptionPlan;
    .end local v3    # "subId":I
    .end local v4    # "length":I
    :pswitch_1e2
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/net/NetworkTemplate;

    .line 5928
    .local v0, "template":Landroid/net/NetworkTemplate;
    iget v4, v2, Landroid/os/Message;->arg1:I

    if-eqz v4, :cond_1eb

    const/4 v3, 0x1

    .line 5929
    .local v3, "enabled":Z
    :cond_1eb
    iget-object v4, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v4, v0, v3}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$msetNetworkTemplateEnabledInner(Lcom/android/server/net/NetworkPolicyManagerService;Landroid/net/NetworkTemplate;Z)V

    .line 5930
    const/4 v4, 0x1

    return v4

    .line 5921
    .end local v0    # "template":Landroid/net/NetworkTemplate;
    .end local v3    # "enabled":Z
    :pswitch_1f2
    iget v0, v2, Landroid/os/Message;->arg1:I

    .line 5922
    .local v0, "userId":I
    iget-object v3, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/util/Set;

    .line 5923
    .local v3, "packageNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v5, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v5, v3, v0}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$msetMeteredRestrictedPackagesInternal(Lcom/android/server/net/NetworkPolicyManagerService;Ljava/util/Set;I)V

    .line 5924
    return v4

    .line 5906
    .end local v0    # "userId":I
    .end local v3    # "packageNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :pswitch_1fe
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/os/SomeArgs;

    .line 5907
    .local v0, "args":Lcom/android/internal/os/SomeArgs;
    iget-object v3, v0, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 5908
    .local v3, "subId":I
    iget-object v4, v0, Lcom/android/internal/os/SomeArgs;->arg2:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 5909
    .local v10, "overrideMask":I
    iget-object v4, v0, Lcom/android/internal/os/SomeArgs;->arg3:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 5910
    .local v11, "overrideValue":I
    iget-object v4, v0, Lcom/android/internal/os/SomeArgs;->arg4:Ljava/lang/Object;

    move-object v12, v4

    check-cast v12, [I

    .line 5911
    .local v12, "networkTypes":[I
    iget-object v4, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v4}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v13

    .line 5912
    .local v13, "length":I
    const/4 v4, 0x0

    move v14, v4

    .local v14, "i":I
    :goto_22b
    if-ge v14, v13, :cond_247

    .line 5913
    iget-object v4, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v4}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v4

    invoke-virtual {v4, v14}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    move-object v15, v4

    check-cast v15, Landroid/net/INetworkPolicyListener;

    .line 5914
    .local v15, "listener":Landroid/net/INetworkPolicyListener;
    iget-object v4, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    move-object v5, v15

    move v6, v3

    move v7, v10

    move v8, v11

    move-object v9, v12

    invoke-static/range {v4 .. v9}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mdispatchSubscriptionOverride(Lcom/android/server/net/NetworkPolicyManagerService;Landroid/net/INetworkPolicyListener;III[I)V

    .line 5912
    .end local v15    # "listener":Landroid/net/INetworkPolicyListener;
    add-int/lit8 v14, v14, 0x1

    goto :goto_22b

    :cond_247
    nop

    .line 5917
    .end local v14    # "i":I
    iget-object v4, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v4}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5918
    const/4 v4, 0x1

    return v4

    .line 5902
    .end local v0    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v3    # "subId":I
    .end local v10    # "overrideMask":I
    .end local v11    # "overrideValue":I
    .end local v12    # "networkTypes":[I
    .end local v13    # "length":I
    :pswitch_253
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    iget v3, v2, Landroid/os/Message;->arg1:I

    invoke-static {v0, v3}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mresetUidFirewallRules(Lcom/android/server/net/NetworkPolicyManagerService;I)V

    .line 5903
    return v4

    .line 5860
    :pswitch_25b
    iget v0, v2, Landroid/os/Message;->arg1:I

    .line 5861
    .local v0, "uid":I
    iget v3, v2, Landroid/os/Message;->arg2:I

    .line 5862
    .local v3, "policy":I
    iget-object v4, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Boolean;

    .line 5864
    .local v4, "notifyApp":Ljava/lang/Boolean;
    iget-object v5, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v5}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v5

    .line 5865
    .local v5, "length":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_26e
    if-ge v6, v5, :cond_284

    .line 5866
    iget-object v7, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v7}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v7

    check-cast v7, Landroid/net/INetworkPolicyListener;

    .line 5867
    .restart local v7    # "listener":Landroid/net/INetworkPolicyListener;
    iget-object v8, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v8, v7, v0, v3}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mdispatchUidPoliciesChanged(Lcom/android/server/net/NetworkPolicyManagerService;Landroid/net/INetworkPolicyListener;II)V

    .line 5865
    .end local v7    # "listener":Landroid/net/INetworkPolicyListener;
    add-int/lit8 v6, v6, 0x1

    goto :goto_26e

    :cond_284
    nop

    .line 5869
    .end local v6    # "i":I
    iget-object v6, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v6}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v6

    invoke-virtual {v6}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5871
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_299

    .line 5872
    iget-object v6, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v6, v0, v4}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mbroadcastRestrictBackgroundChanged(Lcom/android/server/net/NetworkPolicyManagerService;ILjava/lang/Boolean;)V

    .line 5874
    :cond_299
    const/4 v6, 0x1

    return v6

    .line 5895
    .end local v0    # "uid":I
    .end local v3    # "policy":I
    .end local v4    # "notifyApp":Ljava/lang/Boolean;
    .end local v5    # "length":I
    :pswitch_29b
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 5896
    .local v0, "iface":Ljava/lang/String;
    iget-object v3, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v3, v0}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mremoveInterfaceLimit(Lcom/android/server/net/NetworkPolicyManagerService;Ljava/lang/String;)V

    .line 5897
    iget-object v3, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v3}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmNetworkStats(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/app/usage/NetworkStatsManager;

    move-result-object v3

    const-wide/16 v5, -0x1

    const-wide/16 v7, -0x1

    move-object v4, v0

    invoke-virtual/range {v3 .. v8}, Landroid/app/usage/NetworkStatsManager;->setStatsProviderWarningAndLimitAsync(Ljava/lang/String;JJ)V

    .line 5899
    const/4 v3, 0x1

    return v3

    .line 5886
    .end local v0    # "iface":Ljava/lang/String;
    :pswitch_2b4
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/net/NetworkPolicyManagerService$IfaceQuotas;

    .line 5888
    .local v0, "val":Lcom/android/server/net/NetworkPolicyManagerService$IfaceQuotas;
    iget-object v3, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    iget-object v4, v0, Lcom/android/server/net/NetworkPolicyManagerService$IfaceQuotas;->iface:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mremoveInterfaceLimit(Lcom/android/server/net/NetworkPolicyManagerService;Ljava/lang/String;)V

    .line 5889
    iget-object v3, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    iget-object v4, v0, Lcom/android/server/net/NetworkPolicyManagerService$IfaceQuotas;->iface:Ljava/lang/String;

    iget-wide v5, v0, Lcom/android/server/net/NetworkPolicyManagerService$IfaceQuotas;->limit:J

    invoke-static {v3, v4, v5, v6}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$msetInterfaceLimit(Lcom/android/server/net/NetworkPolicyManagerService;Ljava/lang/String;J)V

    .line 5890
    iget-object v3, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v3}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmNetworkStats(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/app/usage/NetworkStatsManager;

    move-result-object v4

    iget-object v5, v0, Lcom/android/server/net/NetworkPolicyManagerService$IfaceQuotas;->iface:Ljava/lang/String;

    iget-wide v6, v0, Lcom/android/server/net/NetworkPolicyManagerService$IfaceQuotas;->warning:J

    iget-wide v8, v0, Lcom/android/server/net/NetworkPolicyManagerService$IfaceQuotas;->limit:J

    invoke-virtual/range {v4 .. v9}, Landroid/app/usage/NetworkStatsManager;->setStatsProviderWarningAndLimitAsync(Ljava/lang/String;JJ)V

    .line 5892
    const/4 v3, 0x1

    return v3

    .line 5877
    .end local v0    # "val":Lcom/android/server/net/NetworkPolicyManagerService$IfaceQuotas;
    :pswitch_2d9
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 5880
    .local v3, "lowestRule":J
    const-wide/16 v5, 0x3e8

    div-long v5, v3, v5

    .line 5882
    .local v5, "persistThreshold":J
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v0}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmNetworkStats(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/app/usage/NetworkStatsManager;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Landroid/app/usage/NetworkStatsManager;->setDefaultGlobalAlert(J)V

    .line 5883
    const/4 v0, 0x1

    return v0

    .line 5823
    .end local v3    # "lowestRule":J
    .end local v5    # "persistThreshold":J
    :pswitch_2f0
    iget v0, v2, Landroid/os/Message;->arg1:I

    if-eqz v0, :cond_2f5

    const/4 v3, 0x1

    :cond_2f5
    move v0, v3

    .line 5824
    .local v0, "restrictBackground":Z
    iget-object v3, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v3}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v3

    .line 5825
    .local v3, "length":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_301
    if-ge v4, v3, :cond_317

    .line 5826
    iget-object v5, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v5}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v5

    check-cast v5, Landroid/net/INetworkPolicyListener;

    .line 5827
    .local v5, "listener":Landroid/net/INetworkPolicyListener;
    iget-object v6, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v6, v5, v0}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mdispatchRestrictBackgroundChanged(Lcom/android/server/net/NetworkPolicyManagerService;Landroid/net/INetworkPolicyListener;Z)V

    .line 5825
    .end local v5    # "listener":Landroid/net/INetworkPolicyListener;
    add-int/lit8 v4, v4, 0x1

    goto :goto_301

    :cond_317
    nop

    .line 5829
    .end local v4    # "i":I
    iget-object v4, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v4}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5830
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.net.conn.RESTRICT_BACKGROUND_CHANGED"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 5832
    .local v4, "intent":Landroid/content/Intent;
    const/high16 v5, 0x40000000    # 2.0f

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 5833
    iget-object v5, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v5}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmContext(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/content/Context;

    move-result-object v5

    sget-object v6, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v5, v4, v6}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 5834
    const/4 v5, 0x1

    return v5

    .line 5803
    .end local v0    # "restrictBackground":Z
    .end local v3    # "length":I
    .end local v4    # "intent":Landroid/content/Intent;
    :pswitch_33a
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 5804
    .local v3, "iface":Ljava/lang/String;
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    iget-object v4, v0, Lcom/android/server/net/NetworkPolicyManagerService;->mMeteredIfacesLock:Ljava/lang/Object;

    monitor-enter v4

    .line 5806
    :try_start_344
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v0}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmMeteredIfaces(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/util/ArraySet;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_355

    .line 5807
    monitor-exit v4

    const/4 v0, 0x1

    return v0

    .line 5809
    :catchall_353
    move-exception v0

    goto :goto_379

    :cond_355
    monitor-exit v4
    :try_end_356
    .catchall {:try_start_344 .. :try_end_356} :catchall_353

    .line 5813
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v0}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmNetworkStats(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/app/usage/NetworkStatsManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/usage/NetworkStatsManager;->forceUpdate()V

    .line 5815
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    iget-object v5, v0, Lcom/android/server/net/NetworkPolicyManagerService;->mNetworkPoliciesSecondLock:Ljava/lang/Object;

    monitor-enter v5

    .line 5816
    :try_start_364
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-virtual {v0}, Lcom/android/server/net/NetworkPolicyManagerService;->updateNetworkRulesNL()V

    .line 5817
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-virtual {v0}, Lcom/android/server/net/NetworkPolicyManagerService;->updateNetworkEnabledNL()V

    .line 5818
    iget-object v0, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-virtual {v0}, Lcom/android/server/net/NetworkPolicyManagerService;->updateNotificationsNL()V

    .line 5819
    monitor-exit v5

    .line 5820
    const/4 v0, 0x1

    return v0

    .line 5819
    :catchall_376
    move-exception v0

    monitor-exit v5
    :try_end_378
    .catchall {:try_start_364 .. :try_end_378} :catchall_376

    throw v0

    .line 5809
    :goto_379
    :try_start_379
    monitor-exit v4
    :try_end_37a
    .catchall {:try_start_379 .. :try_end_37a} :catchall_353

    throw v0

    .line 5781
    .end local v3    # "iface":Ljava/lang/String;
    :pswitch_37b
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;

    .line 5782
    .local v0, "meteredIfaces":[Ljava/lang/String;
    iget-object v3, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v3}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v3

    .line 5783
    .local v3, "length":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_38a
    if-ge v4, v3, :cond_3a0

    .line 5784
    iget-object v5, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v5}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v5

    check-cast v5, Landroid/net/INetworkPolicyListener;

    .line 5785
    .restart local v5    # "listener":Landroid/net/INetworkPolicyListener;
    iget-object v6, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v6, v5, v0}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mdispatchMeteredIfacesChanged(Lcom/android/server/net/NetworkPolicyManagerService;Landroid/net/INetworkPolicyListener;[Ljava/lang/String;)V

    .line 5783
    .end local v5    # "listener":Landroid/net/INetworkPolicyListener;
    add-int/lit8 v4, v4, 0x1

    goto :goto_38a

    :cond_3a0
    nop

    .line 5787
    .end local v4    # "i":I
    iget-object v4, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v4}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5788
    const/4 v4, 0x1

    return v4

    .line 5766
    .end local v0    # "meteredIfaces":[Ljava/lang/String;
    .end local v3    # "length":I
    :pswitch_3ac
    iget v0, v2, Landroid/os/Message;->arg1:I

    .line 5767
    .local v0, "uid":I
    iget v3, v2, Landroid/os/Message;->arg2:I

    .line 5768
    .local v3, "uidRules":I
    invoke-static {}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$sfgetLOGV()Z

    move-result v4

    if-eqz v4, :cond_3d8

    .line 5769
    const-string v4, "NetworkPolicy"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Dispatching rules="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Landroid/net/NetworkPolicyManager;->uidRulesToString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " for uid="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5772
    :cond_3d8
    iget-object v4, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v4}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v4

    .line 5773
    .local v4, "length":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_3e3
    if-ge v5, v4, :cond_3f9

    .line 5774
    iget-object v6, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v6}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v6

    check-cast v6, Landroid/net/INetworkPolicyListener;

    .line 5775
    .local v6, "listener":Landroid/net/INetworkPolicyListener;
    iget-object v7, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v7, v6, v0, v3}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$mdispatchUidRulesChanged(Lcom/android/server/net/NetworkPolicyManagerService;Landroid/net/INetworkPolicyListener;II)V

    .line 5773
    .end local v6    # "listener":Landroid/net/INetworkPolicyListener;
    add-int/lit8 v5, v5, 0x1

    goto :goto_3e3

    :cond_3f9
    nop

    .line 5777
    .end local v5    # "i":I
    iget-object v5, v1, Lcom/android/server/net/NetworkPolicyManagerService$15;->this$0:Lcom/android/server/net/NetworkPolicyManagerService;

    invoke-static {v5}, Lcom/android/server/net/NetworkPolicyManagerService;->-$$Nest$fgetmListeners(Lcom/android/server/net/NetworkPolicyManagerService;)Landroid/os/RemoteCallbackList;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 5778
    const/4 v5, 0x1

    return v5

    nop

    :pswitch_data_406
    .packed-switch 0x1
        :pswitch_3ac
        :pswitch_37b
        :pswitch_b
        :pswitch_b
        :pswitch_33a
        :pswitch_2f0
        :pswitch_2d9
        :pswitch_b
        :pswitch_b
        :pswitch_2b4
        :pswitch_29b
        :pswitch_b
        :pswitch_25b
        :pswitch_b
        :pswitch_253
        :pswitch_1fe
        :pswitch_1f2
        :pswitch_1e2
        :pswitch_1af
        :pswitch_18c
        :pswitch_153
        :pswitch_104
        :pswitch_79
        :pswitch_c
    .end packed-switch
.end method
