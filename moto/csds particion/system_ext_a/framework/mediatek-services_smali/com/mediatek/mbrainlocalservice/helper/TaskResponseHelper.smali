.class public Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;
.super Ljava/lang/Object;
.source "TaskResponseHelper.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addAirplaneMode(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 5
    .param p0, "responseJson"    # Ljava/lang/String;
    .param p1, "isAirplaneModeOn"    # Z

    .line 284
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 285
    .local v0, "response":Lorg/json/JSONObject;
    const-string v1, "airplane"

    if-eqz p1, :cond_b

    const/4 v2, 0x1

    goto :goto_c

    :cond_b
    const/4 v2, 0x0

    :goto_c
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 286
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_13
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_13} :catch_14

    return-object v1

    .line 287
    .end local v0    # "response":Lorg/json/JSONObject;
    :catch_14
    move-exception v0

    .line 288
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "addAirplaneMode failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getAppInfoObject(ILjava/lang/String;Ljava/lang/String;JJ)Lorg/json/JSONObject;
    .registers 11
    .param p0, "uid"    # I
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "version"    # Ljava/lang/String;
    .param p3, "installTime"    # J
    .param p5, "updateTime"    # J

    .line 78
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 79
    .local v0, "response":Lorg/json/JSONObject;
    const-string v1, "uid"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 80
    const-string v1, "packagename"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 81
    if-eqz p2, :cond_1c

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1c

    .line 82
    const-string v1, "version"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 84
    :cond_1c
    const-wide/16 v1, 0x0

    cmp-long v3, p3, v1

    if-lez v3, :cond_27

    .line 85
    const-string v3, "installtime"

    invoke-virtual {v0, v3, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 87
    :cond_27
    cmp-long v1, p5, v1

    if-lez v1, :cond_30

    .line 88
    const-string v1, "updatetime"

    invoke-virtual {v0, v1, p5, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_30
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_30} :catch_31

    .line 90
    :cond_30
    return-object v0

    .line 91
    .end local v0    # "response":Lorg/json/JSONObject;
    :catch_31
    move-exception v0

    .line 92
    .local v0, "e":Lorg/json/JSONException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getAppResponse(ILorg/json/JSONArray;Lorg/json/JSONArray;)Ljava/lang/String;
    .registers 6
    .param p0, "uid"    # I
    .param p1, "appInfoArray"    # Lorg/json/JSONArray;
    .param p2, "processInfoArray"    # Lorg/json/JSONArray;

    .line 109
    const-string v0, ""

    :try_start_2
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v1

    .line 110
    .local v1, "response":Lorg/json/JSONObject;
    if-eqz v1, :cond_1e

    if-eqz p1, :cond_1e

    .line 111
    const-string v2, "uid"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 112
    const-string v2, "apps"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    const-string v2, "pids"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 114
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1d
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_1d} :catch_20

    return-object v0

    .line 118
    .end local v1    # "response":Lorg/json/JSONObject;
    :cond_1e
    nop

    .line 119
    return-object v0

    .line 116
    :catch_20
    move-exception v1

    .line 117
    .local v1, "e":Lorg/json/JSONException;
    return-object v0
.end method

.method public static getAudioStatusInfo(IIII)Ljava/lang/String;
    .registers 6
    .param p0, "deviceType"    # I
    .param p1, "volume"    # I
    .param p2, "volumeMax"    # I
    .param p3, "playbackType"    # I

    .line 318
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 319
    .local v0, "callback":Lorg/json/JSONObject;
    const-string v1, "deviceType"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 320
    const-string v1, "volume"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 321
    const-string v1, "volumeMax"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 322
    const-string v1, "playbackType"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 323
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1d
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_1d} :catch_1e

    return-object v1

    .line 324
    .end local v0    # "callback":Lorg/json/JSONObject;
    :catch_1e
    move-exception v0

    .line 325
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getAudioStatusInfo failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getBatteryStatusInfo(III)Ljava/lang/String;
    .registers 5
    .param p0, "level"    # I
    .param p1, "status"    # I
    .param p2, "approach"    # I

    .line 294
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 295
    .local v0, "response":Lorg/json/JSONObject;
    const-string v1, "level"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 296
    const-string v1, "charge_status"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 297
    const-string v1, "charge_approach"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 298
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_18
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_18} :catch_19

    return-object v1

    .line 299
    .end local v0    # "response":Lorg/json/JSONObject;
    :catch_19
    move-exception v0

    .line 300
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getBatteryStatusInfo failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getCellularNetworkResponse(III)Ljava/lang/String;
    .registers 6
    .param p0, "type"    # I
    .param p1, "signalStrengthLevel"    # I
    .param p2, "simOperator"    # I

    .line 218
    :try_start_0
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v0

    .line 219
    .local v0, "response":Lorg/json/JSONObject;
    if-eqz v0, :cond_2a

    .line 220
    const-string v1, "isConnected"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 221
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 222
    .local v1, "cellularObject":Lorg/json/JSONObject;
    const-string v2, "type"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 223
    const-string v2, "signal_strength_level"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 224
    const-string v2, "sim_operator"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 225
    const-string v2, "cellularInfo"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 226
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_29
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_29} :catch_2e

    return-object v2

    .line 230
    .end local v0    # "response":Lorg/json/JSONObject;
    .end local v1    # "cellularObject":Lorg/json/JSONObject;
    :cond_2a
    nop

    .line 231
    const-string v0, ""

    return-object v0

    .line 228
    :catch_2e
    move-exception v0

    .line 229
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getCellularNetworkResponse failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getChargeInfo(III)Ljava/lang/String;
    .registers 6
    .param p0, "status"    # I
    .param p1, "approach"    # I
    .param p2, "level"    # I

    .line 169
    const-string v0, ""

    :try_start_2
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v1

    .line 170
    .local v1, "response":Lorg/json/JSONObject;
    if-eqz v1, :cond_1c

    .line 171
    const-string v2, "charge_status"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 172
    const-string v2, "charge_approach"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 173
    const-string v2, "level"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 174
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1b
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_1b} :catch_1e

    return-object v0

    .line 178
    .end local v1    # "response":Lorg/json/JSONObject;
    :cond_1c
    nop

    .line 179
    return-object v0

    .line 176
    :catch_1e
    move-exception v1

    .line 177
    .local v1, "e":Lorg/json/JSONException;
    return-object v0
.end method

.method public static getDisplayInfoResponse(FIII)Ljava/lang/String;
    .registers 8
    .param p0, "refreshRate"    # F
    .param p1, "screenWidth"    # I
    .param p2, "screenHeight"    # I
    .param p3, "screenBrightness"    # I

    .line 137
    const-string v0, ""

    :try_start_2
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v1

    .line 138
    .local v1, "response":Lorg/json/JSONObject;
    if-eqz v1, :cond_22

    .line 139
    const-string v2, "refresh_rate"

    float-to-int v3, p0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 140
    const-string v2, "screen_width"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 141
    const-string v2, "screen_height"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 142
    const-string v2, "brightness"

    invoke-virtual {v1, v2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 143
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_21
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_21} :catch_24

    return-object v0

    .line 147
    .end local v1    # "response":Lorg/json/JSONObject;
    :cond_22
    nop

    .line 148
    return-object v0

    .line 145
    :catch_24
    move-exception v1

    .line 146
    .local v1, "e":Lorg/json/JSONException;
    return-object v0
.end method

.method public static getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "reason"    # Ljava/lang/String;

    .line 32
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 33
    .local v0, "response":Lorg/json/JSONObject;
    const-string v1, "result"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 34
    const-string v1, "reason"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 35
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_14
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_14} :catch_15

    return-object v1

    .line 36
    .end local v0    # "response":Lorg/json/JSONObject;
    :catch_15
    move-exception v0

    .line 37
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static getNetworkStatusInfo(ZZ)Ljava/lang/String;
    .registers 7
    .param p0, "wifi"    # Z
    .param p1, "cellular"    # Z

    .line 306
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 307
    .local v0, "response":Lorg/json/JSONObject;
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

    .line 308
    const-string v1, "cellular"

    if-eqz p1, :cond_16

    goto :goto_17

    :cond_16
    move v2, v3

    :goto_17
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 309
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1e
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_1e} :catch_1f

    return-object v1

    .line 310
    .end local v0    # "response":Lorg/json/JSONObject;
    :catch_1f
    move-exception v0

    .line 311
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getNetworkStatusInfo failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getNoWifiCellularNetworkResponse()Ljava/lang/String;
    .registers 3

    .line 188
    :try_start_0
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v0

    .line 189
    .local v0, "response":Lorg/json/JSONObject;
    if-eqz v0, :cond_11

    .line 190
    const-string v1, "isConnected"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 191
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_10} :catch_15

    return-object v1

    .line 195
    .end local v0    # "response":Lorg/json/JSONObject;
    :cond_11
    nop

    .line 196
    const-string v0, ""

    return-object v0

    .line 193
    :catch_15
    move-exception v0

    .line 194
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getNoWifiCellularNetworkResponse failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getOSCommonResponse(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "androidId"    # Ljava/lang/String;
    .param p1, "timeZoneId"    # Ljava/lang/String;

    .line 43
    :try_start_0
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v0

    .line 44
    .local v0, "response":Lorg/json/JSONObject;
    const-string v1, "manufacturer"

    sget-object v2, Landroid/os/Build;->SOC_MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 45
    const-string v1, "model"

    sget-object v2, Landroid/os/Build;->SOC_MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 46
    const-string v1, "android_version"

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 47
    const-string v1, "android_sdk"

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 48
    const-string v1, "serial"

    sget-object v2, Landroid/os/Build;->SERIAL:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 49
    const-string v1, "android_id"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 50
    const-string v1, "kernel"

    const-string v2, "ro.kernel.version"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 51
    const-string v1, "product"

    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 52
    const-string v1, "timezone"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 53
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_47
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_47} :catch_48

    return-object v1

    .line 54
    .end local v0    # "response":Lorg/json/JSONObject;
    :catch_48
    move-exception v0

    .line 55
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static getProcessInfoObject(ILjava/lang/String;)Lorg/json/JSONObject;
    .registers 4
    .param p0, "pid"    # I
    .param p1, "processName"    # Ljava/lang/String;

    .line 98
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 99
    .local v0, "response":Lorg/json/JSONObject;
    const-string v1, "pid"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 100
    const-string v1, "processname"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_f
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_f} :catch_10

    .line 101
    return-object v0

    .line 102
    .end local v0    # "response":Lorg/json/JSONObject;
    :catch_10
    move-exception v0

    .line 103
    .local v0, "e":Lorg/json/JSONException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getProcessMemory([Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p0, "processes"    # [Ljava/lang/String;

    .line 374
    :try_start_0
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v0

    .line 375
    .local v0, "response":Lorg/json/JSONObject;
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 376
    .local v1, "memoryArray":Lorg/json/JSONArray;
    array-length v2, p0

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_1b

    aget-object v4, p0, v3

    .line 377
    .local v4, "process":Ljava/lang/String;
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 376
    nop

    .end local v4    # "process":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 379
    :cond_1b
    const-string v2, "process"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 380
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_24
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_24} :catch_25

    return-object v2

    .line 381
    .end local v0    # "response":Lorg/json/JSONObject;
    .end local v1    # "memoryArray":Lorg/json/JSONArray;
    :catch_25
    move-exception v0

    .line 382
    .local v0, "e":Lorg/json/JSONException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getProcessMemoryJSON(IIIIIII)Ljava/lang/String;
    .registers 9
    .param p0, "pid"    # I
    .param p1, "pss"    # I
    .param p2, "uss"    # I
    .param p3, "rss"    # I
    .param p4, "swap"    # I
    .param p5, "javaHeap"    # I
    .param p6, "nativeHeap"    # I

    .line 358
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 359
    .local v0, "obj":Lorg/json/JSONObject;
    const-string v1, "pid"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 360
    const-string v1, "pss"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 361
    const-string v1, "uss"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 362
    const-string v1, "rss"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 363
    const-string v1, "swap"

    invoke-virtual {v0, v1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 364
    const-string v1, "javaHeap"

    invoke-virtual {v0, v1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 365
    const-string v1, "nativeHeap"

    invoke-virtual {v0, v1, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 366
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_2c
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_2c} :catch_2d

    return-object v1

    .line 367
    .end local v0    # "obj":Lorg/json/JSONObject;
    :catch_2d
    move-exception v0

    .line 368
    .local v0, "e":Lorg/json/JSONException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getSucceesTaskBaseResponse()Lorg/json/JSONObject;
    .registers 3

    .line 13
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 14
    .local v0, "response":Lorg/json/JSONObject;
    const-string v1, "result"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_b} :catch_c

    .line 15
    return-object v0

    .line 16
    .end local v0    # "response":Lorg/json/JSONObject;
    :catch_c
    move-exception v0

    .line 17
    .local v0, "e":Lorg/json/JSONException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getSucceesTaskResponse()Ljava/lang/String;
    .registers 2

    .line 22
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v0

    .line 23
    .local v0, "response":Lorg/json/JSONObject;
    if-eqz v0, :cond_f

    .line 24
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 26
    :cond_f
    const-string v1, ""

    return-object v1
.end method

.method public static getSystemMobileUsageResponse(JJJJ)Ljava/lang/String;
    .registers 10
    .param p0, "txByte"    # J
    .param p2, "txPacket"    # J
    .param p4, "rxByte"    # J
    .param p6, "rxPacket"    # J

    .line 260
    :try_start_0
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v0

    .line 261
    .local v0, "response":Lorg/json/JSONObject;
    if-eqz v0, :cond_1f

    .line 262
    const-string v1, "mobileTxByte"

    invoke-virtual {v0, v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 263
    const-string v1, "mobileTxPacket"

    invoke-virtual {v0, v1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 264
    const-string v1, "mobileRxByte"

    invoke-virtual {v0, v1, p4, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 265
    const-string v1, "mobileRxPacket"

    invoke-virtual {v0, v1, p6, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 266
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1e
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_1e} :catch_23

    return-object v1

    .line 270
    .end local v0    # "response":Lorg/json/JSONObject;
    :cond_1f
    nop

    .line 271
    const-string v0, ""

    return-object v0

    .line 268
    :catch_23
    move-exception v0

    .line 269
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getsystemMobileUsageResponse failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getSystemNetworkUsageResponse(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "wifiJson"    # Ljava/lang/String;
    .param p1, "cellularJson"    # Ljava/lang/String;

    .line 276
    const/4 v0, 0x2

    :try_start_1
    new-array v0, v0, [Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->mergeJSONObject([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1b
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1b} :catch_1c

    return-object v0

    .line 277
    :catch_1c
    move-exception v0

    .line 278
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getSystemNetworkUsageResponse failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getSystemStatusInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p0, "battery"    # Ljava/lang/String;
    .param p1, "network"    # Ljava/lang/String;
    .param p2, "audio"    # Ljava/lang/String;
    .param p3, "usb"    # Ljava/lang/String;

    .line 344
    :try_start_0
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v0

    .line 345
    .local v0, "response":Lorg/json/JSONObject;
    const-string v1, "battery"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 346
    const-string v1, "network"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 347
    const-string v1, "audio"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 348
    const-string v1, "usb"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 349
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_30
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_30} :catch_31

    return-object v1

    .line 350
    .end local v0    # "response":Lorg/json/JSONObject;
    :catch_31
    move-exception v0

    .line 351
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getUsbStatusInfo failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getSystemUidResponse(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 5
    .param p0, "appInfoObj"    # Lorg/json/JSONObject;

    .line 60
    const-string v0, ""

    if-eqz p0, :cond_1f

    .line 62
    :try_start_4
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v1

    .line 63
    .local v1, "response":Lorg/json/JSONObject;
    if-eqz v1, :cond_1c

    .line 64
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 65
    .local v2, "appArray":Lorg/json/JSONArray;
    invoke-virtual {v2, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 66
    const-string v3, "apps"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1b
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_1b} :catch_1d

    return-object v0

    .line 71
    .end local v1    # "response":Lorg/json/JSONObject;
    .end local v2    # "appArray":Lorg/json/JSONArray;
    :cond_1c
    goto :goto_1f

    .line 69
    :catch_1d
    move-exception v1

    .line 70
    .local v1, "e":Lorg/json/JSONException;
    return-object v0

    .line 73
    .end local v1    # "e":Lorg/json/JSONException;
    :cond_1f
    :goto_1f
    return-object v0
.end method

.method public static getSystemWifiUsageResponse(JJJJ)Ljava/lang/String;
    .registers 10
    .param p0, "txByte"    # J
    .param p2, "txPacket"    # J
    .param p4, "rxByte"    # J
    .param p6, "rxPacket"    # J

    .line 244
    :try_start_0
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v0

    .line 245
    .local v0, "response":Lorg/json/JSONObject;
    if-eqz v0, :cond_1f

    .line 246
    const-string v1, "wifiTxByte"

    invoke-virtual {v0, v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 247
    const-string v1, "wifiTxPacket"

    invoke-virtual {v0, v1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 248
    const-string v1, "wifiRxByte"

    invoke-virtual {v0, v1, p4, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 249
    const-string v1, "wifiRxPacket"

    invoke-virtual {v0, v1, p6, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 250
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1e
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_1e} :catch_23

    return-object v1

    .line 254
    .end local v0    # "response":Lorg/json/JSONObject;
    :cond_1f
    nop

    .line 255
    const-string v0, ""

    return-object v0

    .line 252
    :catch_23
    move-exception v0

    .line 253
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getSystemWifiUsageResponse failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getTrafficStatResponse(JJJJ)Ljava/lang/String;
    .registers 11
    .param p0, "txByte"    # J
    .param p2, "txPacket"    # J
    .param p4, "rxByte"    # J
    .param p6, "rxPacket"    # J

    .line 153
    const-string v0, ""

    :try_start_2
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v1

    .line 154
    .local v1, "response":Lorg/json/JSONObject;
    if-eqz v1, :cond_21

    .line 155
    const-string v2, "txByte"

    invoke-virtual {v1, v2, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 156
    const-string v2, "txPacket"

    invoke-virtual {v1, v2, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 157
    const-string v2, "rxByte"

    invoke-virtual {v1, v2, p4, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 158
    const-string v2, "rxPacket"

    invoke-virtual {v1, v2, p6, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 159
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_20
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_20} :catch_23

    return-object v0

    .line 163
    .end local v1    # "response":Lorg/json/JSONObject;
    :cond_21
    nop

    .line 164
    return-object v0

    .line 161
    :catch_23
    move-exception v1

    .line 162
    .local v1, "e":Lorg/json/JSONException;
    return-object v0
.end method

.method public static getUidInfoResponse(Lorg/json/JSONArray;)Ljava/lang/String;
    .registers 4
    .param p0, "uidInfoArray"    # Lorg/json/JSONArray;

    .line 124
    const-string v0, ""

    :try_start_2
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v1

    .line 125
    .local v1, "response":Lorg/json/JSONObject;
    if-eqz v1, :cond_14

    if-eqz p0, :cond_14

    .line 126
    const-string v2, "uids"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 127
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_13
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_13} :catch_16

    return-object v0

    .line 131
    .end local v1    # "response":Lorg/json/JSONObject;
    :cond_14
    nop

    .line 132
    return-object v0

    .line 129
    :catch_16
    move-exception v1

    .line 130
    .local v1, "e":Lorg/json/JSONException;
    return-object v0
.end method

.method public static getUsbStatusInfo(IILjava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "connect"    # I
    .param p1, "host"    # I
    .param p2, "function"    # Ljava/lang/String;

    .line 331
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 332
    .local v0, "callback":Lorg/json/JSONObject;
    const-string v1, "connect"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 333
    const-string v1, "host"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 334
    const-string v1, "function"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 335
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_18
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_18} :catch_19

    return-object v1

    .line 336
    .end local v0    # "callback":Lorg/json/JSONObject;
    :catch_19
    move-exception v0

    .line 337
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getUsbStatusInfo failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getWifiCellularNetworkFailResponse(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "reason"    # Ljava/lang/String;

    .line 183
    invoke-static {p0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getWifiCellularNetworkResponse(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p0, "wifiJson"    # Ljava/lang/String;
    .param p1, "cellularJson"    # Ljava/lang/String;

    .line 236
    const/4 v0, 0x2

    :try_start_1
    new-array v0, v0, [Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->mergeJSONObject([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1b
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1b} :catch_1c

    return-object v0

    .line 237
    :catch_1c
    move-exception v0

    .line 238
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getWifiCellularNetworkResponse failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static getWifiNetworkResponse(II)Ljava/lang/String;
    .registers 5
    .param p0, "wifiStandard"    # I
    .param p1, "frequency"    # I

    .line 201
    :try_start_0
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskBaseResponse()Lorg/json/JSONObject;

    move-result-object v0

    .line 202
    .local v0, "response":Lorg/json/JSONObject;
    if-eqz v0, :cond_25

    .line 203
    const-string v1, "isConnected"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 204
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 205
    .local v1, "wifiObject":Lorg/json/JSONObject;
    const-string v2, "standard"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 206
    const-string v2, "frequency"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 207
    const-string v2, "wifiInfo"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 208
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_24
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_24} :catch_29

    return-object v2

    .line 212
    .end local v0    # "response":Lorg/json/JSONObject;
    .end local v1    # "wifiObject":Lorg/json/JSONObject;
    :cond_25
    nop

    .line 213
    const-string v0, ""

    return-object v0

    .line 210
    :catch_29
    move-exception v0

    .line 211
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, "getWifiNetworkResponse failed"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
