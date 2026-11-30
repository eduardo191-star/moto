.class public final Lcom/android/server/bluetooth/BluetoothService;
.super Lcom/android/server/SystemService;
.source "BluetoothService.kt"


# instance fields
.field private final mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

.field private final mHandlerThread:Landroid/os/HandlerThread;

.field private mInitialized:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "BluetoothManagerService"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothService;->mHandlerThread:Landroid/os/HandlerThread;

    .line 33
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 35
    new-instance v1, Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v2, Lcom/android/bluetooth/flags/FeatureFlagsImpl;

    invoke-direct {v2}, Lcom/android/bluetooth/flags/FeatureFlagsImpl;-><init>()V

    invoke-direct {v1, p1, v0, v2}, Lcom/android/server/bluetooth/BluetoothManagerService;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/bluetooth/flags/FeatureFlags;)V

    .line 34
    iput-object v1, p0, Lcom/android/server/bluetooth/BluetoothService;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    return-void
.end method

.method private final initialize(Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    .line 39
    iget-boolean v0, p0, Lcom/android/server/bluetooth/BluetoothService;->mInitialized:Z

    if-nez v0, :cond_10

    .line 40
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothService;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleOnBootPhase(Landroid/os/UserHandle;)V

    const/4 p1, 0x1

    .line 41
    iput-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothService;->mInitialized:Z

    :cond_10
    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    const/16 v0, 0x1f4

    if-ne p1, v0, :cond_f

    .line 51
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothService;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->getBinder()Landroid/bluetooth/IBluetoothManager$Stub;

    move-result-object p1

    .line 49
    const-string v0, "bluetooth_manager"

    invoke-virtual {p0, v0, p1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    :cond_f
    return-void
.end method

.method public onStart()V
    .registers 1

    .line 0
    return-void
.end method

.method public onUserStarting(Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    const-string v0, "user"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    invoke-static {}, Landroid/os/UserManager;->isHeadlessSystemUserMode()Z

    move-result v0

    if-nez v0, :cond_e

    .line 58
    invoke-direct {p0, p1}, Lcom/android/server/bluetooth/BluetoothService;->initialize(Lcom/android/server/SystemService$TargetUser;)V

    :cond_e
    return-void
.end method

.method public onUserSwitching(Lcom/android/server/SystemService$TargetUser;Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    const-string p1, "to"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    iget-boolean p1, p0, Lcom/android/server/bluetooth/BluetoothService;->mInitialized:Z

    if-nez p1, :cond_d

    .line 64
    invoke-direct {p0, p2}, Lcom/android/server/bluetooth/BluetoothService;->initialize(Lcom/android/server/SystemService$TargetUser;)V

    goto :goto_16

    .line 66
    :cond_d
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothService;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p2}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->onSwitchUser(Landroid/os/UserHandle;)V

    :goto_16
    return-void
.end method

.method public onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    const-string v0, "user"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothService;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->handleOnUnlockUser(Landroid/os/UserHandle;)V

    return-void
.end method
