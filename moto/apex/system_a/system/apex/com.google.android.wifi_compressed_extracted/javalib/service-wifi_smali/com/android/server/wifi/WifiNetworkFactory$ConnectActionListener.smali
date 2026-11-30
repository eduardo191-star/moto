.class final Lcom/android/server/wifi/WifiNetworkFactory$ConnectActionListener;
.super Landroid/net/wifi/IActionListener$Stub;
.source "WifiNetworkFactory.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkFactory;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 2

    .line 380
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$ConnectActionListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-direct {p0}, Landroid/net/wifi/IActionListener$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory$ConnectActionListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .registers 5

    .line 390
    const-string v0, "Failed to trigger network connection"

    const-string v1, "WifiNetworkFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ConnectActionListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmUserSelectedNetwork(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_15

    .line 392
    const-string p0, "mUserSelectedNetwork is null, when connection failure"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 395
    :cond_15
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ConnectActionListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmUserSelectedNetwork(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ConnectActionListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmUserSelectedNetwork(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, p0, p1, v2}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mhandleNetworkConnectionFailure(Lcom/android/server/wifi/WifiNetworkFactory;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V

    return-void
.end method

.method public onSuccess()V
    .registers 2

    .line 383
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ConnectActionListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiNetworkFactory;)Z

    move-result p0

    if-eqz p0, :cond_f

    .line 384
    const-string p0, "WifiNetworkFactory"

    const-string v0, "Triggered network connection"

    invoke-static {p0, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    return-void
.end method
