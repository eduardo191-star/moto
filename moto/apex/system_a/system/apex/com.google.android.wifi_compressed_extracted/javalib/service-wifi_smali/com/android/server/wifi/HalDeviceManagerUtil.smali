.class public abstract Lcom/android/server/wifi/HalDeviceManagerUtil;
.super Ljava/lang/Object;
.source "HalDeviceManagerUtil.java"


# direct methods
.method private static chipConcurrencyCombinationLimitToJson(Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;)Lorg/json/JSONObject;
    .registers 4

    .line 136
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 137
    const-string v1, "maxIfaces"

    iget v2, p0, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 138
    new-instance v1, Lorg/json/JSONArray;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/List;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string p0, "types"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private static chipConcurrencyCombinationToJson(Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;)Lorg/json/JSONObject;
    .registers 4

    .line 111
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 112
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 113
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;->limits:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;

    .line 114
    invoke-static {v2}, Lcom/android/server/wifi/HalDeviceManagerUtil;->chipConcurrencyCombinationLimitToJson(Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_10

    .line 116
    :cond_24
    const-string p0, "limits"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private static chipModeToJson(Lcom/android/server/wifi/hal/WifiChip$ChipMode;)Lorg/json/JSONObject;
    .registers 4

    .line 86
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 87
    const-string v1, "id"

    iget v2, p0, Lcom/android/server/wifi/hal/WifiChip$ChipMode;->id:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 88
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 89
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip$ChipMode;->availableCombinations:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;

    .line 90
    invoke-static {v2}, Lcom/android/server/wifi/HalDeviceManagerUtil;->chipConcurrencyCombinationToJson(Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_17

    .line 92
    :cond_2b
    const-string p0, "availableCombinations"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private static jsonToChipConcurrencyCombination(Lorg/json/JSONObject;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;
    .registers 4

    .line 122
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 123
    const-string v1, "limits"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v1, 0x0

    .line 124
    :goto_c
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_20

    .line 126
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/wifi/HalDeviceManagerUtil;->jsonToChipConcurrencyCombinationLimit(Lorg/json/JSONObject;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;

    move-result-object v2

    .line 125
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 128
    :cond_20
    new-instance p0, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method private static jsonToChipConcurrencyCombinationLimit(Lorg/json/JSONObject;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;
    .registers 5

    .line 144
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 145
    const-string v1, "types"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    .line 146
    :goto_c
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_20

    .line 147
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 149
    :cond_20
    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;

    const-string v2, "maxIfaces"

    .line 150
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-direct {v1, p0, v0}, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;-><init>(ILjava/util/List;)V

    return-object v1
.end method

.method private static jsonToChipMode(Lorg/json/JSONObject;)Lcom/android/server/wifi/hal/WifiChip$ChipMode;
    .registers 5

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 98
    const-string v1, "availableCombinations"

    .line 99
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    .line 100
    :goto_c
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_20

    .line 102
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 101
    invoke-static {v3}, Lcom/android/server/wifi/HalDeviceManagerUtil;->jsonToChipConcurrencyCombination(Lorg/json/JSONObject;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 104
    :cond_20
    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$ChipMode;

    const-string v2, "id"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    invoke-direct {v1, p0, v0}, Lcom/android/server/wifi/hal/WifiChip$ChipMode;-><init>(ILjava/util/List;)V

    return-object v1
.end method

.method static jsonToStaticChipInfo(Lorg/json/JSONObject;)Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;
    .registers 5

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 73
    const-string v1, "chipId"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 74
    const-string v2, "availableModes"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v2, 0x0

    .line 75
    :goto_12
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_26

    .line 76
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/wifi/HalDeviceManagerUtil;->jsonToChipMode(Lorg/json/JSONObject;)Lcom/android/server/wifi/hal/WifiChip$ChipMode;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 78
    :cond_26
    new-instance p0, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;

    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;-><init>(ILjava/util/ArrayList;)V

    return-object p0
.end method

.method static staticChipInfoToJson(Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;)Lorg/json/JSONObject;
    .registers 6

    .line 61
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 62
    const-string v1, "chipId"

    invoke-virtual {p0}, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;->getChipId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 63
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 64
    invoke-virtual {p0}, Lcom/android/server/wifi/HalDeviceManagerUtil$StaticChipInfo;->getAvailableModes()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_1c
    if-ge v3, v2, :cond_2e

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/server/wifi/hal/WifiChip$ChipMode;

    .line 65
    invoke-static {v4}, Lcom/android/server/wifi/HalDeviceManagerUtil;->chipModeToJson(Lcom/android/server/wifi/hal/WifiChip$ChipMode;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1c

    .line 67
    :cond_2e
    const-string p0, "availableModes"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method
