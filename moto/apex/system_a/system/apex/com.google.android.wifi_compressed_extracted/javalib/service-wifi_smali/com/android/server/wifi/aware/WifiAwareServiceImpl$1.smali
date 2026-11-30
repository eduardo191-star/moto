.class Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;
.super Ljava/lang/Object;
.source "WifiAwareServiceImpl.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

.field final synthetic val$binder:Landroid/os/IBinder;

.field final synthetic val$clientId:I


# direct methods
.method constructor <init>(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;ILandroid/os/IBinder;)V
    .registers 4

    .line 376
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->val$clientId:I

    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->val$binder:Landroid/os/IBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 379
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)Z

    move-result v0

    if-eqz v0, :cond_1d

    const-string v0, "WifiAwareService"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "binderDied: clientId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->val$clientId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->val$binder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 382
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->-$$Nest$fgetmLock(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 383
    :try_start_2a
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->-$$Nest$fgetmDeathRecipientsByClientId(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)Landroid/util/SparseArray;

    move-result-object v1

    iget v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->val$clientId:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->delete(I)V

    .line 384
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->-$$Nest$fgetmUidByClientId(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)Landroid/util/SparseIntArray;

    move-result-object v1

    iget v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->val$clientId:I

    invoke-virtual {v1, v2}, Landroid/util/SparseIntArray;->delete(I)V

    .line 385
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_2a .. :try_end_41} :catchall_4d

    .line 387
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->this$0:Lcom/android/server/wifi/aware/WifiAwareServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->-$$Nest$fgetmStateManager(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move-result-object v0

    iget p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;->val$clientId:I

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->disconnect(I)V

    return-void

    :catchall_4d
    move-exception p0

    .line 385
    :try_start_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_4d

    throw p0
.end method
