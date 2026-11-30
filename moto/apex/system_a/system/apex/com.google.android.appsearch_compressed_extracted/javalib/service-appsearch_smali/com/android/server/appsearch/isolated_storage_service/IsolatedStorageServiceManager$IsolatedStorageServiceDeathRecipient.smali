.class public final Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->$r8$classId:I

    .line 2
    .line 3
    const-string v1, "VM initiated valid shutdown request. Not attempting to reconnect"

    .line 4
    .line 5
    const-string v2, "IsolatedStorageServiceM"

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_4e

    .line 8
    .line 9
    .line 10
    const-string v0, "binderDied: VmIsolatedStorageService"

    .line 11
    .line 12
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 13
    .line 14
    .line 15
    invoke-static {}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->isValidShutdown()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_18

    .line 20
    .line 21
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    goto :goto_2a

    .line 25
    :cond_18
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 26
    .line 27
    iget-object v0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    .line 28
    .line 29
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;

    .line 30
    .line 31
    const/4 v2, 0x2

    .line 32
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 33
    .line 34
    .line 35
    iput-object p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 36
    .line 37
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 38
    .line 39
    .line 40
    invoke-interface {v0, v1}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 41
    .line 42
    .line 43
    :goto_2a
    return-void

    .line 44
    :pswitch_2b
    const-string v0, "binderDied: IsolatedStorageService"

    .line 45
    .line 46
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    .line 48
    .line 49
    invoke-static {}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->isValidShutdown()Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-eqz v0, :cond_3a

    .line 54
    .line 55
    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    goto :goto_4c

    .line 59
    :cond_3a
    iget-object v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$IsolatedStorageServiceDeathRecipient;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 60
    .line 61
    iget-object v0, v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mScheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    .line 62
    .line 63
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;

    .line 64
    .line 65
    const/4 v2, 0x1

    .line 66
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;-><init>(I)V

    .line 67
    .line 68
    .line 69
    iput-object p0, v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 70
    .line 71
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 72
    .line 73
    .line 74
    invoke-interface {v0, v1}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 75
    .line 76
    .line 77
    :goto_4c
    return-void

    .line 78
    nop

    .line 79
    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_2b
    .end packed-switch
.end method
