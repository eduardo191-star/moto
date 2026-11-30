.class final Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;
.super Landroidx/window/common/EmptyLifecycleCallbacksAdapter;
.source "SplitController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/SplitController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LifecycleCallbacks"
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/window/extensions/embedding/SplitController;


# direct methods
.method private constructor <init>(Landroidx/window/extensions/embedding/SplitController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 2840
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    invoke-direct {p0}, Landroidx/window/common/EmptyLifecycleCallbacksAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/window/extensions/embedding/SplitController;Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;-><init>(Landroidx/window/extensions/embedding/SplitController;)V

    return-void
.end method


# virtual methods
.method public onActivityConfigurationChanged(Landroid/app/Activity;)V
    .registers 6
    .param p1, "activity"    # Landroid/app/Activity;

    .line 2909
    invoke-virtual {p1}, Landroid/app/Activity;->isChild()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2912
    return-void

    .line 2914
    :cond_7
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v0, v0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2915
    :try_start_c
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v1, v1, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    .line 2916
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v1

    .line 2917
    .local v1, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    .line 2918
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v3

    .line 2917
    invoke-static {v2, v3, p1}, Landroidx/window/extensions/embedding/SplitController;->-$$Nest$monActivityConfigurationChanged(Landroidx/window/extensions/embedding/SplitController;Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V

    .line 2921
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 2922
    .end local v1    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    monitor-exit v0

    .line 2923
    return-void

    .line 2922
    :catchall_23
    move-exception v1

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_23

    throw v1
.end method

.method public onActivityPostCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 7
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .line 2887
    invoke-virtual {p1}, Landroid/app/Activity;->isChild()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2890
    return-void

    .line 2896
    :cond_7
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v0, v0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2897
    :try_start_c
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v1, v1, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    .line 2898
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v1

    .line 2899
    .local v1, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 2900
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Landroidx/window/extensions/embedding/SplitController;->onActivityCreated(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V

    .line 2903
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 2904
    .end local v1    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    monitor-exit v0

    .line 2905
    return-void

    .line 2904
    :catchall_27
    move-exception v1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_c .. :try_end_29} :catchall_27

    throw v1
.end method

.method public onActivityPostDestroyed(Landroid/app/Activity;)V
    .registers 6
    .param p1, "activity"    # Landroid/app/Activity;

    .line 2944
    invoke-virtual {p1}, Landroid/app/Activity;->isChild()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2947
    return-void

    .line 2949
    :cond_7
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v0, v0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2950
    :try_start_c
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v1, v1, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    .line 2951
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v1

    .line 2952
    .local v1, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 2953
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    .line 2954
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v3

    .line 2953
    invoke-virtual {v2, v3, p1}, Landroidx/window/extensions/embedding/SplitController;->onActivityDestroyed(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V

    .line 2955
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 2956
    .end local v1    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    monitor-exit v0

    .line 2957
    return-void

    .line 2956
    :catchall_27
    move-exception v1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_c .. :try_end_29} :catchall_27

    throw v1
.end method

.method public onActivityPostPaused(Landroid/app/Activity;)V
    .registers 6
    .param p1, "activity"    # Landroid/app/Activity;

    .line 2927
    invoke-virtual {p1}, Landroid/app/Activity;->isChild()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2930
    return-void

    .line 2932
    :cond_7
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v0, v0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2933
    :try_start_c
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v1, v1, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    .line 2934
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v1

    .line 2935
    .local v1, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 2936
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    .line 2937
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v3

    .line 2936
    invoke-static {v2, v3, p1}, Landroidx/window/extensions/embedding/SplitController;->-$$Nest$monActivityPaused(Landroidx/window/extensions/embedding/SplitController;Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V

    .line 2938
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 2939
    .end local v1    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    monitor-exit v0

    .line 2940
    return-void

    .line 2939
    :catchall_27
    move-exception v1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_c .. :try_end_29} :catchall_27

    throw v1
.end method

.method public onActivityPreCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 11
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .line 2845
    invoke-virtual {p1}, Landroid/app/Activity;->isChild()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 2848
    return-void

    .line 2850
    :cond_7
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v0, v0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2851
    :try_start_c
    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v1

    .line 2852
    .local v1, "activityToken":Landroid/os/IBinder;
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    .line 2853
    invoke-virtual {v2, p1}, Landroidx/window/extensions/embedding/SplitController;->getTaskFragmentTokenFromActivityClientRecord(Landroid/app/Activity;)Landroid/os/IBinder;

    move-result-object v2

    .line 2856
    .local v2, "initialTaskFragmentToken":Landroid/os/IBinder;
    if-nez v2, :cond_1a

    .line 2857
    monitor-exit v0

    return-void

    .line 2859
    :cond_1a
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v3, v3, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .local v3, "i":I
    :goto_24
    if-ltz v3, :cond_6a

    .line 2860
    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v4, v4, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/window/extensions/embedding/TaskContainer;

    .line 2861
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskFragmentContainers()Ljava/util/List;

    move-result-object v4

    .line 2862
    .local v4, "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    .local v5, "j":I
    :goto_3a
    if-ltz v5, :cond_67

    .line 2863
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2864
    .local v6, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v6, v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->hasActivity(Landroid/os/IBinder;)Z

    move-result v7

    if-nez v7, :cond_64

    .line 2865
    invoke-virtual {v6}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v7

    .line 2866
    invoke-interface {v7, v2}, Landroid/os/IBinder;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_64

    .line 2867
    invoke-static {}, Landroid/app/ActivityClient;->getInstance()Landroid/app/ActivityClient;

    move-result-object v7

    invoke-virtual {v7, v1, v2}, Landroid/app/ActivityClient;->isRequestedToLaunchInTaskFragment(Landroid/os/IBinder;Landroid/os/IBinder;)Z

    move-result v7

    if-eqz v7, :cond_5f

    .line 2869
    invoke-virtual {v6, p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->addPendingAppearedInRequestedTaskFragmentActivity(Landroid/app/Activity;)V

    .line 2876
    :cond_5f
    invoke-virtual {v6, p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->addPendingAppearedActivity(Landroid/app/Activity;)V

    .line 2877
    monitor-exit v0

    return-void

    .line 2862
    .end local v6    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_64
    add-int/lit8 v5, v5, -0x1

    goto :goto_3a

    .line 2859
    .end local v4    # "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    .end local v5    # "j":I
    :cond_67
    add-int/lit8 v3, v3, -0x1

    goto :goto_24

    .line 2881
    .end local v1    # "activityToken":Landroid/os/IBinder;
    .end local v2    # "initialTaskFragmentToken":Landroid/os/IBinder;
    .end local v3    # "i":I
    :cond_6a
    monitor-exit v0

    .line 2882
    return-void

    .line 2881
    :catchall_6c
    move-exception v1

    monitor-exit v0
    :try_end_6e
    .catchall {:try_start_c .. :try_end_6e} :catchall_6c

    throw v1
.end method
