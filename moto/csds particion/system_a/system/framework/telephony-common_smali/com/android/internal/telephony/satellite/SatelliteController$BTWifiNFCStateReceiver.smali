.class public Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SatelliteController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/satellite/SatelliteController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "BTWifiNFCStateReceiver"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/satellite/SatelliteController;


# direct methods
.method protected constructor blacklist <init>(Lcom/android/internal/telephony/satellite/SatelliteController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 751
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9

    .line 754
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1d

    .line 756
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BTWifiNFCStateReceiver NULL action for intent "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteController;Ljava/lang/String;)V

    return-void

    .line 760
    :cond_1d
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, -0x6fcd6bbb

    const/4 v2, 0x2

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v0, v1, :cond_49

    const v1, -0x5b36f014

    if-eq v0, v1, :cond_3f

    const v1, 0x73d08300    # 3.304E31f

    if-eq v0, v1, :cond_35

    goto :goto_53

    :cond_35
    const-string v0, "android.nfc.action.ADAPTER_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_53

    move p1, v5

    goto :goto_54

    :cond_3f
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_53

    move p1, v4

    goto :goto_54

    :cond_49
    const-string v0, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_53

    move p1, v2

    goto :goto_54

    :cond_53
    :goto_53
    move p1, v3

    :goto_54
    if-eqz p1, :cond_101

    const/4 v0, 0x3

    if-eq p1, v5, :cond_b0

    if-eq p1, v2, :cond_5d

    goto/16 :goto_155

    .line 795
    :cond_5d
    const-string p1, "wifi_state"

    const/4 v1, 0x4

    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 797
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmRadioStateLock(Lcom/android/internal/telephony/satellite/SatelliteController;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 798
    :try_start_6b
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmWifiStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z

    move-result p2

    if-ne p1, v0, :cond_7b

    .line 800
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1, v5}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fputmWifiStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;Z)V

    goto :goto_87

    :catchall_79
    move-exception p0

    goto :goto_ae

    :cond_7b
    if-ne p1, v5, :cond_87

    .line 802
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1, v4}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fputmWifiStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;Z)V

    .line 803
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$mevaluateToSendSatelliteEnabledSuccess(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    .line 805
    :cond_87
    :goto_87
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmWifiStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z

    move-result p1

    if-eq p2, p1, :cond_ab

    .line 806
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mWifiStateEnabled="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmWifiStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteController;Ljava/lang/String;)V

    .line 808
    :cond_ab
    monitor-exit v1

    goto/16 :goto_155

    :goto_ae
    monitor-exit v1
    :try_end_af
    .catchall {:try_start_6b .. :try_end_af} :catchall_79

    throw p0

    .line 779
    :cond_b0
    const-string p1, "android.nfc.extra.ADAPTER_STATE"

    invoke-virtual {p2, p1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 780
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmRadioStateLock(Lcom/android/internal/telephony/satellite/SatelliteController;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 781
    :try_start_bd
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmNfcStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z

    move-result p2

    if-ne p1, v0, :cond_cd

    .line 783
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1, v5}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fputmNfcStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;Z)V

    goto :goto_d9

    :catchall_cb
    move-exception p0

    goto :goto_ff

    :cond_cd
    if-ne p1, v5, :cond_d9

    .line 785
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1, v4}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fputmNfcStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;Z)V

    .line 786
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$mevaluateToSendSatelliteEnabledSuccess(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    .line 788
    :cond_d9
    :goto_d9
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmNfcStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z

    move-result p1

    if-eq p2, p1, :cond_fd

    .line 789
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mNfcStateEnabled="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmNfcStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteController;Ljava/lang/String;)V

    .line 791
    :cond_fd
    monitor-exit v1

    goto :goto_155

    :goto_ff
    monitor-exit v1
    :try_end_100
    .catchall {:try_start_bd .. :try_end_100} :catchall_cb

    throw p0

    .line 762
    :cond_101
    const-string p1, "android.bluetooth.adapter.extra.STATE"

    const/high16 v0, -0x80000000

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 764
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p2}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmRadioStateLock(Lcom/android/internal/telephony/satellite/SatelliteController;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 765
    :try_start_110
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmBTStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z

    move-result v0

    const/16 v1, 0xa

    if-ne p1, v1, :cond_127

    .line 767
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1, v4}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fputmBTStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;Z)V

    .line 768
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$mevaluateToSendSatelliteEnabledSuccess(Lcom/android/internal/telephony/satellite/SatelliteController;)V

    goto :goto_130

    :catchall_125
    move-exception p0

    goto :goto_156

    :cond_127
    const/16 v1, 0xc

    if-ne p1, v1, :cond_130

    .line 770
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1, v5}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fputmBTStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;Z)V

    .line 772
    :cond_130
    :goto_130
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmBTStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z

    move-result p1

    if-eq v0, p1, :cond_154

    .line 773
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mBTStateEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteController$BTWifiNFCStateReceiver;->this$0:Lcom/android/internal/telephony/satellite/SatelliteController;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$fgetmBTStateEnabled(Lcom/android/internal/telephony/satellite/SatelliteController;)Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteController;->-$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteController;Ljava/lang/String;)V

    .line 775
    :cond_154
    monitor-exit p2

    :goto_155
    return-void

    :goto_156
    monitor-exit p2
    :try_end_157
    .catchall {:try_start_110 .. :try_end_157} :catchall_125

    throw p0
.end method
