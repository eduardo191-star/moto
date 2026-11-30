.class public Lcom/mediatek/mbrainlocalservice/helper/TaskTestHelper;
.super Ljava/lang/Object;
.source "TaskTestHelper.java"


# static fields
.field private static final TEST_BROWSER_PACKAGENAME:Ljava/lang/String; = "com.android.browser"

.field private static final TEST_BROWSER_UID:I = 0x277b


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static testAppInfoTask()Ljava/lang/String;
    .registers 3

    .line 38
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 39
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3ea

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 40
    const-string v1, "uid"

    const/16 v2, 0x277b

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 41
    const-string v1, "packagename"

    const-string v2, "com.android.browser"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 42
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1e
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_1e} :catch_1f

    return-object v1

    .line 43
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_1f
    move-exception v0

    .line 44
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testAppSwitchTask()Ljava/lang/String;
    .registers 3

    .line 61
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 62
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3eb

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 63
    const-string v1, "history"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 64
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_16
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_16} :catch_17

    return-object v1

    .line 65
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_17
    move-exception v0

    .line 66
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testCommonTask()Ljava/lang/String;
    .registers 3

    .line 28
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 29
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3e9

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 30
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v1

    .line 31
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_11
    move-exception v0

    .line 32
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testDisableMtklogger()Ljava/lang/String;
    .registers 3

    .line 143
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 144
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x1f42

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 145
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v1

    .line 146
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_11
    move-exception v0

    .line 147
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testEnableMtklogger()Ljava/lang/String;
    .registers 3

    .line 133
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 134
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x1f41

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 135
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v1

    .line 136
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_11
    move-exception v0

    .line 137
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testGetAllUids()Ljava/lang/String;
    .registers 3

    .line 72
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 73
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3ef

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 74
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v1

    .line 75
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_11
    move-exception v0

    .line 76
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testGetCharge()Ljava/lang/String;
    .registers 3

    .line 113
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 114
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3ec

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 115
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v1

    .line 116
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_11
    move-exception v0

    .line 117
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testGetConnectivity()Ljava/lang/String;
    .registers 3

    .line 103
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 104
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3f1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 105
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v1

    .line 106
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_11
    move-exception v0

    .line 107
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testGetDisplayInfo()Ljava/lang/String;
    .registers 3

    .line 82
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 83
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3f0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 84
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v1

    .line 85
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_11
    move-exception v0

    .line 86
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testGetProcessMemory([II)Ljava/lang/String;
    .registers 7
    .param p0, "pids"    # [I
    .param p1, "amsMode"    # I

    .line 163
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 164
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3f4

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 165
    const-string v1, "ams"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 166
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 167
    .local v1, "pidArray":Lorg/json/JSONArray;
    array-length v2, p0

    const/4 v3, 0x0

    :goto_18
    if-ge v3, v2, :cond_23

    aget v4, p0, v3

    .line 168
    .local v4, "pid":I
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 167
    nop

    .end local v4    # "pid":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    .line 170
    :cond_23
    const-string v2, "pid"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 171
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_2c
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_2c} :catch_2d

    return-object v2

    .line 172
    .end local v0    # "test":Lorg/json/JSONObject;
    .end local v1    # "pidArray":Lorg/json/JSONArray;
    :catch_2d
    move-exception v0

    .line 173
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testGetSystemCurrentStatus()Ljava/lang/String;
    .registers 3

    .line 153
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 154
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3f3

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 155
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v1

    .line 156
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_11
    move-exception v0

    .line 157
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testGetSystemNetworkUsage()Ljava/lang/String;
    .registers 3

    .line 123
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 124
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3f2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 125
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v1

    .line 126
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_11
    move-exception v0

    .line 127
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testGetTrafficStats()Ljava/lang/String;
    .registers 3

    .line 92
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 93
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3ee

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 94
    const-string v1, "packagename"

    const-string v2, "com.android.browser"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 95
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_17
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_17} :catch_18

    return-object v1

    .line 96
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_18
    move-exception v0

    .line 97
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testInvalidTask()Ljava/lang/String;
    .registers 2

    .line 12
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 13
    .local v0, "test":Lorg/json/JSONObject;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static testSystemUidInfoTask()Ljava/lang/String;
    .registers 3

    .line 50
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 51
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x3ea

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 52
    const-string v1, "uid"

    const/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 53
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_17
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_17} :catch_18

    return-object v1

    .line 54
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_18
    move-exception v0

    .line 55
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method

.method public static testUnsopportedTask()Ljava/lang/String;
    .registers 3

    .line 18
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 19
    .local v0, "test":Lorg/json/JSONObject;
    const-string v1, "command"

    const/16 v2, 0x15be

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 20
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_10} :catch_11

    return-object v1

    .line 21
    .end local v0    # "test":Lorg/json/JSONObject;
    :catch_11
    move-exception v0

    .line 22
    .local v0, "e":Lorg/json/JSONException;
    const-string v1, ""

    return-object v1
.end method
