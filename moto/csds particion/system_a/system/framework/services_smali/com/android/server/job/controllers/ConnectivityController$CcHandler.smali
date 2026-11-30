.class Lcom/android/server/job/controllers/ConnectivityController$CcHandler;
.super Landroid/os/Handler;
.source "ConnectivityController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/job/controllers/ConnectivityController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CcHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/job/controllers/ConnectivityController;


# direct methods
.method constructor <init>(Lcom/android/server/job/controllers/ConnectivityController;Landroid/os/Looper;)V
    .registers 3
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1878
    iput-object p1, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    .line 1879
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1880
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 9
    .param p1, "msg"    # Landroid/os/Message;

    .line 1884
    iget-object v0, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    iget-object v0, v0, Lcom/android/server/job/controllers/StateController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1885
    :try_start_5
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_a4

    goto/16 :goto_9c

    .line 1921
    :pswitch_f
    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1922
    iget-object v1, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    iget-object v1, v1, Lcom/android/server/job/controllers/StateController;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_18
    .catchall {:try_start_5 .. :try_end_18} :catchall_2d

    .line 1923
    :try_start_18
    iget-object v2, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    invoke-static {v2}, Lcom/android/server/job/controllers/ConnectivityController;->-$$Nest$fgetmSystemDefaultNetwork(Lcom/android/server/job/controllers/ConnectivityController;)Landroid/net/Network;

    move-result-object v2

    if-nez v2, :cond_25

    .line 1924
    monitor-exit v1

    goto/16 :goto_9c

    .line 1977
    :catchall_23
    move-exception v2

    goto :goto_2b

    .line 1926
    :cond_25
    invoke-static {}, Lcom/android/server/job/Flags;->batchConnectivityJobsPerNetwork()Z

    .line 1927
    monitor-exit v1

    goto/16 :goto_9c

    .line 1977
    :goto_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_18 .. :try_end_2c} :catchall_23

    .end local p0    # "this":Lcom/android/server/job/controllers/ConnectivityController$CcHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_2c
    throw v2

    .line 1980
    .restart local p0    # "this":Lcom/android/server/job/controllers/ConnectivityController$CcHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_2d
    move-exception v1

    goto/16 :goto_a1

    .line 1908
    :pswitch_30
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 1909
    .local v1, "uid":I
    iget v5, p1, Landroid/os/Message;->arg2:I

    const/4 v6, 0x3

    if-eq v5, v6, :cond_38

    move v3, v4

    .line 1911
    .local v3, "newAllowed":Z
    :cond_38
    iget-object v4, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    iget-object v4, v4, Lcom/android/server/job/controllers/StateController;->mLock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_3d
    .catchall {:try_start_2c .. :try_end_3d} :catchall_2d

    .line 1912
    :try_start_3d
    iget-object v5, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    invoke-static {v5}, Lcom/android/server/job/controllers/ConnectivityController;->-$$Nest$fgetmBackgroundMeteredAllowed(Lcom/android/server/job/controllers/ConnectivityController;)Landroid/util/SparseBooleanArray;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v5

    .line 1913
    .local v5, "oldAllowed":Z
    if-eq v5, v3, :cond_5a

    .line 1914
    iget-object v6, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    invoke-static {v6}, Lcom/android/server/job/controllers/ConnectivityController;->-$$Nest$fgetmBackgroundMeteredAllowed(Lcom/android/server/job/controllers/ConnectivityController;)Landroid/util/SparseBooleanArray;

    move-result-object v6

    invoke-virtual {v6, v1, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 1915
    iget-object v6, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    invoke-static {v6, v1, v2}, Lcom/android/server/job/controllers/ConnectivityController;->-$$Nest$mupdateTrackedJobsLocked(Lcom/android/server/job/controllers/ConnectivityController;ILandroid/net/Network;)V

    goto :goto_5a

    .line 1917
    .end local v5    # "oldAllowed":Z
    :catchall_58
    move-exception v2

    goto :goto_5c

    :cond_5a
    :goto_5a
    monitor-exit v4

    .line 1918
    goto :goto_9c

    .line 1917
    :goto_5c
    monitor-exit v4
    :try_end_5d
    .catchall {:try_start_3d .. :try_end_5d} :catchall_58

    .end local p0    # "this":Lcom/android/server/job/controllers/ConnectivityController$CcHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_5d
    throw v2

    .line 1900
    .end local v1    # "uid":I
    .end local v3    # "newAllowed":Z
    .restart local p0    # "this":Lcom/android/server/job/controllers/ConnectivityController$CcHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :pswitch_5e
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1901
    iget-object v1, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    iget-object v1, v1, Lcom/android/server/job/controllers/StateController;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_67
    .catchall {:try_start_5d .. :try_end_67} :catchall_2d

    .line 1902
    :try_start_67
    iget-object v3, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    invoke-static {v3}, Lcom/android/server/job/controllers/ConnectivityController;->-$$Nest$fgetmBackgroundMeteredAllowed(Lcom/android/server/job/controllers/ConnectivityController;)Landroid/util/SparseBooleanArray;

    move-result-object v3

    invoke-virtual {v3}, Landroid/util/SparseBooleanArray;->clear()V

    .line 1903
    iget-object v3, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    const/4 v4, -0x1

    invoke-static {v3, v4, v2}, Lcom/android/server/job/controllers/ConnectivityController;->-$$Nest$mupdateTrackedJobsLocked(Lcom/android/server/job/controllers/ConnectivityController;ILandroid/net/Network;)V

    .line 1904
    monitor-exit v1

    .line 1905
    goto :goto_9c

    .line 1904
    :catchall_78
    move-exception v2

    monitor-exit v1
    :try_end_7a
    .catchall {:try_start_67 .. :try_end_7a} :catchall_78

    .end local p0    # "this":Lcom/android/server/job/controllers/ConnectivityController$CcHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_7a
    throw v2

    .line 1893
    .restart local p0    # "this":Lcom/android/server/job/controllers/ConnectivityController$CcHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :pswitch_7b
    iget-object v1, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    iget-object v1, v1, Lcom/android/server/job/controllers/StateController;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_80
    .catchall {:try_start_7a .. :try_end_80} :catchall_2d

    .line 1894
    :try_start_80
    iget v2, p1, Landroid/os/Message;->arg1:I

    if-ne v2, v4, :cond_85

    move v3, v4

    :cond_85
    move v2, v3

    .line 1895
    .local v2, "allowThrottle":Z
    iget-object v3, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    invoke-static {v3, v2}, Lcom/android/server/job/controllers/ConnectivityController;->-$$Nest$mupdateAllTrackedJobsLocked(Lcom/android/server/job/controllers/ConnectivityController;Z)V

    .line 1896
    .end local v2    # "allowThrottle":Z
    monitor-exit v1

    .line 1897
    goto :goto_9c

    .line 1896
    :catchall_8d
    move-exception v2

    monitor-exit v1
    :try_end_8f
    .catchall {:try_start_80 .. :try_end_8f} :catchall_8d

    .end local p0    # "this":Lcom/android/server/job/controllers/ConnectivityController$CcHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_8f
    throw v2

    .line 1887
    .restart local p0    # "this":Lcom/android/server/job/controllers/ConnectivityController$CcHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :pswitch_90
    iget-object v1, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    iget-object v1, v1, Lcom/android/server/job/controllers/StateController;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_95
    .catchall {:try_start_8f .. :try_end_95} :catchall_2d

    .line 1888
    :try_start_95
    iget-object v2, p0, Lcom/android/server/job/controllers/ConnectivityController$CcHandler;->this$0:Lcom/android/server/job/controllers/ConnectivityController;

    invoke-static {v2}, Lcom/android/server/job/controllers/ConnectivityController;->-$$Nest$mmaybeAdjustRegisteredCallbacksLocked(Lcom/android/server/job/controllers/ConnectivityController;)V

    .line 1889
    monitor-exit v1
    :try_end_9b
    .catchall {:try_start_95 .. :try_end_9b} :catchall_9e

    .line 1890
    nop

    .line 1980
    :goto_9c
    :try_start_9c
    monitor-exit v0
    :try_end_9d
    .catchall {:try_start_9c .. :try_end_9d} :catchall_2d

    .line 1981
    return-void

    .line 1889
    :catchall_9e
    move-exception v2

    :try_start_9f
    monitor-exit v1
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_9e

    .end local p0    # "this":Lcom/android/server/job/controllers/ConnectivityController$CcHandler;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_a0
    throw v2

    .line 1980
    .restart local p0    # "this":Lcom/android/server/job/controllers/ConnectivityController$CcHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_a1
    monitor-exit v0
    :try_end_a2
    .catchall {:try_start_a0 .. :try_end_a2} :catchall_2d

    throw v1

    nop

    :pswitch_data_a4
    .packed-switch 0x0
        :pswitch_90
        :pswitch_7b
        :pswitch_5e
        :pswitch_30
        :pswitch_f
    .end packed-switch
.end method
