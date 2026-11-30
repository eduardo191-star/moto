.class Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field private mUserActionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

.field private mWallClockTimeMs:J


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;II)V
    .registers 5

    const/4 v0, 0x0

    .line 1184
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;-><init>(Lcom/android/server/wifi/WifiMetrics;ILcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;)V

    if-ltz p3, :cond_35

    .line 1186
    invoke-static {p1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/WifiMetrics;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p2

    if-eqz p2, :cond_35

    .line 1188
    new-instance p3, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;

    invoke-direct {p3}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;-><init>()V

    .line 1189
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isEphemeral()Z

    move-result v0

    iput-boolean v0, p3, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;->isEphemeral:Z

    .line 1190
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    iput-boolean v0, p3, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;->isPasspoint:Z

    .line 1191
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mUserActionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    iput-object p3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->targetNetworkInfo:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;

    .line 1192
    invoke-static {p1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/WifiMetrics;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object p3

    iget-object v0, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1193
    invoke-virtual {p3, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->getFailureReasonsForSsid(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p3

    .line 1192
    invoke-static {p1, p2, p3}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$mconvertToNetworkDisableReason(Lcom/android/server/wifi/WifiMetrics;Landroid/net/wifi/WifiConfiguration;Ljava/util/Set;)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->networkDisableReason:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;

    :cond_35
    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;ILcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;)V
    .registers 7

    .line 1174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 1172
    iput-wide v0, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mWallClockTimeMs:J

    .line 1175
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mUserActionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    .line 1176
    iput p2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->eventType:I

    .line 1177
    invoke-static {p1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiMetrics;)Lcom/android/server/wifi/Clock;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->startTimeMillis:J

    .line 1178
    invoke-static {p1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiMetrics;)Lcom/android/server/wifi/Clock;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mWallClockTimeMs:J

    .line 1179
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mUserActionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    iput-object p3, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->targetNetworkInfo:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;

    .line 1180
    invoke-static {p1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmWifiStatusBuilder(Lcom/android/server/wifi/WifiMetrics;)Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMetrics$WifiStatusBuilder;->toProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->wifiStatus:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;

    return-void
.end method


# virtual methods
.method public toProto()Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;
    .registers 1

    .line 1280
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mUserActionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 1199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1200
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 1201
    iget-wide v2, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mWallClockTimeMs:J

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1202
    invoke-static {v1}, Lcom/android/server/wifi/util/StringUtil;->calendarToString(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1204
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mUserActionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    iget v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->eventType:I

    const/16 v2, 0x10

    if-eq v1, v2, :cond_4a

    packed-switch v1, :pswitch_data_f4

    const-string v1, "UNKNOWN"

    goto :goto_4c

    .line 1243
    :pswitch_23
    const-string v1, "EVENT_ADD_OR_UPDATE_NETWORK"

    goto :goto_4c

    .line 1219
    :pswitch_26
    const-string v1, "EVENT_CONFIGURE_METERED_STATUS_AUTO"

    goto :goto_4c

    .line 1240
    :pswitch_29
    const-string v1, "EVENT_MANUAL_CONNECT"

    goto :goto_4c

    .line 1237
    :pswitch_2c
    const-string v1, "EVENT_TOGGLE_WIFI_OFF"

    goto :goto_4c

    .line 1234
    :pswitch_2f
    const-string v1, "EVENT_TOGGLE_WIFI_ON"

    goto :goto_4c

    .line 1231
    :pswitch_32
    const-string v1, "EVENT_CONFIGURE_AUTO_CONNECT_OFF"

    goto :goto_4c

    .line 1228
    :pswitch_35
    const-string v1, "EVENT_CONFIGURE_AUTO_CONNECT_ON"

    goto :goto_4c

    .line 1225
    :pswitch_38
    const-string v1, "EVENT_CONFIGURE_MAC_RANDOMIZATION_OFF"

    goto :goto_4c

    .line 1222
    :pswitch_3b
    const-string v1, "EVENT_CONFIGURE_MAC_RANDOMIZATION_ON"

    goto :goto_4c

    .line 1216
    :pswitch_3e
    const-string v1, "EVENT_CONFIGURE_METERED_STATUS_UNMETERED"

    goto :goto_4c

    .line 1213
    :pswitch_41
    const-string v1, "EVENT_CONFIGURE_METERED_STATUS_METERED"

    goto :goto_4c

    .line 1210
    :pswitch_44
    const-string v1, "EVENT_DISCONNECT_WIFI"

    goto :goto_4c

    .line 1207
    :pswitch_47
    const-string v1, "EVENT_FORGET_WIFI"

    goto :goto_4c

    .line 1245
    :cond_4a
    const-string v1, "EVENT_RESTART_WIFI_SUB_SYSTEM"

    .line 1248
    :goto_4c
    const-string v2, " eventType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1249
    const-string v1, " startTimeMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mUserActionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    iget-wide v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->startTimeMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1250
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mUserActionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    iget-object v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->targetNetworkInfo:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;

    if-eqz v1, :cond_7a

    .line 1252
    const-string v2, " isEphemeral="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;->isEphemeral:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1253
    const-string v2, " isPasspoint="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$TargetNetworkInfo;->isPasspoint:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1255
    :cond_7a
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mUserActionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    iget-object v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->wifiStatus:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;

    if-eqz v1, :cond_bc

    .line 1257
    const-string v2, "\nWifiStatus: isConnected="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isConnected:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1258
    const-string v2, " isValidated="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isValidated:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1259
    const-string v2, " lastRssi="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->lastRssi:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1260
    const-string v2, " estimatedTxKbps="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->estimatedTxKbps:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1261
    const-string v2, " estimatedRxKbps="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->estimatedRxKbps:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1262
    const-string v2, " isStuckDueToUserConnectChoice="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$WifiStatus;->isStuckDueToUserConnectChoice:Z

    .line 1263
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1265
    :cond_bc
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$UserActionEventWithTime;->mUserActionEvent:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;

    iget-object p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$UserActionEvent;->networkDisableReason:Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;

    if-eqz p0, :cond_ee

    .line 1267
    const-string v1, "\nNetworkDisableReason: DisableReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->disableReason:I

    .line 1268
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1269
    const-string v1, " configTemporarilyDisabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->configTemporarilyDisabled:Z

    .line 1270
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1271
    const-string v1, " configPermanentlyDisabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->configPermanentlyDisabled:Z

    .line 1272
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1273
    const-string v1, " bssidDisableReasons="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$NetworkDisableReason;->bssidDisableReasons:[I

    .line 1274
    invoke-static {p0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1276
    :cond_ee
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_f4
    .packed-switch 0x1
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
    .end packed-switch
.end method
