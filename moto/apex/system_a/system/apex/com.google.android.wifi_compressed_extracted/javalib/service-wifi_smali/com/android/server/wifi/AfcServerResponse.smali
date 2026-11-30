.class public Lcom/android/server/wifi/AfcServerResponse;
.super Ljava/lang/Object;
.source "AfcServerResponse.java"


# instance fields
.field private mAfcChannelAllowance:Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

.field private mAfcResponseCode:I

.field private mAfcResponseDescription:Ljava/lang/String;

.field private mHttpResponseCode:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static convertExpireTimeStringToTimestamp(Ljava/lang/String;)J
    .registers 3

    .line 182
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x14

    if-le v0, v1, :cond_15

    const/4 v0, 0x0

    const/16 v1, 0x13

    .line 183
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Z"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 186
    :cond_15
    invoke-static {p0}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    return-wide v0
.end method

.method public static fromSpectrumInquiryResponse(ILorg/json/JSONObject;)Lcom/android/server/wifi/AfcServerResponse;
    .registers 6

    .line 66
    new-instance v0, Lcom/android/server/wifi/AfcServerResponse;

    invoke-direct {v0}, Lcom/android/server/wifi/AfcServerResponse;-><init>()V

    const/4 v1, 0x0

    if-nez p1, :cond_9

    return-object v1

    .line 72
    :cond_9
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/AfcServerResponse;->setHttpResponseCode(I)V

    .line 73
    invoke-static {p1}, Lcom/android/server/wifi/AfcServerResponse;->parseAfcResponseCode(Lorg/json/JSONObject;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/AfcServerResponse;->setAfcResponseCode(I)V

    .line 74
    invoke-static {p1}, Lcom/android/server/wifi/AfcServerResponse;->getResponseShortDescriptionFromJSON(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/AfcServerResponse;->setAfcResponseDescription(Ljava/lang/String;)V

    .line 78
    iget p0, v0, Lcom/android/server/wifi/AfcServerResponse;->mAfcResponseCode:I

    if-nez p0, :cond_5d

    iget p0, v0, Lcom/android/server/wifi/AfcServerResponse;->mHttpResponseCode:I

    const/16 v2, 0xc8

    if-eq p0, v2, :cond_25

    goto :goto_5d

    .line 85
    :cond_25
    :try_start_25
    new-instance p0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;-><init>()V

    .line 86
    const-string v2, "availableFrequencyInfo"

    .line 87
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 86
    invoke-static {v2}, Lcom/android/server/wifi/AfcServerResponse;->parseAvailableFrequencyInfo(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcFrequencyInfos:Ljava/util/List;

    .line 88
    const-string v2, "availableChannelInfo"

    .line 89
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 88
    invoke-static {v2}, Lcom/android/server/wifi/AfcServerResponse;->parseAvailableChannelInfo(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcChannelInfos:Ljava/util/List;

    .line 92
    const-string v2, "availabilityExpireTime"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 95
    invoke-static {p1}, Lcom/android/server/wifi/AfcServerResponse;->convertExpireTimeStringToTimestamp(Ljava/lang/String;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availabilityExpireTimeMs:J

    .line 97
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/AfcServerResponse;->setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)V
    :try_end_51
    .catch Lorg/json/JSONException; {:try_start_25 .. :try_end_51} :catch_52
    .catch Ljava/lang/NullPointerException; {:try_start_25 .. :try_end_51} :catch_52

    return-object v0

    :catch_52
    move-exception p0

    .line 99
    const-string p1, "WifiAfcServerResponse"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_5d
    :goto_5d
    return-object v0
.end method

.method static getResponseShortDescriptionFromJSON(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 2

    .line 219
    :try_start_0
    const-string v0, "response"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "shortDescription"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_c
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_c} :catch_d
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_c} :catch_d

    return-object p0

    .line 221
    :catch_d
    const-string p0, ""

    return-object p0
.end method

.method static parseAfcResponseCode(Lorg/json/JSONObject;)I
    .registers 2

    .line 196
    :try_start_0
    const-string v0, "response"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "responseCode"

    .line 197
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_c} :catch_d
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_c} :catch_d

    return p0

    .line 201
    :catch_d
    const-string p0, "WifiAfcServerResponse"

    const-string v0, "The available spectrum inquiry response does not contain a response code field."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private static parseAvailableChannelInfo(Lorg/json/JSONArray;)Ljava/util/List;
    .registers 10

    .line 142
    const-string v0, "channelCfi"

    if-eqz p0, :cond_60

    .line 143
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    .line 146
    :goto_b
    :try_start_b
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_58

    .line 148
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "globalOperatingClass"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    move v5, v2

    .line 150
    :goto_1c
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 151
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_55

    .line 152
    new-instance v6, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;

    invoke-direct {v6}, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;-><init>()V

    .line 155
    iput v4, v6, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->globalOperatingClass:I

    .line 156
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 157
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    iput v7, v6, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->channelCfi:I

    .line 158
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "maxEirp"

    .line 159
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v7, v5}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    iput v7, v6, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->maxEirpDbm:I

    .line 160
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_52
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_52} :catch_59
    .catch Ljava/lang/NullPointerException; {:try_start_b .. :try_end_52} :catch_59

    add-int/lit8 v5, v5, 0x1

    goto :goto_1c

    :cond_55
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_58
    return-object v1

    .line 165
    :catch_59
    const-string p0, "WifiAfcServerResponse"

    const-string v0, "Error occurred when parsing available AFC channel info."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_60
    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseAvailableFrequencyInfo(Lorg/json/JSONArray;)Ljava/util/List;
    .registers 6

    if-eqz p0, :cond_47

    .line 111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 114
    :goto_8
    :try_start_8
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_3f

    .line 115
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "frequencyRange"

    .line 116
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 118
    new-instance v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;

    invoke-direct {v3}, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;-><init>()V

    .line 120
    const-string v4, "lowFrequency"

    .line 121
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->startFrequencyMhz:I

    .line 122
    const-string v4, "highFrequency"

    .line 123
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->endFrequencyMhz:I

    .line 125
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "maxPsd"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->maxPsdDbmPerMhz:I

    .line 127
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3c
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_3c} :catch_40
    .catch Ljava/lang/NullPointerException; {:try_start_8 .. :try_end_3c} :catch_40

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_3f
    return-object v0

    .line 131
    :catch_40
    const-string p0, "WifiAfcServerResponse"

    const-string v0, "Error occurred when parsing available AFC frequency info."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_47
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getAfcChannelAllowance()Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;
    .registers 1

    .line 279
    iget-object p0, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcChannelAllowance:Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    return-object p0
.end method

.method public getAfcResponseCode()I
    .registers 1

    .line 257
    iget p0, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcResponseCode:I

    return p0
.end method

.method public getAfcResponseDescription()Ljava/lang/String;
    .registers 1

    .line 271
    iget-object p0, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcResponseDescription:Ljava/lang/String;

    return-object p0
.end method

.method public getHttpResponseCode()I
    .registers 1

    .line 264
    iget p0, p0, Lcom/android/server/wifi/AfcServerResponse;->mHttpResponseCode:I

    return p0
.end method

.method public setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)V
    .registers 2

    .line 243
    iput-object p1, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcChannelAllowance:Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    return-void
.end method

.method public setAfcResponseCode(I)V
    .registers 2

    .line 229
    iput p1, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcResponseCode:I

    return-void
.end method

.method public setAfcResponseDescription(Ljava/lang/String;)V
    .registers 2

    .line 236
    iput-object p1, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcResponseDescription:Ljava/lang/String;

    return-void
.end method

.method public setHttpResponseCode(I)V
    .registers 2

    .line 250
    iput p1, p0, Lcom/android/server/wifi/AfcServerResponse;->mHttpResponseCode:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 284
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 286
    iget-object v1, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcChannelAllowance:Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    const-string v2, "\n"

    if-eqz v1, :cond_b9

    .line 288
    iget-object v1, v1, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcFrequencyInfos:Ljava/util/List;

    if-eqz v1, :cond_55

    .line 289
    const-string v1, "Available frequencies:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    iget-object v1, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcChannelAllowance:Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    iget-object v1, v1, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcFrequencyInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_55

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;

    .line 293
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "   ["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->startFrequencyMhz:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->endFrequencyMhz:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "], maxPsd: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcFrequencyInfo;->maxPsdDbmPerMhz:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "dBm per MHZ\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1c

    .line 300
    :cond_55
    iget-object v1, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcChannelAllowance:Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    iget-object v1, v1, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcChannelInfos:Ljava/util/List;

    if-eqz v1, :cond_a1

    .line 301
    const-string v1, "Available channels:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    iget-object v1, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcChannelAllowance:Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    iget-object v1, v1, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcChannelInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_68
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;

    .line 305
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "   Global operating class: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->globalOperatingClass:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", Cfi: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->channelCfi:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " maxEirp: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v3, Lcom/android/server/wifi/hal/WifiChip$AvailableAfcChannelInfo;->maxEirpDbm:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "dBm\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_68

    .line 311
    :cond_a1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Availability expiration time (ms): "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcChannelAllowance:Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    iget-wide v3, v3, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availabilityExpireTimeMs:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    :cond_b9
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "HTTP response code: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/AfcServerResponse;->mHttpResponseCode:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "AFC response code: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcResponseCode:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "AFC response short description: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/AfcServerResponse;->mAfcResponseDescription:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
