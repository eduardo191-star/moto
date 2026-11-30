.class public Lcom/mediatek/mbrainlocalservice/helper/TaskHelper;
.super Ljava/lang/Object;
.source "TaskHelper.java"


# static fields
.field public static final ACTION_CALLBACK_NETWORK_STAT:I = 0x7d1

.field public static final ACTION_CMD_MTKLOGGER_DISABLE:I = 0x1f42

.field public static final ACTION_CMD_MTKLOGGER_ENABLE:I = 0x1f41

.field public static final ACTION_GET_ACCU_TRAFFIC_INFO:I = 0x3ee

.field public static final ACTION_GET_APP_INFO:I = 0x3ea

.field public static final ACTION_GET_APP_SWITCH_INFO:I = 0x3eb

.field public static final ACTION_GET_CHARGE_INFO:I = 0x3ec

.field public static final ACTION_GET_CONNECTIVITY_INFO:I = 0x3f1

.field public static final ACTION_GET_CURRENT_STATUS_INFO:I = 0x3f3

.field public static final ACTION_GET_DISPLAY_INFO:I = 0x3f0

.field public static final ACTION_GET_OS_COMMON:I = 0x3e9

.field public static final ACTION_GET_PROCESS_MEMORY:I = 0x3f4

.field public static final ACTION_GET_SYSTEM_NETWORK_USAGE:I = 0x3f2

.field public static final ACTION_GET_TIMEZONE_INFO:I = 0x3ed

.field public static final ACTION_GET_UIDS_INFO:I = 0x3ef

.field public static final ACTION_NONE:I = 0x0

.field public static final ACTION_VENDOR_API_GET_DATA_BACK:I = 0x2329

.field public static final ACTION_VENDOR_GET_DATA:I = 0x1869f

.field private static final ATTR_AMS:Ljava/lang/String; = "ams"

.field private static final ATTR_COMMAND:Ljava/lang/String; = "command"

.field private static final ATTR_HISTROY:Ljava/lang/String; = "history"

.field private static final ATTR_PACKAGE_NAME:Ljava/lang/String; = "packagename"

.field private static final ATTR_PID:Ljava/lang/String; = "pid"

.field private static final ATTR_UID:Ljava/lang/String; = "uid"

.field private static final ATTR_VENDOR:Ljava/lang/String; = "vendor"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getTaskPids(Ljava/lang/String;)[I
    .registers 7
    .param p0, "request"    # Ljava/lang/String;

    .line 113
    const-string v0, "pid"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 114
    .local v2, "jsonRequest":Lorg/json/JSONObject;
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 115
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 116
    .local v0, "array":Lorg/json/JSONArray;
    if-eqz v0, :cond_2b

    .line 117
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    new-array v3, v3, [I

    .line 118
    .local v3, "pids":[I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1b
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_2a

    .line 119
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    aput v5, v3, v4
    :try_end_27
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_27} :catch_2c

    .line 118
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 121
    .end local v4    # "i":I
    :cond_2a
    return-object v3

    .line 124
    .end local v0    # "array":Lorg/json/JSONArray;
    .end local v3    # "pids":[I
    :cond_2b
    return-object v1

    .line 125
    .end local v2    # "jsonRequest":Lorg/json/JSONObject;
    :catch_2c
    move-exception v0

    .line 126
    .local v0, "e":Lorg/json/JSONException;
    return-object v1
.end method

.method public static getTaskType(Ljava/lang/String;)I
    .registers 5
    .param p0, "request"    # Ljava/lang/String;

    .line 44
    const-string v0, "command"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 45
    .local v2, "jsonRequest":Lorg/json/JSONObject;
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1b

    .line 46
    const-string v0, "vendor"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 47
    const v0, 0x1869f

    return v0

    .line 49
    :cond_1a
    return v1

    .line 52
    :cond_1b
    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_1f
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_1f} :catch_20

    return v0

    .line 54
    .end local v2    # "jsonRequest":Lorg/json/JSONObject;
    :catch_20
    move-exception v0

    .line 55
    .local v0, "e":Lorg/json/JSONException;
    return v1
.end method

.method public static getTaskUid(Ljava/lang/String;)I
    .registers 6
    .param p0, "request"    # Ljava/lang/String;

    .line 79
    const-string v0, "uid"

    const/4 v1, -0x1

    :try_start_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 80
    .local v2, "jsonRequest":Lorg/json/JSONObject;
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3
    :try_end_c
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_c} :catch_3b

    const-string v4, "packagename"

    if-nez v3, :cond_17

    :try_start_10
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_17

    .line 81
    return v1

    .line 83
    :cond_17
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 84
    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    .line 85
    :cond_23
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 86
    const-string v0, ""

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 87
    .local v0, "packageName":Ljava/lang/String;
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 88
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->getUidByPackageName(Ljava/lang/String;)I

    move-result v1
    :try_end_39
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_39} :catch_3b

    return v1

    .line 91
    .end local v0    # "packageName":Ljava/lang/String;
    :cond_3a
    return v1

    .line 93
    .end local v2    # "jsonRequest":Lorg/json/JSONObject;
    :catch_3b
    move-exception v0

    .line 94
    .local v0, "e":Lorg/json/JSONException;
    return v1
.end method

.method public static getTaskUidOrPackageName(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "request"    # Ljava/lang/String;

    .line 61
    const-string v0, "uid"

    const-string v1, ""

    :try_start_4
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 62
    .local v2, "jsonRequest":Lorg/json/JSONObject;
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3
    :try_end_d
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_d} :catch_34

    const-string v4, "packagename"

    if-nez v3, :cond_18

    :try_start_11
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_18

    .line 63
    return-object v1

    .line 65
    :cond_18
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 66
    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 67
    :cond_28
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 68
    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_32
    .catch Lorg/json/JSONException; {:try_start_11 .. :try_end_32} :catch_34

    return-object v0

    .line 70
    :cond_33
    return-object v1

    .line 72
    .end local v2    # "jsonRequest":Lorg/json/JSONObject;
    :catch_34
    move-exception v0

    .line 73
    .local v0, "e":Lorg/json/JSONException;
    return-object v1
.end method

.method public static isAMSMode(Ljava/lang/String;)Z
    .registers 5
    .param p0, "request"    # Ljava/lang/String;

    .line 132
    const-string v0, "ams"

    const/4 v1, 0x1

    :try_start_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 133
    .local v2, "jsonRequest":Lorg/json/JSONObject;
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_17

    .line 134
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0
    :try_end_12
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_12} :catch_18

    .line 135
    .local v0, "isAMSMode":I
    if-ne v0, v1, :cond_15

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    return v1

    .line 137
    .end local v0    # "isAMSMode":I
    :cond_17
    return v1

    .line 138
    .end local v2    # "jsonRequest":Lorg/json/JSONObject;
    :catch_18
    move-exception v0

    .line 139
    .local v0, "e":Lorg/json/JSONException;
    return v1
.end method

.method public static isTaskHistorical(Ljava/lang/String;)Z
    .registers 4
    .param p0, "request"    # Ljava/lang/String;

    .line 100
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 101
    .local v1, "jsonRequest":Lorg/json/JSONObject;
    const-string v2, "command"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_f

    .line 102
    return v0

    .line 104
    :cond_f
    const-string v2, "history"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2
    :try_end_15
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_15} :catch_19

    if-lez v2, :cond_18

    const/4 v0, 0x1

    :cond_18
    return v0

    .line 106
    .end local v1    # "jsonRequest":Lorg/json/JSONObject;
    :catch_19
    move-exception v1

    .line 107
    .local v1, "e":Lorg/json/JSONException;
    return v0
.end method
