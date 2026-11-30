.class Lcom/android/server/wifi/WifiNetworkFactory$ConnectionTimeoutAlarmListener;
.super Ljava/lang/Object;
.source "WifiNetworkFactory.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkFactory;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 2

    .line 328
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$ConnectionTimeoutAlarmListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory$ConnectionTimeoutAlarmListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 6

    .line 331
    const-string v0, "Timed-out connecting to network"

    const-string v1, "WifiNetworkFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ConnectionTimeoutAlarmListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmUserSelectedNetwork(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_24

    .line 333
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ConnectionTimeoutAlarmListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmUserSelectedNetwork(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkFactory$ConnectionTimeoutAlarmListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v3}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fgetmUserSelectedNetwork(Lcom/android/server/wifi/WifiNetworkFactory;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    iget-object v3, v3, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    const/16 v4, 0xb

    invoke-static {v0, v1, v3, v4, v2}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mhandleNetworkConnectionFailure(Lcom/android/server/wifi/WifiNetworkFactory;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V

    goto :goto_29

    .line 337
    :cond_24
    const-string v0, "mUserSelectedNetwork is null, when connection time out"

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    :goto_29
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$ConnectionTimeoutAlarmListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0, v2}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fputmConnectionTimeoutSet(Lcom/android/server/wifi/WifiNetworkFactory;Z)V

    return-void
.end method
