.class Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;
.super Ljava/lang/Object;
.source "DeviceLockControllerConnectorImpl.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeviceLockControllerServiceConnection"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;-><init>(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)V

    return-void
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .registers 6
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 192
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fgetmLock(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 193
    :try_start_7
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fgetmServiceConnection(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Landroid/content/ServiceConnection;

    move-result-object v1

    if-nez v1, :cond_39

    .line 195
    const-string v1, "DeviceLockControllerConnectorImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Binding died: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v3}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fgetmComponentName(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " but not bound, ignore."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    monitor-exit v0

    return-void

    .line 200
    :cond_39
    const-string v1, "DeviceLockControllerConnectorImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Binding died "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v3}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fgetmComponentName(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$munbindLocked(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)V

    .line 205
    monitor-exit v0

    .line 206
    return-void

    .line 205
    :catchall_62
    move-exception v1

    monitor-exit v0
    :try_end_64
    .catchall {:try_start_7 .. :try_end_64} :catchall_62

    throw v1
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 7
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 163
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fgetmLock(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 164
    :try_start_7
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fgetmServiceConnection(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Landroid/content/ServiceConnection;

    move-result-object v1

    if-nez v1, :cond_39

    .line 165
    const-string v1, "DeviceLockControllerConnectorImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connected: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v3}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fgetmComponentName(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " but not bound, ignore."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    monitor-exit v0

    return-void

    .line 170
    :cond_39
    const-string v1, "DeviceLockControllerConnectorImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connected to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v3}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fgetmComponentName(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    .line 173
    invoke-static {p2}, Lcom/android/devicelockcontroller/IDeviceLockControllerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/devicelockcontroller/IDeviceLockControllerService;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fputmDeviceLockControllerService(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;Lcom/android/devicelockcontroller/IDeviceLockControllerService;)V

    .line 175
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fgetmLock(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 176
    monitor-exit v0

    .line 177
    return-void

    .line 176
    :catchall_6f
    move-exception v1

    monitor-exit v0
    :try_end_71
    .catchall {:try_start_7 .. :try_end_71} :catchall_6f

    throw v1
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 4
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Disconnected from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-static {v1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->-$$Nest$fgetmComponentName(Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;)Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DeviceLockControllerConnectorImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl$DeviceLockControllerServiceConnection;->this$0:Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    invoke-virtual {v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;->unbind()V

    .line 187
    return-void
.end method
