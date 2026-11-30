.class Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;
.super Ljava/lang/Object;
.source "DeviceLockServiceImpl.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/devicelock/DeviceLockServiceImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "KeepaliveServiceConnection"
.end annotation


# instance fields
.field final mIsKiosk:Z

.field final mPackageName:Ljava/lang/String;

.field final mService:Landroid/content/Intent;

.field final mUserHandle:Landroid/os/UserHandle;

.field final synthetic this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;


# direct methods
.method static bridge synthetic -$$Nest$mbind(Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;)Z
    .registers 1

    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->bind()Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;ZLjava/lang/String;Landroid/os/UserHandle;)V
    .registers 6
    .param p2, "isKiosk"    # Z
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "userHandle"    # Landroid/os/UserHandle;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 919
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    .line 920
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 921
    iput-boolean p2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mIsKiosk:Z

    .line 922
    iput-object p3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mPackageName:Ljava/lang/String;

    .line 923
    iput-object p4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mUserHandle:Landroid/os/UserHandle;

    .line 924
    new-instance p1, Landroid/content/Intent;

    const-string v0, "com.android.devicelock.action.KEEPALIVE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mService:Landroid/content/Intent;

    .line 925
    return-void
.end method

.method private bind()Z
    .registers 5

    .line 928
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    invoke-static {v0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/devicelock/DeviceLockServiceImpl;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mService:Landroid/content/Intent;

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mUserHandle:Landroid/os/UserHandle;

    invoke-virtual {v0, v1, p0, v2, v3}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    move-result v0

    return v0
.end method

.method private rebind()Z
    .registers 5

    .line 933
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    invoke-static {v0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/devicelock/DeviceLockServiceImpl;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 934
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->bind()Z

    move-result v0

    .line 936
    .local v0, "bound":Z
    if-eqz v0, :cond_21

    .line 937
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockServiceImpl;

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mUserHandle:Landroid/os/UserHandle;

    invoke-static {v1, v2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->-$$Nest$mgetDeviceLockControllerConnector(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;)Lcom/android/server/devicelock/DeviceLockControllerConnector;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mIsKiosk:Z

    new-instance v3, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection$1;

    invoke-direct {v3, p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection$1;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;)V

    invoke-interface {v1, v2, v3}, Lcom/android/server/devicelock/DeviceLockControllerConnector;->onAppCrashed(ZLandroid/os/OutcomeReceiver;)V

    .line 952
    :cond_21
    return v0
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .registers 6
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 974
    invoke-super {p0, p1}, Landroid/content/ServiceConnection;->onBindingDied(Landroid/content/ComponentName;)V

    .line 975
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->rebind()Z

    move-result v0

    const-string v1, " user "

    const-string v2, "DeviceLockServiceImpl"

    if-eqz v0, :cond_30

    .line 976
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onBindingDied rebind successful for "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mUserHandle:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_52

    .line 979
    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onBindingDied rebind failed for "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mUserHandle:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 983
    :goto_52
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 5
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 957
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " keepalive successful for user "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mUserHandle:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DeviceLockServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 958
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 6
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 962
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->rebind()Z

    move-result v0

    const-string v1, " user "

    const-string v2, "DeviceLockServiceImpl"

    if-eqz v0, :cond_2d

    .line 963
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onServiceDisconnected rebind successful for "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mUserHandle:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4f

    .line 967
    :cond_2d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onServiceDisconnected rebind failed for "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->mUserHandle:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 970
    :goto_4f
    return-void
.end method
