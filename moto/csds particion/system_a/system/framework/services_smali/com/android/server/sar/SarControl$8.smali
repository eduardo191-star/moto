.class Lcom/android/server/sar/SarControl$8;
.super Landroid/content/BroadcastReceiver;
.source "SarControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sar/SarControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sar/SarControl;


# direct methods
.method constructor <init>(Lcom/android/server/sar/SarControl;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/sar/SarControl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1147
    iput-object p1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 15
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 1150
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1151
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.intent.action.LOCKED_BOOT_COMPLETED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "LagosSarControl"

    if-eqz v1, :cond_16

    .line 1152
    const-string/jumbo v1, "onReceive ACTION_LOCKED_BOOT_COMPLETED"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_935

    .line 1153
    :cond_16
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x2

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_91

    .line 1154
    const-string/jumbo v1, "onReceive ACTION_BOOT_COMPLETED"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v2, "eng"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3c

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string/jumbo v2, "userdebug"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    :cond_3c
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestCharge(Lcom/android/server/sar/SarControl;)Z

    move-result v1

    if-nez v1, :cond_49

    .line 1157
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$misDeviceCharging(Lcom/android/server/sar/SarControl;)Z

    .line 1160
    :cond_49
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputstepCount(Lcom/android/server/sar/SarControl;I)V

    .line 1161
    invoke-static {}, Lcom/android/server/sar/SarControl;->-$$Nest$sfgetmCarrierFr()Z

    move-result v1

    if-eqz v1, :cond_6a

    .line 1162
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v2, "is_first_boot_acc_clear"

    invoke-static {v1, v2, v5}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1163
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmModemTable(Lcom/android/server/sar/SarControl;I)V

    .line 1164
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1, v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmWifiTable(Lcom/android/server/sar/SarControl;I)V

    goto :goto_74

    .line 1167
    :cond_6a
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1, v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmModemTable(Lcom/android/server/sar/SarControl;I)V

    .line 1168
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1, v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmWifiTable(Lcom/android/server/sar/SarControl;I)V

    .line 1170
    :goto_74
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1171
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1173
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetDEBUG(Lcom/android/server/sar/SarControl;)Z

    move-result v1

    if-eqz v1, :cond_935

    .line 1174
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHandler(Lcom/android/server/sar/SarControl;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto/16 :goto_935

    .line 1176
    :cond_91
    const-string v1, "android.net.wifi.WIFI_AP_STATE_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v6, 0x1

    if-eqz v1, :cond_12f

    .line 1177
    const-string/jumbo v1, "wifi_state"

    const/16 v3, 0xe

    invoke-virtual {p2, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 1178
    .local v1, "state":I
    const/16 v3, 0xd

    if-ne v1, v3, :cond_c5

    .line 1179
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHotspot(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-nez v3, :cond_e6

    .line 1180
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3, v6}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmHotspot(Lcom/android/server/sar/SarControl;Z)V

    .line 1181
    const-string/jumbo v3, "onReceive WIFI_AP_STATE_CHANGED_ACTION mHotspot:true"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1182
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1184
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    goto :goto_e6

    .line 1186
    :cond_c5
    const/16 v3, 0xb

    if-ne v1, v3, :cond_e6

    .line 1187
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHotspot(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-eqz v3, :cond_e6

    .line 1188
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmHotspot(Lcom/android/server/sar/SarControl;Z)V

    .line 1189
    const-string/jumbo v3, "onReceive WIFI_AP_STATE_CHANGED_ACTION mHotspot:false"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1190
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1192
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1195
    :cond_e6
    :goto_e6
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWifiConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-nez v3, :cond_fe

    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmP2P(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-nez v3, :cond_fe

    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHotspot(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-eqz v3, :cond_ff

    :cond_fe
    move v5, v6

    :cond_ff
    move v3, v5

    .line 1196
    .local v3, "wlan":Z
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWLAN(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-eq v4, v3, :cond_12d

    .line 1197
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmWLAN(Lcom/android/server/sar/SarControl;Z)V

    .line 1198
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onReceive WIFI_AP_STATE_CHANGED_ACTION mWLAN:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWLAN(Lcom/android/server/sar/SarControl;)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1199
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1201
    .end local v1    # "state":I
    .end local v3    # "wlan":Z
    :cond_12d
    goto/16 :goto_935

    :cond_12f
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b6

    .line 1202
    const-string/jumbo v1, "networkInfo"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkInfo;

    .line 1203
    .local v1, "networkInfo":Landroid/net/NetworkInfo;
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_15a

    .line 1204
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWifiConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-nez v3, :cond_16d

    .line 1205
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3, v6}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmWifiConnected(Lcom/android/server/sar/SarControl;Z)V

    .line 1206
    const-string/jumbo v3, "onReceive NETWORK_STATE_CHANGED_ACTION mWifiConnected:true"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_16d

    .line 1209
    :cond_15a
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWifiConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-eqz v3, :cond_16d

    .line 1210
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmWifiConnected(Lcom/android/server/sar/SarControl;Z)V

    .line 1211
    const-string/jumbo v3, "onReceive NETWORK_STATE_CHANGED_ACTION mWifiConnected:false"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1214
    :cond_16d
    :goto_16d
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWifiConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-nez v3, :cond_185

    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmP2P(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-nez v3, :cond_185

    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHotspot(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-eqz v3, :cond_186

    :cond_185
    move v5, v6

    :cond_186
    move v3, v5

    .line 1215
    .restart local v3    # "wlan":Z
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWLAN(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-eq v4, v3, :cond_1b4

    .line 1216
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmWLAN(Lcom/android/server/sar/SarControl;Z)V

    .line 1217
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onReceive NETWORK_STATE_CHANGED_ACTION mWLAN:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWLAN(Lcom/android/server/sar/SarControl;)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1218
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1220
    .end local v1    # "networkInfo":Landroid/net/NetworkInfo;
    .end local v3    # "wlan":Z
    :cond_1b4
    goto/16 :goto_935

    :cond_1b6
    const-string v1, "android.net.wifi.p2p.STATE_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_239

    .line 1221
    const-string/jumbo v1, "wifi_p2p_state"

    invoke-virtual {p2, v1, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 1222
    .local v1, "state":I
    if-ne v1, v3, :cond_1db

    .line 1223
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmP2P(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-nez v3, :cond_1f0

    .line 1224
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3, v6}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmP2P(Lcom/android/server/sar/SarControl;Z)V

    .line 1225
    const-string/jumbo v3, "onReceive WIFI_P2P_STATE_CHANGED_ACTION mP2P:true"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1f0

    .line 1227
    :cond_1db
    if-ne v1, v6, :cond_1f0

    .line 1228
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmP2P(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-eqz v3, :cond_1f0

    .line 1229
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmP2P(Lcom/android/server/sar/SarControl;Z)V

    .line 1230
    const-string/jumbo v3, "onReceive WIFI_P2P_STATE_CHANGED_ACTION mP2P:false"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1233
    :cond_1f0
    :goto_1f0
    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWifiConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-nez v3, :cond_208

    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmP2P(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-nez v3, :cond_208

    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHotspot(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-eqz v3, :cond_209

    :cond_208
    move v5, v6

    :cond_209
    move v3, v5

    .line 1234
    .restart local v3    # "wlan":Z
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWLAN(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-eq v4, v3, :cond_237

    .line 1235
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmWLAN(Lcom/android/server/sar/SarControl;Z)V

    .line 1236
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onReceive WIFI_P2P_STATE_CHANGED_ACTION mWLAN:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWLAN(Lcom/android/server/sar/SarControl;)Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1237
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1239
    .end local v1    # "state":I
    .end local v3    # "wlan":Z
    :cond_237
    goto/16 :goto_935

    :cond_239
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v7, "android.telephony.extra.SLOT_INDEX"

    if-eqz v1, :cond_3b1

    .line 1240
    invoke-virtual {p2, v7, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 1241
    .local v1, "slot":I
    const-string/jumbo v3, "ss"

    invoke-virtual {p2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1242
    .local v3, "state":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTelephonyManager(Lcom/android/server/sar/SarControl;)Landroid/telephony/TelephonyManager;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/telephony/TelephonyManager;->getSimOperatorNumericForPhone(I)Ljava/lang/String;

    move-result-object v4

    .line 1243
    .local v4, "simNumeric":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "onReceive ACTION_SIM_STATE_CHANGED slot:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " state:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " simNumeric:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1244
    const-string v7, "LOADED"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2ef

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7, v4}, Lcom/android/server/sar/SarControl;->-$$Nest$misTestSimCard(Lcom/android/server/sar/SarControl;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2ef

    .line 1245
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmContext(Lcom/android/server/sar/SarControl;)Landroid/content/Context;

    move-result-object v7

    const-string/jumbo v8, "telephony_subscription_service"

    invoke-virtual {v7, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/telephony/SubscriptionManager;

    .line 1246
    .local v7, "subscriptionManager":Landroid/telephony/SubscriptionManager;
    invoke-virtual {v7, v1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoForSimSlotIndex(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v8

    .line 1247
    .local v8, "subInfo":Landroid/telephony/SubscriptionInfo;
    const/4 v9, 0x0

    .line 1248
    .local v9, "serviceState":Landroid/telephony/ServiceState;
    if-eqz v8, :cond_2b1

    .line 1249
    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTelephonyManager(Lcom/android/server/sar/SarControl;)Landroid/telephony/TelephonyManager;

    move-result-object v10

    invoke-virtual {v8}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/telephony/TelephonyManager;->getServiceStateForSubscriber(I)Landroid/telephony/ServiceState;

    move-result-object v9

    .line 1252
    :cond_2b1
    if-nez v1, :cond_2d0

    .line 1253
    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10, v6}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmTestSim1(Lcom/android/server/sar/SarControl;Z)V

    .line 1254
    if-eqz v9, :cond_2ee

    .line 1255
    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-virtual {v9}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v11

    if-eqz v11, :cond_2c8

    invoke-virtual {v9}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v11

    if-nez v11, :cond_2c9

    :cond_2c8
    goto :goto_2cb

    :cond_2c9
    move v11, v5

    goto :goto_2cc

    :goto_2cb
    move v11, v6

    :goto_2cc
    invoke-static {v10, v11}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmTestSim1Connected(Lcom/android/server/sar/SarControl;Z)V

    goto :goto_2ee

    .line 1257
    :cond_2d0
    if-ne v1, v6, :cond_2ee

    .line 1258
    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10, v6}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmTestSim2(Lcom/android/server/sar/SarControl;Z)V

    .line 1259
    if-eqz v9, :cond_2ee

    .line 1260
    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-virtual {v9}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v11

    if-eqz v11, :cond_2e7

    invoke-virtual {v9}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v11

    if-nez v11, :cond_2e8

    :cond_2e7
    goto :goto_2ea

    :cond_2e8
    move v11, v5

    goto :goto_2eb

    :goto_2ea
    move v11, v6

    :goto_2eb
    invoke-static {v10, v11}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmTestSim2Connected(Lcom/android/server/sar/SarControl;Z)V

    .line 1263
    .end local v7    # "subscriptionManager":Landroid/telephony/SubscriptionManager;
    .end local v8    # "subInfo":Landroid/telephony/SubscriptionInfo;
    .end local v9    # "serviceState":Landroid/telephony/ServiceState;
    :cond_2ee
    :goto_2ee
    goto :goto_310

    :cond_2ef
    const-string v7, "ABSENT"

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2ee

    .line 1265
    if-nez v1, :cond_304

    .line 1266
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmTestSim1(Lcom/android/server/sar/SarControl;Z)V

    .line 1267
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmTestSim1Connected(Lcom/android/server/sar/SarControl;Z)V

    goto :goto_310

    .line 1268
    :cond_304
    if-ne v1, v6, :cond_310

    .line 1269
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmTestSim2(Lcom/android/server/sar/SarControl;Z)V

    .line 1270
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmTestSim2Connected(Lcom/android/server/sar/SarControl;Z)V

    .line 1274
    :cond_310
    :goto_310
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmCallConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-nez v7, :cond_330

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDataConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-nez v7, :cond_330

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-nez v7, :cond_330

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-eqz v7, :cond_331

    :cond_330
    goto :goto_333

    :cond_331
    move v7, v5

    goto :goto_334

    :goto_333
    move v7, v6

    .line 1275
    .local v7, "connected":Z
    :goto_334
    iget-object v8, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v8}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v8

    if-eq v8, v7, :cond_361

    .line 1276
    iget-object v8, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v8, v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmConnected(Lcom/android/server/sar/SarControl;Z)V

    .line 1277
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "onReceive ACTION_SIM_STATE_CHANGED mConnected:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1278
    iget-object v8, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v8}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1287
    :cond_361
    iget-object v8, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v8}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmCallConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v8

    if-nez v8, :cond_381

    iget-object v8, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v8}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDataConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v8

    if-nez v8, :cond_381

    iget-object v8, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v8}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v8

    if-nez v8, :cond_381

    iget-object v8, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v8}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v8

    if-eqz v8, :cond_382

    :cond_381
    move v5, v6

    .line 1288
    .local v5, "wwan":Z
    :cond_382
    iget-object v6, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v6}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWWAN(Lcom/android/server/sar/SarControl;)Z

    move-result v6

    if-eq v6, v5, :cond_3af

    .line 1289
    iget-object v6, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v6, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmWWAN(Lcom/android/server/sar/SarControl;Z)V

    .line 1290
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "onReceive ACTION_SIM_STATE_CHANGED mWWAN:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v8}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWWAN(Lcom/android/server/sar/SarControl;)Z

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1291
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1293
    .end local v1    # "slot":I
    .end local v3    # "state":Ljava/lang/String;
    .end local v4    # "simNumeric":Ljava/lang/String;
    .end local v5    # "wwan":Z
    .end local v7    # "connected":Z
    :cond_3af
    goto/16 :goto_935

    :cond_3b1
    const-string v1, "android.intent.action.SERVICE_STATE"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_54b

    .line 1294
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1(Lcom/android/server/sar/SarControl;)Z

    move-result v1

    if-nez v1, :cond_3c9

    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2(Lcom/android/server/sar/SarControl;)Z

    move-result v1

    if-eqz v1, :cond_935

    .line 1295
    :cond_3c9
    invoke-virtual {p2, v7, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 1296
    .local v1, "slotId":I
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    invoke-static {v3}, Landroid/telephony/ServiceState;->newFromBundle(Landroid/os/Bundle;)Landroid/telephony/ServiceState;

    move-result-object v3

    .line 1297
    .local v3, "serviceState":Landroid/telephony/ServiceState;
    const/4 v4, 0x0

    .local v4, "sim1Connected":Z
    const/4 v7, 0x0

    .local v7, "sim2Connected":Z
    const/4 v8, 0x0

    .line 1298
    .local v8, "simConnectedChange":Z
    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1(Lcom/android/server/sar/SarControl;)Z

    move-result v9

    if-eqz v9, :cond_41e

    if-nez v1, :cond_41e

    .line 1299
    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v9

    if-eqz v9, :cond_3ee

    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v9

    if-nez v9, :cond_3ef

    :cond_3ee
    goto :goto_3f1

    :cond_3ef
    move v9, v5

    goto :goto_3f2

    :goto_3f1
    move v9, v6

    :goto_3f2
    move v4, v9

    .line 1300
    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v9

    if-eq v9, v4, :cond_463

    .line 1301
    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9, v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmTestSim1Connected(Lcom/android/server/sar/SarControl;Z)V

    .line 1303
    :try_start_400
    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateServiceState(Lcom/android/server/sar/SarControl;Landroid/telephony/ServiceState;)V
    :try_end_405
    .catch Ljava/lang/Exception; {:try_start_400 .. :try_end_405} :catch_406

    .line 1306
    goto :goto_41c

    .line 1304
    :catch_406
    move-exception v9

    .line 1305
    .local v9, "e":Ljava/lang/Exception;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "onReceive ACTION_SERVICE_STATE sim1Connected:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1308
    .end local v9    # "e":Ljava/lang/Exception;
    :goto_41c
    const/4 v8, 0x1

    goto :goto_463

    .line 1310
    :cond_41e
    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2(Lcom/android/server/sar/SarControl;)Z

    move-result v9

    if-eqz v9, :cond_463

    if-ne v1, v6, :cond_463

    .line 1311
    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v9

    if-eqz v9, :cond_434

    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v9

    if-nez v9, :cond_435

    :cond_434
    goto :goto_437

    :cond_435
    move v9, v5

    goto :goto_438

    :goto_437
    move v9, v6

    :goto_438
    move v7, v9

    .line 1312
    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v9

    if-eq v9, v7, :cond_463

    .line 1313
    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9, v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmTestSim2Connected(Lcom/android/server/sar/SarControl;Z)V

    .line 1315
    :try_start_446
    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateServiceState(Lcom/android/server/sar/SarControl;Landroid/telephony/ServiceState;)V
    :try_end_44b
    .catch Ljava/lang/Exception; {:try_start_446 .. :try_end_44b} :catch_44c

    .line 1318
    goto :goto_462

    .line 1316
    :catch_44c
    move-exception v9

    .line 1317
    .restart local v9    # "e":Ljava/lang/Exception;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "onReceive ACTION_SERVICE_STATE sim2Connected:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1319
    .end local v9    # "e":Ljava/lang/Exception;
    :goto_462
    const/4 v8, 0x1

    .line 1323
    :cond_463
    :goto_463
    if-eqz v8, :cond_549

    .line 1324
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "onReceive ACTION_SERVICE_STATE mTestSim1:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1(Lcom/android/server/sar/SarControl;)Z

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, " mTestSim1Connected:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, "  mTestSim2:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2(Lcom/android/server/sar/SarControl;)Z

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, " mTestSim2Connected:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1326
    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmCallConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v9

    if-nez v9, :cond_4ca

    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDataConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v9

    if-nez v9, :cond_4ca

    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v9

    if-nez v9, :cond_4ca

    iget-object v9, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v9}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v9

    if-eqz v9, :cond_4cb

    :cond_4ca
    goto :goto_4cd

    :cond_4cb
    move v9, v5

    goto :goto_4ce

    :goto_4cd
    move v9, v6

    .line 1327
    .local v9, "connected":Z
    :goto_4ce
    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v10

    if-eq v10, v9, :cond_4fb

    .line 1328
    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10, v9}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmConnected(Lcom/android/server/sar/SarControl;Z)V

    .line 1329
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "onReceive ACTION_SERVICE_STATE mConnected:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v11}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1330
    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1339
    :cond_4fb
    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmCallConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v10

    if-nez v10, :cond_51b

    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDataConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v10

    if-nez v10, :cond_51b

    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v10

    if-nez v10, :cond_51b

    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v10

    if-eqz v10, :cond_51c

    :cond_51b
    move v5, v6

    .line 1340
    .restart local v5    # "wwan":Z
    :cond_51c
    iget-object v6, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v6}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWWAN(Lcom/android/server/sar/SarControl;)Z

    move-result v6

    if-eq v6, v5, :cond_549

    .line 1341
    iget-object v6, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v6, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmWWAN(Lcom/android/server/sar/SarControl;Z)V

    .line 1342
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "onReceive ACTION_SERVICE_STATE mWWAN:"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v10}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWWAN(Lcom/android/server/sar/SarControl;)Z

    move-result v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1343
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1346
    .end local v1    # "slotId":I
    .end local v3    # "serviceState":Landroid/telephony/ServiceState;
    .end local v4    # "sim1Connected":Z
    .end local v5    # "wwan":Z
    .end local v7    # "sim2Connected":Z
    .end local v8    # "simConnectedChange":Z
    .end local v9    # "connected":Z
    :cond_549
    goto/16 :goto_935

    .line 1349
    :cond_54b
    const-string v1, "android.intent.action.PHONE_STATE"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string/jumbo v7, "state"

    if-eqz v1, :cond_63f

    .line 1350
    invoke-virtual {p2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1351
    .local v1, "stateString":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1352
    .local v3, "callConnected":Z
    sget-object v4, Landroid/telephony/TelephonyManager;->EXTRA_STATE_RINGING:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_565

    .line 1353
    const/4 v3, 0x1

    goto :goto_56e

    .line 1354
    :cond_565
    sget-object v4, Landroid/telephony/TelephonyManager;->EXTRA_STATE_OFFHOOK:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_56e

    .line 1355
    const/4 v3, 0x1

    .line 1358
    :cond_56e
    :goto_56e
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmCallConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-eq v4, v3, :cond_63d

    .line 1359
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmCallConnected(Lcom/android/server/sar/SarControl;Z)V

    .line 1360
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "onReceive ACTION_PHONE_STATE_CHANGED state:"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " mCallConnected:"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmCallConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1361
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmCallConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-nez v4, :cond_5be

    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDataConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-nez v4, :cond_5be

    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-nez v4, :cond_5be

    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-eqz v4, :cond_5bf

    :cond_5be
    goto :goto_5c1

    :cond_5bf
    move v4, v5

    goto :goto_5c2

    :goto_5c1
    move v4, v6

    .line 1362
    .local v4, "connected":Z
    :goto_5c2
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-eq v7, v4, :cond_5ef

    .line 1363
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7, v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmConnected(Lcom/android/server/sar/SarControl;Z)V

    .line 1364
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "onReceive ACTION_PHONE_STATE_CHANGED  mConnected:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v8}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1365
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1368
    :cond_5ef
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmCallConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-nez v7, :cond_60f

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDataConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-nez v7, :cond_60f

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-nez v7, :cond_60f

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-eqz v7, :cond_610

    :cond_60f
    move v5, v6

    .line 1369
    .restart local v5    # "wwan":Z
    :cond_610
    iget-object v6, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v6}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWWAN(Lcom/android/server/sar/SarControl;)Z

    move-result v6

    if-eq v6, v5, :cond_63d

    .line 1370
    iget-object v6, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v6, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmWWAN(Lcom/android/server/sar/SarControl;Z)V

    .line 1371
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "onReceive ACTION_PHONE_STATE_CHANGED mWWAN:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWWAN(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1372
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1375
    .end local v1    # "stateString":Ljava/lang/String;
    .end local v3    # "callConnected":Z
    .end local v4    # "connected":Z
    .end local v5    # "wwan":Z
    :cond_63d
    goto/16 :goto_935

    :cond_63f
    const-string v1, "android.intent.action.ANY_DATA_STATE"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_726

    .line 1376
    invoke-virtual {p2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1377
    .restart local v1    # "stateString":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1378
    .local v3, "dataConnected":Z
    const-string v4, "CONNECTED"

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_655

    .line 1379
    const/4 v3, 0x1

    .line 1382
    :cond_655
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDataConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-eq v4, v3, :cond_724

    .line 1383
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmDataConnected(Lcom/android/server/sar/SarControl;Z)V

    .line 1384
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "onReceive ANY_DATA_STATE state:"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " mDataConnected:"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDataConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1385
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmCallConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-nez v4, :cond_6a5

    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDataConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-nez v4, :cond_6a5

    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-nez v4, :cond_6a5

    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-eqz v4, :cond_6a6

    :cond_6a5
    goto :goto_6a8

    :cond_6a6
    move v4, v5

    goto :goto_6a9

    :goto_6a8
    move v4, v6

    .line 1386
    .restart local v4    # "connected":Z
    :goto_6a9
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-eq v7, v4, :cond_6d6

    .line 1387
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7, v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmConnected(Lcom/android/server/sar/SarControl;Z)V

    .line 1388
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "onReceive ANY_DATA_STATE mConnected:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v8}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1389
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1392
    :cond_6d6
    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmCallConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-nez v7, :cond_6f6

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDataConnected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-nez v7, :cond_6f6

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim1Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-nez v7, :cond_6f6

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmTestSim2Connected(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    if-eqz v7, :cond_6f7

    :cond_6f6
    move v5, v6

    .line 1393
    .restart local v5    # "wwan":Z
    :cond_6f7
    iget-object v6, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v6}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWWAN(Lcom/android/server/sar/SarControl;)Z

    move-result v6

    if-eq v6, v5, :cond_724

    .line 1394
    iget-object v6, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v6, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmWWAN(Lcom/android/server/sar/SarControl;Z)V

    .line 1395
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "onDataConnectionStateChanged mWWAN:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v7}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWWAN(Lcom/android/server/sar/SarControl;)Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1396
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1399
    .end local v1    # "stateString":Ljava/lang/String;
    .end local v3    # "dataConnected":Z
    .end local v4    # "connected":Z
    .end local v5    # "wwan":Z
    :cond_724
    goto/16 :goto_935

    :cond_726
    const-string v1, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_766

    .line 1400
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetDEBUG(Lcom/android/server/sar/SarControl;)Z

    move-result v1

    if-eqz v1, :cond_73c

    .line 1401
    const-string/jumbo v1, "onReceive ACTION_POWER_CONNECTED"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1403
    :cond_73c
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1, v6}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmUsbCharging(Lcom/android/server/sar/SarControl;Z)V

    .line 1404
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmLastUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v1

    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v2

    if-eq v1, v2, :cond_935

    .line 1405
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v2

    invoke-static {v1, v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmLastUsbCharging(Lcom/android/server/sar/SarControl;Z)V

    .line 1406
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1407
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    goto/16 :goto_935

    .line 1409
    :cond_766
    const-string v1, "android.intent.action.ACTION_POWER_DISCONNECTED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7a6

    .line 1410
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetDEBUG(Lcom/android/server/sar/SarControl;)Z

    move-result v1

    if-eqz v1, :cond_77c

    .line 1411
    const-string/jumbo v1, "onReceive ACTION_POWER_DISCONNECTED"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1413
    :cond_77c
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmUsbCharging(Lcom/android/server/sar/SarControl;Z)V

    .line 1414
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmLastUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v1

    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v2

    if-eq v1, v2, :cond_935

    .line 1415
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v2

    invoke-static {v1, v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmLastUsbCharging(Lcom/android/server/sar/SarControl;Z)V

    .line 1416
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1417
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    goto/16 :goto_935

    .line 1419
    :cond_7a6
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_82b

    .line 1420
    const-string/jumbo v1, "status"

    invoke-virtual {p2, v1, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 1423
    .local v1, "status":I
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetDEBUG(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-eqz v4, :cond_7d2

    .line 1424
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "onReceive ACTION_BATTERY_CHANGED"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1426
    :cond_7d2
    if-eq v1, v3, :cond_7d7

    const/4 v2, 0x4

    if-ne v1, v2, :cond_7d8

    :cond_7d7
    goto :goto_801

    .line 1434
    :cond_7d8
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmUsbCharging(Lcom/android/server/sar/SarControl;Z)V

    .line 1435
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmLastUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v2

    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-eq v2, v3, :cond_829

    .line 1436
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    invoke-static {v2, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmLastUsbCharging(Lcom/android/server/sar/SarControl;Z)V

    .line 1437
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1438
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    goto :goto_829

    .line 1427
    :goto_801
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2, v6}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmUsbCharging(Lcom/android/server/sar/SarControl;Z)V

    .line 1428
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmLastUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v2

    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-eq v2, v3, :cond_829

    .line 1429
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    iget-object v3, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmUsbCharging(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    invoke-static {v2, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmLastUsbCharging(Lcom/android/server/sar/SarControl;Z)V

    .line 1430
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1431
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1442
    .end local v1    # "status":I
    :cond_829
    :goto_829
    goto/16 :goto_935

    :cond_82b
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "XT2423-4"

    if-eqz v1, :cond_8b0

    .line 1443
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetIS_slif_alarm(Lcom/android/server/sar/SarControl;)Z

    move-result v1

    if-eqz v1, :cond_842

    .line 1444
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputisAlarmFocus(Lcom/android/server/sar/SarControl;Z)V

    .line 1447
    :cond_842
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-virtual {v1}, Lcom/android/server/sar/SarControl;->getSoftwareSku()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1451
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    const-string v3, "/sys/class/ant_det/gpio_level"

    invoke-static {v1, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$mreadFile(Lcom/android/server/sar/SarControl;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1452
    .local v1, "value":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "onReceive ACTION_SCREEN_ON mRfPort:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmRfPort(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " value:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1453
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_8ae

    .line 1455
    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_890

    .line 1456
    const-string v3, "0,0"

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_88e

    .line 1457
    const/4 v3, 0x1

    .local v3, "rfPort":Z
    goto :goto_896

    .line 1459
    .end local v3    # "rfPort":Z
    :cond_88e
    const/4 v3, 0x0

    .restart local v3    # "rfPort":Z
    goto :goto_896

    .line 1462
    .end local v3    # "rfPort":Z
    :cond_890
    const-string v3, "1"

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 1464
    .restart local v3    # "rfPort":Z
    :goto_896
    iget-object v4, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v4}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmRfPort(Lcom/android/server/sar/SarControl;)Z

    move-result v4

    if-eq v4, v3, :cond_8ae

    .line 1465
    const-string/jumbo v4, "onReceive ACTION_SCREEN_ON rfPort recheck"

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1466
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fputmRfPort(Lcom/android/server/sar/SarControl;Z)V

    .line 1467
    iget-object v2, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1470
    .end local v1    # "value":Ljava/lang/String;
    .end local v3    # "rfPort":Z
    :cond_8ae
    goto/16 :goto_935

    :cond_8b0
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8ca

    .line 1472
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-virtual {v1}, Lcom/android/server/sar/SarControl;->getSoftwareSku()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_935

    .line 1473
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$misInCommunicationOrInCall(Lcom/android/server/sar/SarControl;)Z

    goto :goto_935

    .line 1478
    :cond_8ca
    const-string v1, "android.media.STREAM_DEVICES_CHANGED_ACTION"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_91a

    .line 1479
    const-string v1, "STREAM_DEVICES_CHANGED_ACTION"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1481
    iget-object v1, p0, Lcom/android/server/sar/SarControl$8;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$misVoiceCallStreamActive(Lcom/android/server/sar/SarControl;)Z

    move-result v1

    .line 1482
    .local v1, "voiceStreamActive":Z
    if-nez v1, :cond_8e0

    .line 1484
    return-void

    .line 1487
    :cond_8e0
    nop

    .line 1488
    const-string v3, "android.media.EXTRA_VOLUME_STREAM_TYPE"

    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 1489
    .local v3, "streamType":I
    const-string v5, "android.media.EXTRA_VOLUME_STREAM_DEVICES"

    invoke-virtual {p2, v5, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 1490
    .local v5, "device":I
    const-string v6, "android.media.EXTRA_PREV_VOLUME_STREAM_DEVICES"

    invoke-virtual {p2, v6, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 1491
    .local v4, "oldDevice":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "streamType"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "device"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v7, "oldDevice"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1515
    .end local v1    # "voiceStreamActive":Z
    .end local v3    # "streamType":I
    .end local v4    # "oldDevice":I
    .end local v5    # "device":I
    goto :goto_935

    :cond_91a
    const-string v1, "com.android.deskclock.action.UPDATE_ALARM_INSTANCES"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_928

    .line 1517
    const-string v1, "UPDATE_ALARM_INSTANCES"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_935

    .line 1519
    :cond_928
    const-string v1, "com.android.deskclock.action.SET_INSTANCE_STATE"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_935

    .line 1521
    const-string v1, "SET_INSTANCE_STATE"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1524
    :cond_935
    :goto_935
    return-void
.end method
