.class Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;
.super Ljava/lang/Object;
.source "HalDeviceManager.java"

# interfaces
.implements Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/HalDeviceManager;


# direct methods
.method public static synthetic $r8$lambda$hjCMxmKyRBhKbUjkOMI-aeZfPcU(Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;->lambda$onDeath$0()V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/HalDeviceManager;)V
    .registers 2

    .line 1147
    iput-object p1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;-><init>(Lcom/android/server/wifi/HalDeviceManager;)V

    return-void
.end method

.method private synthetic lambda$onDeath$0()V
    .registers 2

    .line 1151
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-static {v0}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$fgetmLock(Lcom/android/server/wifi/HalDeviceManager;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1152
    :try_start_7
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-static {p0}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$mteardownInternal(Lcom/android/server/wifi/HalDeviceManager;)V

    .line 1153
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_e

    throw p0
.end method


# virtual methods
.method public onDeath()V
    .registers 3

    .line 1150
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-static {v0}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$fgetmEventHandler(Lcom/android/server/wifi/HalDeviceManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/HalDeviceManager$WifiDeathRecipient;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
