.class Lcom/android/server/nearby/managers/BluetoothFinderManager$BluetoothFinderDeathRecipient;
.super Ljava/lang/Object;
.source "BluetoothFinderManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/managers/BluetoothFinderManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BluetoothFinderDeathRecipient"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/nearby/managers/BluetoothFinderManager;


# direct methods
.method private constructor <init>(Lcom/android/server/nearby/managers/BluetoothFinderManager;)V
    .registers 2

    .line 94
    iput-object p1, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager$BluetoothFinderDeathRecipient;->this$0:Lcom/android/server/nearby/managers/BluetoothFinderManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/nearby/managers/BluetoothFinderManager;Lcom/android/server/nearby/managers/BluetoothFinderManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/managers/BluetoothFinderManager$BluetoothFinderDeathRecipient;-><init>(Lcom/android/server/nearby/managers/BluetoothFinderManager;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 97
    const-string v0, "NearbyService"

    const-string v1, "BluetoothFinder service died."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-object v0, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager$BluetoothFinderDeathRecipient;->this$0:Lcom/android/server/nearby/managers/BluetoothFinderManager;

    invoke-static {v0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->-$$Nest$fgetmLock(Lcom/android/server/nearby/managers/BluetoothFinderManager;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 99
    :try_start_e
    iget-object p0, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager$BluetoothFinderDeathRecipient;->this$0:Lcom/android/server/nearby/managers/BluetoothFinderManager;

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->-$$Nest$fputmBluetoothFinder(Lcom/android/server/nearby/managers/BluetoothFinderManager;Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;)V

    .line 100
    monitor-exit v0

    return-void

    :catchall_16
    move-exception p0

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_16

    throw p0
.end method
