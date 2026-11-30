.class Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;
.super Landroid/content/BroadcastReceiver;
.source "MBrainLocalService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;


# direct methods
.method constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1019
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private isWifiSignalLevelChanged(I)Z
    .registers 3
    .param p1, "curWifiSignalLevel"    # I

    .line 1052
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetwifiSignalLevel(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I

    move-result v0

    sub-int v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-lez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method private setWifiSignalStrength(I)V
    .registers 4
    .param p1, "dbm"    # I

    .line 1044
    const/16 v0, -0x96

    if-le p1, v0, :cond_c

    if-gez p1, :cond_c

    .line 1045
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputwifiSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    goto :goto_13

    .line 1047
    :cond_c
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/16 v1, 0x64

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputwifiSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    .line 1049
    :goto_13
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 1022
    if-nez p2, :cond_3

    .line 1023
    return-void

    .line 1026
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.net.wifi.RSSI_CHANGED"

    if-ne v0, v1, :cond_5a

    .line 1027
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$misWifiManagerInitialized(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 1028
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const-string v1, "newRssi"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v0, v3}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputwifiSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    .line 1029
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetmWifiManager(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Landroid/net/wifi/WifiManager;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v3}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetwifiSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(I)I

    move-result v0

    .line 1030
    .local v0, "curWifiSignalLevel":I
    invoke-direct {p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->isWifiSignalLevelChanged(I)Z

    move-result v3

    if-eqz v3, :cond_5a

    .line 1031
    nop

    .line 1032
    const/16 v3, 0x64

    invoke-virtual {p2, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 1031
    invoke-direct {p0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->setWifiSignalStrength(I)V

    .line 1034
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    iget-object v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v3}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetmWifiManager(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Landroid/net/wifi/WifiManager;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    invoke-static {v4}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fgetwifiSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(I)I

    move-result v3

    invoke-static {v1, v3}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$fputwifiSignalLevel(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    .line 1035
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;->this$0:Lcom/mediatek/mbrainlocalservice/MBrainLocalService;

    const/4 v3, 0x1

    invoke-static {v1, v3, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->-$$Nest$mnotifyNetworkChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZZ)V

    .line 1041
    .end local v0    # "curWifiSignalLevel":I
    :cond_5a
    return-void
.end method
