.class public Lcom/android/server/wifi/WifiPulledAtomLogger$WifiPullAtomCallback;
.super Ljava/lang/Object;
.source "WifiPulledAtomLogger.java"

# interfaces
.implements Landroid/app/StatsManager$StatsPullAtomCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiPulledAtomLogger;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiPulledAtomLogger;)V
    .registers 2

    .line 87
    iput-object p1, p0, Lcom/android/server/wifi/WifiPulledAtomLogger$WifiPullAtomCallback;->this$0:Lcom/android/server/wifi/WifiPulledAtomLogger;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPullAtom(ILjava/util/List;)I
    .registers 4

    const/16 v0, 0x27d6

    if-eq p1, v0, :cond_1e

    packed-switch p1, :pswitch_data_26

    const/4 p0, 0x1

    return p0

    .line 96
    :pswitch_9
    iget-object p0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger$WifiPullAtomCallback;->this$0:Lcom/android/server/wifi/WifiPulledAtomLogger;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WifiPulledAtomLogger;->-$$Nest$mhandleWifiComplexSettingsPull(Lcom/android/server/wifi/WifiPulledAtomLogger;ILjava/util/List;)I

    move-result p0

    return p0

    .line 94
    :pswitch_10
    iget-object p0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger$WifiPullAtomCallback;->this$0:Lcom/android/server/wifi/WifiPulledAtomLogger;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WifiPulledAtomLogger;->-$$Nest$mhandleWifiSettingsPull(Lcom/android/server/wifi/WifiPulledAtomLogger;ILjava/util/List;)I

    move-result p0

    return p0

    .line 92
    :pswitch_17
    iget-object p0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger$WifiPullAtomCallback;->this$0:Lcom/android/server/wifi/WifiPulledAtomLogger;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WifiPulledAtomLogger;->-$$Nest$mhandleWifiVersionPull(Lcom/android/server/wifi/WifiPulledAtomLogger;ILjava/util/List;)I

    move-result p0

    return p0

    .line 98
    :cond_1e
    iget-object p0, p0, Lcom/android/server/wifi/WifiPulledAtomLogger$WifiPullAtomCallback;->this$0:Lcom/android/server/wifi/WifiPulledAtomLogger;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/WifiPulledAtomLogger;->-$$Nest$mhandleWifiConfiguredNetworkInfoPull(Lcom/android/server/wifi/WifiPulledAtomLogger;ILjava/util/List;)I

    move-result p0

    return p0

    nop

    :pswitch_data_26
    .packed-switch 0x27d1
        :pswitch_17
        :pswitch_10
        :pswitch_9
    .end packed-switch
.end method
