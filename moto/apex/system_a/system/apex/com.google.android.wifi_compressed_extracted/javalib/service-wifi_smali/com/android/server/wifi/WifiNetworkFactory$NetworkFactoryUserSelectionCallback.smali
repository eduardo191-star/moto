.class Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;
.super Landroid/net/wifi/INetworkRequestUserSelectionCallback$Stub;
.source "WifiNetworkFactory.java"


# instance fields
.field private final mNetworkRequest:Landroid/net/NetworkRequest;

.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkFactory;


# direct methods
.method public static synthetic $r8$lambda$5UQ4LNGyTxkj6KEcUkK5DtC8GYE(Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;Landroid/net/wifi/WifiConfiguration;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->lambda$select$0(Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method

.method public static synthetic $r8$lambda$L6FQlwaD6WED4WnSYcTCIEnXGpk(Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->lambda$reject$1()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;Landroid/net/NetworkRequest;)V
    .registers 3

    .line 348
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-direct {p0}, Landroid/net/wifi/INetworkRequestUserSelectionCallback$Stub;-><init>()V

    .line 349
    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->mNetworkRequest:Landroid/net/NetworkRequest;

    return-void
.end method

.method private synthetic lambda$reject$1()V
    .registers 3

    .line 371
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveSpecificNetworkRequest(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/NetworkRequest;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->mNetworkRequest:Landroid/net/NetworkRequest;

    if-eq v0, v1, :cond_12

    .line 372
    const-string p0, "WifiNetworkFactory"

    const-string v0, "Stale callback reject received"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 375
    :cond_12
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mhandleRejectUserSelection(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method

.method private synthetic lambda$select$0(Landroid/net/wifi/WifiConfiguration;)V
    .registers 5

    .line 359
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "select configuration "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiNetworkFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmActiveSpecificNetworkRequest(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/NetworkRequest;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->mNetworkRequest:Landroid/net/NetworkRequest;

    if-eq v0, v2, :cond_23

    .line 361
    const-string p0, "Stale callback select received"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 364
    :cond_23
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mhandleConnectToNetworkUserSelection(Lcom/android/server/wifi/WifiNetworkFactory;Landroid/net/wifi/WifiConfiguration;Z)V

    return-void
.end method


# virtual methods
.method public reject()V
    .registers 3

    .line 370
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public select(Landroid/net/wifi/WifiConfiguration;)V
    .registers 4

    if-nez p1, :cond_a

    .line 355
    const-string p0, "WifiNetworkFactory"

    const-string p1, "User select null config, seems a settings UI issue"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 358
    :cond_a
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiNetworkFactory$NetworkFactoryUserSelectionCallback;Landroid/net/wifi/WifiConfiguration;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
