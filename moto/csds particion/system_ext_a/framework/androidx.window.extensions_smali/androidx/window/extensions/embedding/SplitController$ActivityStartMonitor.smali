.class Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;
.super Landroid/app/Instrumentation$ActivityMonitor;
.source "SplitController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/SplitController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ActivityStartMonitor"
.end annotation


# instance fields
.field mCurrentIntent:Landroid/content/Intent;

.field final synthetic this$0:Landroidx/window/extensions/embedding/SplitController;


# direct methods
.method constructor <init>(Landroidx/window/extensions/embedding/SplitController;)V
    .registers 2
    .param p1, "this$0"    # Landroidx/window/extensions/embedding/SplitController;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2977
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->this$0:Landroidx/window/extensions/embedding/SplitController;

    invoke-direct {p0}, Landroid/app/Instrumentation$ActivityMonitor;-><init>()V

    return-void
.end method


# virtual methods
.method public onStartActivity(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;)Landroid/app/Instrumentation$ActivityResult;
    .registers 12
    .param p1, "who"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "options"    # Landroid/os/Bundle;

    .line 2988
    const-string v0, "androidx.window.extensions.embedding.ActivityStackToken"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 2989
    .local v0, "bundle":Landroid/os/Bundle;
    if-eqz v0, :cond_15

    .line 2990
    invoke-static {v0}, Landroidx/window/extensions/embedding/ActivityStack$Token;->readFromBundle(Landroid/os/Bundle;)Landroidx/window/extensions/embedding/ActivityStack$Token;

    move-result-object v1

    .line 2991
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/ActivityStack$Token;->getRawToken()Landroid/os/IBinder;

    move-result-object v1

    .line 2994
    .local v1, "activityStackToken":Landroid/os/IBinder;
    const-string v2, "android.activity.launchTaskFragmentToken"

    invoke-virtual {p3, v2, v1}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 3000
    .end local v1    # "activityStackToken":Landroid/os/IBinder;
    :cond_15
    const-string v1, "android.activity.launchTaskFragmentToken"

    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_2d

    .line 3001
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v1, v1, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3002
    :try_start_22
    iput-object p2, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->mCurrentIntent:Landroid/content/Intent;

    .line 3003
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_2a

    .line 3004
    invoke-super {p0, p1, p2, p3}, Landroid/app/Instrumentation$ActivityMonitor;->onStartActivity(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;)Landroid/app/Instrumentation$ActivityResult;

    move-result-object v1

    return-object v1

    .line 3003
    :catchall_2a
    move-exception v2

    :try_start_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw v2

    .line 3008
    :cond_2d
    instance-of v1, p1, Landroid/app/Activity;

    if-eqz v1, :cond_4c

    .line 3011
    move-object v1, p1

    check-cast v1, Landroid/app/Activity;

    .line 3015
    .local v1, "activity":Landroid/app/Activity;
    invoke-virtual {v1}, Landroid/app/Activity;->isChild()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-virtual {v1}, Landroid/app/Activity;->getParent()Landroid/app/Activity;

    move-result-object v2

    goto :goto_40

    :cond_3f
    move-object v2, v1

    .line 3016
    .local v2, "launchingActivity":Landroid/app/Activity;
    :goto_40
    invoke-static {v2}, Landroidx/window/extensions/embedding/SplitController;->-$$Nest$smisInPictureInPicture(Landroid/app/Activity;)Z

    move-result v3

    if-eqz v3, :cond_4b

    .line 3018
    invoke-super {p0, p1, p2, p3}, Landroid/app/Instrumentation$ActivityMonitor;->onStartActivity(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;)Landroid/app/Instrumentation$ActivityResult;

    move-result-object v3

    return-object v3

    .line 3020
    .end local v1    # "activity":Landroid/app/Activity;
    :cond_4b
    goto :goto_4d

    .line 3026
    .end local v2    # "launchingActivity":Landroid/app/Activity;
    :cond_4c
    const/4 v2, 0x0

    .line 3029
    .restart local v2    # "launchingActivity":Landroid/app/Activity;
    :goto_4d
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v1, v1, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3030
    :try_start_52
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v3, v3, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    .line 3031
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v3

    .line 3032
    .local v3, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 3033
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v4

    .line 3035
    .local v4, "wct":Landroid/window/WindowContainerTransaction;
    if-eqz v2, :cond_92

    .line 3036
    const-string v5, "androidx.window.extensions.embedding.OverlayTag"

    invoke-virtual {p3, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3037
    .local v5, "overlayTag":Ljava/lang/String;
    invoke-static {}, Lcom/android/window/flags/Flags;->activityEmbeddingOverlayPresentationFlag()Z

    move-result v6

    if-eqz v6, :cond_79

    if-eqz v5, :cond_79

    .line 3039
    iget-object v6, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->this$0:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v6, v4, p3, p2, v2}, Landroidx/window/extensions/embedding/SplitController;->createOrUpdateOverlayTaskFragmentIfNeeded(Landroid/window/WindowContainerTransaction;Landroid/os/Bundle;Landroid/content/Intent;Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    .local v6, "launchedInTaskFragment":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    goto :goto_91

    .line 3042
    .end local v6    # "launchedInTaskFragment":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_79
    iget-object v6, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->this$0:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v6, v2}, Landroidx/window/extensions/embedding/SplitController;->getTaskId(Landroid/app/Activity;)I

    move-result v6

    .line 3043
    .local v6, "taskId":I
    const/4 v7, -0x1

    if-eq v6, v7, :cond_8a

    .line 3044
    iget-object v7, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->this$0:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v7, v4, v6, p2, v2}, Landroidx/window/extensions/embedding/SplitController;->resolveStartActivityIntent(Landroid/window/WindowContainerTransaction;ILandroid/content/Intent;Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v7

    move-object v6, v7

    .local v7, "launchedInTaskFragment":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    goto :goto_91

    .line 3049
    .end local v7    # "launchedInTaskFragment":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_8a
    iget-object v7, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->this$0:Landroidx/window/extensions/embedding/SplitController;

    .line 3050
    invoke-static {v7, v4, p2}, Landroidx/window/extensions/embedding/SplitController;->-$$Nest$mresolveStartActivityIntentFromNonActivityContext(Landroidx/window/extensions/embedding/SplitController;Landroid/window/WindowContainerTransaction;Landroid/content/Intent;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v7

    move-object v6, v7

    .line 3053
    .end local v5    # "overlayTag":Ljava/lang/String;
    .local v6, "launchedInTaskFragment":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :goto_91
    goto :goto_99

    .line 3054
    .end local v6    # "launchedInTaskFragment":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_92
    iget-object v5, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->this$0:Landroidx/window/extensions/embedding/SplitController;

    invoke-static {v5, v4, p2}, Landroidx/window/extensions/embedding/SplitController;->-$$Nest$mresolveStartActivityIntentFromNonActivityContext(Landroidx/window/extensions/embedding/SplitController;Landroid/window/WindowContainerTransaction;Landroid/content/Intent;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v5

    move-object v6, v5

    .line 3057
    .restart local v6    # "launchedInTaskFragment":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :goto_99
    if-eqz v6, :cond_ab

    .line 3060
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 3064
    const-string v5, "android.activity.launchTaskFragmentToken"

    .line 3065
    invoke-virtual {v6}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v7

    .line 3064
    invoke-virtual {p3, v5, v7}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 3066
    iput-object p2, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->mCurrentIntent:Landroid/content/Intent;

    goto :goto_ae

    .line 3068
    :cond_ab
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->abort()V

    .line 3070
    .end local v3    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .end local v4    # "wct":Landroid/window/WindowContainerTransaction;
    .end local v6    # "launchedInTaskFragment":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :goto_ae
    monitor-exit v1
    :try_end_af
    .catchall {:try_start_52 .. :try_end_af} :catchall_b4

    .line 3072
    invoke-super {p0, p1, p2, p3}, Landroid/app/Instrumentation$ActivityMonitor;->onStartActivity(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;)Landroid/app/Instrumentation$ActivityResult;

    move-result-object v1

    return-object v1

    .line 3070
    :catchall_b4
    move-exception v3

    :try_start_b5
    monitor-exit v1
    :try_end_b6
    .catchall {:try_start_b5 .. :try_end_b6} :catchall_b4

    throw v3
.end method

.method public onStartActivityResult(ILandroid/os/Bundle;)V
    .registers 7
    .param p1, "result"    # I
    .param p2, "bOptions"    # Landroid/os/Bundle;

    .line 3077
    invoke-super {p0, p1, p2}, Landroid/app/Instrumentation$ActivityMonitor;->onStartActivityResult(ILandroid/os/Bundle;)V

    .line 3078
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v0, v0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3079
    :try_start_8
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->mCurrentIntent:Landroid/content/Intent;

    if-eqz v1, :cond_23

    if-eqz p1, :cond_23

    .line 3082
    const-string v1, "android.activity.launchTaskFragmentToken"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 3083
    .local v1, "token":Landroid/os/IBinder;
    if-eqz v1, :cond_23

    .line 3084
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->this$0:Landroidx/window/extensions/embedding/SplitController;

    invoke-virtual {v2, v1}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    .line 3085
    .local v2, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v2, :cond_23

    .line 3086
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->mCurrentIntent:Landroid/content/Intent;

    invoke-virtual {v2, v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->clearPendingAppearedIntentIfNeeded(Landroid/content/Intent;)V

    .line 3090
    .end local v1    # "token":Landroid/os/IBinder;
    .end local v2    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_23
    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;->mCurrentIntent:Landroid/content/Intent;

    .line 3091
    monitor-exit v0

    .line 3092
    return-void

    .line 3091
    :catchall_28
    move-exception v1

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_8 .. :try_end_2a} :catchall_28

    throw v1
.end method
