.class Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;
.super Ljava/lang/Object;
.source "WifiPseudonymManager.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field mCarrierId:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiPseudonymManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiPseudonymManager;I)V
    .registers 3

    .line 438
    iput-object p1, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 439
    iput p2, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->mCarrierId:I

    return-void
.end method

.method private isNetworkConnected()Z
    .registers 3

    .line 480
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmWifiContext(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/net/wifi/WifiContext;

    move-result-object p0

    const-class v0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 481
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_16

    return v1

    .line 486
    :cond_16
    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    if-nez p0, :cond_1d

    return v1

    :cond_1d
    const/16 v0, 0xc

    .line 496
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_2f

    const/16 v0, 0x10

    .line 497
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_2f

    const/4 p0, 0x1

    return p0

    :cond_2f
    return v1
.end method


# virtual methods
.method public onAlarm()V
    .registers 7

    .line 444
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/WifiPseudonymManager;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiCarrierInfoManager()Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->mCarrierId:I

    .line 445
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v0

    .line 451
    iget-object v1, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    if-nez v0, :cond_28

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "do nothing, OOB Pseudonym feature is not enabled for carrier: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->mCarrierId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$mvlogd(Lcom/android/server/wifi/WifiPseudonymManager;Ljava/lang/String;)V

    return-void

    .line 451
    :cond_28
    invoke-static {v1}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/WifiPseudonymManager;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiCarrierInfoManager()Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->mCarrierId:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingSubId(I)I

    move-result v0

    const/4 v1, -0x1

    .line 452
    const-string v2, "WifiPseudonymManager"

    if-ne v0, v1, :cond_54

    .line 453
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RetrieveListener: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->mCarrierId:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ": subId is invalid. Exit."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 457
    :cond_54
    invoke-direct {p0}, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->isNetworkConnected()Z

    move-result v1

    if-nez v1, :cond_95

    .line 458
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmPendingToRetrieveSet(Lcom/android/server/wifi/WifiPseudonymManager;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 459
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmWifiContext(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_85

    .line 462
    iget-object v1, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmNetworkCallback(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/net/ConnectivityManager$NetworkCallback;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v2}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmWifiHandler(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 465
    :cond_85
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmPendingToRetrieveSet(Lcom/android/server/wifi/WifiPseudonymManager;)Ljava/util/Set;

    move-result-object v0

    iget p0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->mCarrierId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    .line 470
    :cond_95
    :try_start_95
    new-instance v1, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;

    iget-object v3, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v3}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmWifiContext(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/net/wifi/WifiContext;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    iget v5, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->mCarrierId:I

    .line 471
    invoke-static {v4, v0, v5}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$mgetServerUrl(Lcom/android/server/wifi/WifiPseudonymManager;II)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v3, v0, v4}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;-><init>(Landroid/content/Context;ILjava/lang/String;)V
    :try_end_a8
    .catch Ljava/net/MalformedURLException; {:try_start_95 .. :try_end_a8} :catch_b8

    .line 476
    iget v0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->mCarrierId:I

    iget-object v2, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v2}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmWifiHandler(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/os/Handler;

    move-result-object v2

    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mRetrieveCallback:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;

    invoke-virtual {v1, v0, v2, p0}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->getImsiPseudonym(ILandroid/os/Handler;Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;)V

    return-void

    :catch_b8
    move-exception p0

    .line 473
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
