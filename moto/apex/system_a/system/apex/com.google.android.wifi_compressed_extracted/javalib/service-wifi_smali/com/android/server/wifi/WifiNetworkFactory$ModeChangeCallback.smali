.class Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;
.super Ljava/lang/Object;
.source "WifiNetworkFactory.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkFactory;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 2

    .line 438
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method


# virtual methods
.method public onActiveModeManagerAdded(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onActiveModeManagerRemoved(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 448
    instance-of v0, p1, Lcom/android/server/wifi/ClientModeManager;

    if-nez v0, :cond_5

    goto :goto_39

    .line 449
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNetworkFactory;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 450
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ModeManager removed "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/android/server/wifi/ActiveModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNetworkFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    :cond_24
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    if-eq p1, v0, :cond_3a

    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p1

    .line 454
    invoke-virtual {p1}, Lcom/android/server/wifi/ActiveModeWarden;->hasPrimaryClientModeManager()Z

    move-result p1

    if-nez p1, :cond_39

    goto :goto_3a

    :cond_39
    :goto_39
    return-void

    .line 455
    :cond_3a
    :goto_3a
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mhandleClientModeManagerRemovalOrFailure(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method

.method public onActiveModeManagerRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 461
    instance-of v0, p1, Lcom/android/server/wifi/ClientModeManager;

    if-nez v0, :cond_5

    goto :goto_39

    .line 462
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNetworkFactory;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 463
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ModeManager role changed "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/android/server/wifi/ActiveModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNetworkFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    :cond_24
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    if-eq p1, v0, :cond_3a

    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p1

    .line 467
    invoke-virtual {p1}, Lcom/android/server/wifi/ActiveModeWarden;->hasPrimaryClientModeManager()Z

    move-result p1

    if-nez p1, :cond_39

    goto :goto_3a

    :cond_39
    :goto_39
    return-void

    .line 468
    :cond_3a
    :goto_3a
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mhandleClientModeManagerRemovalOrFailure(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method
