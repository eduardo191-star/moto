.class Lcom/android/server/wifi/WifiMetrics$ModeChangeCallback;
.super Ljava/lang/Object;
.source "WifiMetrics.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiMetrics;)V
    .registers 2

    .line 1879
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiMetrics-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiMetrics$ModeChangeCallback;-><init>(Lcom/android/server/wifi/WifiMetrics;)V

    return-void
.end method


# virtual methods
.method public onActiveModeManagerAdded(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 1882
    instance-of v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v0, :cond_5

    return-void

    .line 1885
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiMetrics;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1886
    :try_start_c
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1888
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {p0}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmIfaceToRoleMap(Lcom/android/server/wifi/WifiMetrics;)Ljava/util/Map;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    .line 1889
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    .line 1888
    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1890
    monitor-exit v0

    return-void

    :catchall_21
    move-exception p0

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_21

    throw p0
.end method

.method public onActiveModeManagerRemoved(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 3

    .line 1895
    instance-of v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v0, :cond_5

    return-void

    .line 1898
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiMetrics;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1899
    :try_start_c
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1901
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {p0}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmIfaceToRoleMap(Lcom/android/server/wifi/WifiMetrics;)Ljava/util/Map;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1902
    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p0

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_1d

    throw p0
.end method

.method public onActiveModeManagerRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 1907
    instance-of v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v0, :cond_5

    return-void

    .line 1910
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiMetrics;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1911
    :try_start_c
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 1913
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {p0}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmIfaceToRoleMap(Lcom/android/server/wifi/WifiMetrics;)Ljava/util/Map;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    .line 1914
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    .line 1913
    invoke-interface {p0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1915
    monitor-exit v0

    return-void

    :catchall_21
    move-exception p0

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_21

    throw p0
.end method
