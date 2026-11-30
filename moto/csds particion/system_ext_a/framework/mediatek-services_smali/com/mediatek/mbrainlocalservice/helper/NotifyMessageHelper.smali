.class public Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;
.super Ljava/lang/Object;
.source "NotifyMessageHelper.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static generateAppStateChangeNotifyMsg(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "state"    # I
    .param p1, "uid"    # I
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "versionName"    # Ljava/lang/String;

    .line 53
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 54
    .local v0, "callback":Lorg/json/JSONObject;
    const-string v1, "state"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 55
    const-string v1, "uid"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 56
    const-string v1, "packagename"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 57
    invoke-static {p3}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 58
    const-string v1, "version"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 60
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_23
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_23} :catch_24

    return-object v1

    .line 61
    .end local v0    # "callback":Lorg/json/JSONObject;
    :catch_24
    move-exception v0

    .line 62
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateAppSwitchNotifyMsg(ZILjava/lang/String;I)Ljava/lang/String;
    .registers 7
    .param p0, "isForeground"    # Z
    .param p1, "uid"    # I
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "pid"    # I

    .line 28
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 29
    .local v0, "callback":Lorg/json/JSONObject;
    const-string v1, "state"

    if-eqz p0, :cond_b

    const/4 v2, 0x1

    goto :goto_c

    :cond_b
    const/4 v2, 0x0

    :goto_c
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 30
    const-string v1, "uid"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 31
    const-string v1, "packagename"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 32
    const-string v1, "pid"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 33
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_22
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_22} :catch_23

    return-object v1

    .line 34
    .end local v0    # "callback":Lorg/json/JSONObject;
    :catch_23
    move-exception v0

    .line 35
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateAudioRouteNotifyMsg(IIII)Ljava/lang/String;
    .registers 6
    .param p0, "deviceType"    # I
    .param p1, "volume"    # I
    .param p2, "volumeMax"    # I
    .param p3, "playbackType"    # I

    .line 131
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 132
    .local v0, "callback":Lorg/json/JSONObject;
    const-string v1, "deviceType"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 133
    const-string v1, "volume"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 134
    const-string v1, "volumeMax"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 135
    const-string v1, "playbackType"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 136
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1d
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_1d} :catch_1e

    return-object v1

    .line 137
    .end local v0    # "callback":Lorg/json/JSONObject;
    :catch_1e
    move-exception v0

    .line 138
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateCellularInfoNotifyMsg(III)Ljava/lang/String;
    .registers 6
    .param p0, "type"    # I
    .param p1, "simOperator"    # I
    .param p2, "signalCombo"    # I

    .line 117
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 118
    .local v0, "callback":Lorg/json/JSONObject;
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 119
    .local v1, "cellularObject":Lorg/json/JSONObject;
    const-string v2, "type"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 120
    const-string v2, "signal_combo"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 121
    const-string v2, "sim_operator"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 122
    const-string v2, "cellularInfo"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 123
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_22
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_22} :catch_23

    return-object v2

    .line 124
    .end local v0    # "callback":Lorg/json/JSONObject;
    .end local v1    # "cellularObject":Lorg/json/JSONObject;
    :catch_23
    move-exception v0

    .line 125
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateChargeChangeNotifyMsg(III)Ljava/lang/String;
    .registers 5
    .param p0, "chargeStatus"    # I
    .param p1, "chargeApproach"    # I
    .param p2, "level"    # I

    .line 15
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 16
    .local v0, "callback":Lorg/json/JSONObject;
    const-string v1, "charge_status"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 17
    const-string v1, "charge_approach"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 18
    const-string v1, "level"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_18
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_18} :catch_19

    return-object v1

    .line 20
    .end local v0    # "callback":Lorg/json/JSONObject;
    :catch_19
    move-exception v0

    .line 21
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateMtkDbgNotifyMsg(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "seq"    # I
    .param p1, "vendorType"    # Ljava/lang/String;
    .param p2, "licensePath"    # Ljava/lang/String;
    .param p3, "method"    # Ljava/lang/String;

    .line 144
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 145
    .local v0, "callback":Lorg/json/JSONObject;
    const-string v1, "seq"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 146
    const-string v1, "vendor"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 147
    const-string v1, "licenseData"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 148
    const-string v1, "method"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 149
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1d
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_1d} :catch_1e

    return-object v1

    .line 150
    .end local v0    # "callback":Lorg/json/JSONObject;
    :catch_1e
    move-exception v0

    .line 151
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateNetworkChangeNotifyMsg(ZZZ)Ljava/lang/String;
    .registers 8
    .param p0, "isWifiOn"    # Z
    .param p1, "isCellularOn"    # Z
    .param p2, "isAirPlaneModeOn"    # Z

    .line 41
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 42
    .local v0, "callback":Lorg/json/JSONObject;
    const-string v1, "wifi"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_d

    move v4, v2

    goto :goto_e

    :cond_d
    move v4, v3

    :goto_e
    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 43
    const-string v1, "cellular"

    if-eqz p1, :cond_17

    move v4, v2

    goto :goto_18

    :cond_17
    move v4, v3

    :goto_18
    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 44
    const-string v1, "airplane"

    if-eqz p2, :cond_20

    goto :goto_21

    :cond_20
    move v2, v3

    :goto_21
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 45
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_28
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_28} :catch_29

    return-object v1

    .line 46
    .end local v0    # "callback":Lorg/json/JSONObject;
    :catch_29
    move-exception v0

    .line 47
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateScreenChangeNotifyMsg(I)Ljava/lang/String;
    .registers 3
    .param p0, "screen"    # I

    .line 80
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 81
    .local v0, "callback":Lorg/json/JSONObject;
    const-string v1, "screen"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 82
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_e
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_e} :catch_f

    return-object v1

    .line 83
    .end local v0    # "callback":Lorg/json/JSONObject;
    :catch_f
    move-exception v0

    .line 84
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateTelephonyRecord(IIIIZZ)Ljava/lang/String;
    .registers 11
    .param p0, "slotId"    # I
    .param p1, "dataConnectionState"    # I
    .param p2, "serviceState"    # I
    .param p3, "signalStrength"    # I
    .param p4, "userDataEnableState"    # Z
    .param p5, "dataEnableForApn"    # Z

    .line 158
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 159
    .local v0, "record":Lorg/json/JSONObject;
    const-string v1, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 160
    const-string v1, "slotId"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 161
    const-string v1, "dataConnectionState"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 162
    const-string v1, "serviceState"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 163
    const-string v1, "signalStrength"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 164
    const-string v1, "userDataEnableState"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p4, :cond_2a

    move v4, v2

    goto :goto_2b

    :cond_2a
    move v4, v3

    :goto_2b
    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 165
    const-string v1, "dataEnableForApn"

    if-eqz p5, :cond_33

    goto :goto_34

    :cond_33
    move v2, v3

    :goto_34
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 166
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_3b
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_3b} :catch_3c

    return-object v1

    .line 167
    .end local v0    # "record":Lorg/json/JSONObject;
    :catch_3c
    move-exception v0

    .line 168
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateTelephonyStateNotifyMessage(Ljava/util/List;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 174
    .local p0, "telephonyRecord":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 175
    .local v0, "recordArray":Lorg/json/JSONArray;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1e

    .line 176
    new-instance v2, Lorg/json/JSONObject;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 177
    .local v2, "record":Lorg/json/JSONObject;
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 175
    nop

    .end local v2    # "record":Lorg/json/JSONObject;
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 179
    .end local v1    # "i":I
    :cond_1e
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_22
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_22} :catch_23

    return-object v1

    .line 180
    .end local v0    # "recordArray":Lorg/json/JSONArray;
    :catch_23
    move-exception v0

    .line 181
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateTimeChangeNotifyMsg(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "status"    # I
    .param p1, "timezoneId"    # Ljava/lang/String;
    .param p2, "currentDateTime"    # Ljava/lang/String;

    .line 90
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 91
    .local v0, "callback":Lorg/json/JSONObject;
    const-string v1, "status"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 92
    const-string v1, "timezone"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 93
    const-string v1, "current_time"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 94
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_18
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_18} :catch_19

    return-object v1

    .line 95
    .end local v0    # "callback":Lorg/json/JSONObject;
    :catch_19
    move-exception v0

    .line 96
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateUsbChangeNotifyMsg(IILjava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "isConnect"    # I
    .param p1, "isHost"    # I
    .param p2, "function"    # Ljava/lang/String;

    .line 68
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 69
    .local v0, "callback":Lorg/json/JSONObject;
    const-string v1, "connect"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 70
    const-string v1, "host"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 71
    const-string v1, "function"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 72
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_18
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_18} :catch_19

    return-object v1

    .line 73
    .end local v0    # "callback":Lorg/json/JSONObject;
    :catch_19
    move-exception v0

    .line 74
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static generateWifiInfoNotifyMsg(III)Ljava/lang/String;
    .registers 6
    .param p0, "wifiStandard"    # I
    .param p1, "frequency"    # I
    .param p2, "signalCombo"    # I

    .line 103
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 104
    .local v0, "callback":Lorg/json/JSONObject;
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 105
    .local v1, "wifiObject":Lorg/json/JSONObject;
    const-string v2, "standard"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 106
    const-string v2, "signal_combo"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 107
    const-string v2, "frequency"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 108
    const-string v2, "wifiInfo"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 109
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_22
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_22} :catch_23

    return-object v2

    .line 110
    .end local v0    # "callback":Lorg/json/JSONObject;
    .end local v1    # "wifiObject":Lorg/json/JSONObject;
    :catch_23
    move-exception v0

    .line 111
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method
