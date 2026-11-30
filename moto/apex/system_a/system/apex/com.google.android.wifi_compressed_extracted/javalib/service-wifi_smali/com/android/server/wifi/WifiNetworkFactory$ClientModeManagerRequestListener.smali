.class final Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;
.super Ljava/lang/Object;
.source "WifiNetworkFactory.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkFactory;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 2

    .line 400
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method


# virtual methods
.method public onAnswer(Lcom/android/server/wifi/ClientModeManager;)V
    .registers 4

    .line 433
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    if-eqz p1, :cond_86

    .line 406
    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveSpecificNetworkRequest(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/NetworkRequest;

    move-result-object v0

    const-string v1, "WifiNetworkFactory"

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmConnectedSpecificNetworkRequest(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/NetworkRequest;

    move-result-object v0

    if-nez v0, :cond_23

    .line 408
    const-string v0, "Client mode manager request answer received with no active and connected requests, remove the manager"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->removeClientModeManager(Lcom/android/server/wifi/ClientModeManager;)V

    return-void

    .line 413
    :cond_23
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveSpecificNetworkRequest(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/NetworkRequest;

    move-result-object v0

    if-nez v0, :cond_42

    .line 414
    const-string v0, "Client mode manager request answer received with no active requests, but has connected request. "

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    if-eq p1, v0, :cond_41

    .line 418
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->removeClientModeManager(Lcom/android/server/wifi/ClientModeManager;)V

    :cond_41
    return-void

    .line 422
    :cond_42
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    if-eq p1, v0, :cond_4f

    .line 424
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mremoveClientModeManagerIfNecessary(Lcom/android/server/wifi/WifiNetworkFactory;)V

    .line 426
    :cond_4f
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fputmClientModeManager(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/ClientModeManager;)V

    .line 427
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-interface {p1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fputmClientModeManagerRole(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    .line 428
    iget-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNetworkFactory;)Z

    move-result p1

    if-eqz p1, :cond_80

    .line 429
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "retrieve CMM: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/WifiNetworkFactory;)Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    :cond_80
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ClientModeManagerRequestListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mhandleClientModeManagerRetrieval(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void

    .line 433
    :cond_86
    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mhandleClientModeManagerRemovalOrFailure(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method
