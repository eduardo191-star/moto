.class public Lcom/android/server/wifi/NetworkRequestStoreData;
.super Ljava/lang/Object;
.source "NetworkRequestStoreData.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field private final mDataSource:Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;)V
    .registers 2

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lcom/android/server/wifi/NetworkRequestStoreData;->mDataSource:Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;

    return-void
.end method

.method private parseApprovedAccessPoint(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;
    .registers 13

    const/4 p0, 0x0

    const/4 v0, -0x1

    move-object v1, p0

    move-object v2, v1

    move v3, v0

    .line 251
    :goto_5
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v4

    if-nez v4, :cond_72

    const/4 v4, 0x1

    .line 252
    new-array v5, v4, [Ljava/lang/String;

    .line 253
    invoke-static {p1, v5}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    .line 254
    aget-object v8, v5, v7

    if-eqz v8, :cond_6c

    .line 257
    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_90

    :goto_21
    move v4, v0

    goto :goto_41

    :sswitch_23
    const-string v4, "BSSID"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2c

    goto :goto_21

    :cond_2c
    const/4 v4, 0x2

    goto :goto_41

    :sswitch_2e
    const-string v9, "SSID"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_41

    goto :goto_21

    :sswitch_37
    const-string v4, "NetworkType"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_40

    goto :goto_21

    :cond_40
    move v4, v7

    :cond_41
    :goto_41
    packed-switch v4, :pswitch_data_9e

    .line 268
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Ignoring unknown value name found: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v5, v5, v7

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "NetworkRequestStoreData"

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 262
    :pswitch_5a
    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v2

    goto :goto_5

    .line 259
    :pswitch_61
    move-object v1, v6

    check-cast v1, Ljava/lang/String;

    goto :goto_5

    .line 265
    :pswitch_65
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_5

    .line 255
    :cond_6c
    const-string p1, "Missing value name"

    invoke-static {p1}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object p0

    :cond_72
    if-eqz v1, :cond_8a

    if-eqz v2, :cond_84

    if-eq v3, v0, :cond_7e

    .line 281
    new-instance p0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;-><init>(Ljava/lang/String;Landroid/net/MacAddress;I)V

    return-object p0

    .line 279
    :cond_7e
    const-string p1, "XML parsing of network type failed"

    invoke-static {p1}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object p0

    .line 276
    :cond_84
    const-string p1, "XML parsing of bssid failed"

    invoke-static {p1}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object p0

    .line 273
    :cond_8a
    const-string p1, "XML parsing of ssid failed"

    invoke-static {p1}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object p0

    :sswitch_data_90
    .sparse-switch
        -0x1041c198 -> :sswitch_37
        0x26fb7b -> :sswitch_2e
        0x3c90abd -> :sswitch_23
    .end sparse-switch

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_65
        :pswitch_61
        :pswitch_5a
    .end packed-switch
.end method

.method private parseApprovedAccessPoints(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/Set;
    .registers 7

    .line 221
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 222
    :goto_5
    const-string v1, "AccessPoint"

    invoke-static {p1, v1, p2}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithNameOrEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_20

    add-int/lit8 v1, p2, 0x1

    .line 228
    :try_start_f
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/NetworkRequestStoreData;->parseApprovedAccessPoint(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;

    move-result-object v1

    .line 229
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_16} :catch_17

    goto :goto_5

    :catch_17
    move-exception v1

    .line 232
    const-string v2, "NetworkRequestStoreData"

    const-string v3, "Failed to parse network suggestion. Skipping..."

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_5

    :cond_20
    return-object v0
.end method

.method private parseApprovedAccessPointsMap(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/Map;
    .registers 7

    .line 194
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 195
    :goto_5
    const-string v1, "ApprovedAccessPointsPerApp"

    invoke-static {p1, v1, p2}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionWithNameOrEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 200
    :try_start_d
    const-string v1, "RequestorPackageName"

    .line 201
    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil;->readNextValueWithName(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    add-int/lit8 v2, p2, 0x1

    .line 203
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/NetworkRequestStoreData;->parseApprovedAccessPoints(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/Set;

    move-result-object v2

    .line 204
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1e
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_1e} :catch_1f

    goto :goto_5

    :catch_1f
    move-exception v1

    .line 207
    const-string v2, "NetworkRequestStoreData"

    const-string v3, "Failed to parse network suggestion. Skipping..."

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_5

    :cond_28
    return-object v0
.end method

.method private serializeApprovedAccessPoint(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;)V
    .registers 5

    .line 176
    const-string p0, "AccessPoint"

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 177
    const-string v0, "SSID"

    iget-object v1, p2, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->ssid:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 178
    iget-object v0, p2, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->bssid:Landroid/net/MacAddress;

    .line 179
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 178
    const-string v1, "BSSID"

    invoke-static {p1, v1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 180
    iget p2, p2, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;->networkType:I

    .line 181
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 180
    const-string v0, "NetworkType"

    invoke-static {p1, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 182
    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private serializeApprovedAccessPoints(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Set;)V
    .registers 4

    .line 162
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;

    .line 163
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/NetworkRequestStoreData;->serializeApprovedAccessPoint(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/WifiNetworkFactory$AccessPoint;)V

    goto :goto_4

    :cond_14
    return-void
.end method

.method private serializeApprovedAccessPointsMap(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Map;)V
    .registers 7

    if-nez p2, :cond_3

    goto :goto_34

    .line 143
    :cond_3
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 144
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 145
    const-string v2, "ApprovedAccessPointsPerApp"

    invoke-static {p1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 147
    const-string v3, "RequestorPackageName"

    invoke-static {p1, v3, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 148
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/NetworkRequestStoreData;->serializeApprovedAccessPoints(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Set;)V

    .line 149
    invoke-static {p1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    goto :goto_b

    :cond_34
    :goto_34
    return-void
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 107
    :cond_3
    iget-object p3, p0, Lcom/android/server/wifi/NetworkRequestStoreData;->mDataSource:Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/NetworkRequestStoreData;->parseApprovedAccessPointsMap(Lorg/xmlpull/v1/XmlPullParser;I)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p3, p0}, Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;->fromDeserialized(Ljava/util/Map;)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 122
    const-string p0, "NetworkRequestMap"

    return-object p0
.end method

.method public getStoreFileId()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 117
    iget-object p0, p0, Lcom/android/server/wifi/NetworkRequestStoreData;->mDataSource:Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;->hasNewDataToSerialize()Z

    move-result p0

    return p0
.end method

.method public resetData()V
    .registers 1

    .line 112
    iget-object p0, p0, Lcom/android/server/wifi/NetworkRequestStoreData;->mDataSource:Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;->reset()V

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 3

    .line 95
    iget-object p2, p0, Lcom/android/server/wifi/NetworkRequestStoreData;->mDataSource:Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;

    invoke-interface {p2}, Lcom/android/server/wifi/NetworkRequestStoreData$DataSource;->toSerialize()Ljava/util/Map;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/NetworkRequestStoreData;->serializeApprovedAccessPointsMap(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/Map;)V

    return-void
.end method
