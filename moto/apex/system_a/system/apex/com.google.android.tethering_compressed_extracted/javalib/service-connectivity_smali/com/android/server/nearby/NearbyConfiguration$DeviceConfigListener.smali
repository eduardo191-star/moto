.class Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;
.super Ljava/lang/Object;
.source "NearbyConfiguration.java"

# interfaces
.implements Landroid/provider/DeviceConfig$OnPropertiesChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/NearbyConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeviceConfigListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/nearby/NearbyConfiguration;


# direct methods
.method private constructor <init>(Lcom/android/server/nearby/NearbyConfiguration;)V
    .registers 2

    .line 150
    iput-object p1, p0, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;->this$0:Lcom/android/server/nearby/NearbyConfiguration;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/nearby/NearbyConfiguration;Lcom/android/server/nearby/NearbyConfiguration-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;-><init>(Lcom/android/server/nearby/NearbyConfiguration;)V

    return-void
.end method


# virtual methods
.method public onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V
    .registers 6

    .line 159
    iget-object p1, p0, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;->this$0:Lcom/android/server/nearby/NearbyConfiguration;

    invoke-static {p1}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$fgetmDeviceConfigLock(Lcom/android/server/nearby/NearbyConfiguration;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 160
    :try_start_7
    iget-object v0, p0, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;->this$0:Lcom/android/server/nearby/NearbyConfiguration;

    const-string v1, "nearby_enable_presence_broadcast_legacy"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$smgetDeviceConfigBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$fputmEnablePresenceBroadcastLegacy(Lcom/android/server/nearby/NearbyConfiguration;Z)V

    .line 162
    iget-object v0, p0, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;->this$0:Lcom/android/server/nearby/NearbyConfiguration;

    const-string v1, "nearby_mainline_nano_app_min_version"

    invoke-static {v1, v2}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$smgetDeviceConfigInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$fputmNanoAppMinVersion(Lcom/android/server/nearby/NearbyConfiguration;I)V

    .line 164
    iget-object v0, p0, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;->this$0:Lcom/android/server/nearby/NearbyConfiguration;

    invoke-static {}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$sfgetIS_USER_BUILD()Z

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_33

    const-string v1, "nearby_support_test_app"

    invoke-static {v1, v2}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$smgetDeviceConfigBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_33

    move v1, v3

    goto :goto_34

    :catchall_31
    move-exception p0

    goto :goto_4f

    :cond_33
    move v1, v2

    :goto_34
    invoke-static {v0, v1}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$fputmSupportTestApp(Lcom/android/server/nearby/NearbyConfiguration;Z)V

    .line 166
    iget-object v0, p0, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;->this$0:Lcom/android/server/nearby/NearbyConfiguration;

    const-string v1, "nearby_refactor_discovery_manager"

    invoke-static {v1, v2}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$smgetDeviceConfigBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$fputmRefactorDiscoveryManager(Lcom/android/server/nearby/NearbyConfiguration;Z)V

    .line 168
    iget-object p0, p0, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;->this$0:Lcom/android/server/nearby/NearbyConfiguration;

    const-string v0, "nearby_enable_ble_in_init"

    invoke-static {v0, v3}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$smgetDeviceConfigBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {p0, v0}, Lcom/android/server/nearby/NearbyConfiguration;->-$$Nest$fputmEnableBleInInit(Lcom/android/server/nearby/NearbyConfiguration;Z)V

    .line 170
    monitor-exit p1

    return-void

    :goto_4f
    monitor-exit p1
    :try_end_50
    .catchall {:try_start_7 .. :try_end_50} :catchall_31

    throw p0
.end method

.method public start()V
    .registers 3

    .line 152
    invoke-static {}, Lcom/android/server/nearby/NearbyConfiguration;->getNamespace()Ljava/lang/String;

    move-result-object v0

    .line 153
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 152
    invoke-static {v0, v1, p0}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 154
    invoke-static {}, Lcom/android/server/nearby/NearbyConfiguration;->getNamespace()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/provider/DeviceConfig;->getProperties(Ljava/lang/String;[Ljava/lang/String;)Landroid/provider/DeviceConfig$Properties;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/nearby/NearbyConfiguration$DeviceConfigListener;->onPropertiesChanged(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method
