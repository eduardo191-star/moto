.class public Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;
.super Ljava/lang/Object;
.source "ImsiPrivacyProtectionExemptionStoreData.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field private final mDataSource:Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;)V
    .registers 2

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;->mDataSource:Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;

    return-void
.end method

.method private integerMapToStringMap(Ljava/util/Map;)Ljava/util/Map;
    .registers 4

    .line 120
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    if-nez p1, :cond_8

    goto :goto_34

    .line 124
    :cond_8
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 125
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    :cond_34
    :goto_34
    return-object p0
.end method

.method private parseCarrierImsiProtectionExemptionMap(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Ljava/util/Map;
    .registers 9

    .line 97
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    .line 98
    :cond_5
    :goto_5
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result p4

    if-nez p4, :cond_47

    const/4 p4, 0x1

    .line 99
    new-array p4, p4, [Ljava/lang/String;

    .line 100
    invoke-static {p1, p4}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 101
    aget-object v2, p4, v1

    if-eqz v2, :cond_40

    .line 104
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v3, "CarrierExemptionMap"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_38

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unknown tag under ImsiPrivacyProtectionExemptionMap: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p4, p4, v1

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v0, "ImsiPrivacyProtectionExemptionStoreData"

    invoke-static {v0, p4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 106
    :cond_38
    instance-of p4, v0, Ljava/util/Map;

    if-eqz p4, :cond_5

    .line 107
    check-cast v0, Ljava/util/Map;

    move-object p3, v0

    goto :goto_5

    .line 102
    :cond_40
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 117
    :cond_47
    invoke-direct {p0, p3}, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;->stringMapToIntegerMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private stringMapToIntegerMap(Ljava/util/Map;)Ljava/util/Map;
    .registers 5

    .line 130
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    if-nez p1, :cond_8

    goto :goto_4a

    .line 134
    :cond_8
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 136
    :try_start_1c
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2f
    .catch Ljava/lang/NumberFormatException; {:try_start_1c .. :try_end_2f} :catch_30

    goto :goto_10

    .line 138
    :catch_30
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to Integer convert: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsiPrivacyProtectionExemptionStoreData"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10

    :cond_4a
    :goto_4a
    return-object p0
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 6

    .line 89
    iget-object v0, p0, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;->mDataSource:Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;

    if-nez p1, :cond_a

    .line 86
    sget-object p0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;->fromDeserialized(Ljava/util/Map;)V

    return-void

    .line 89
    :cond_a
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;->parseCarrierImsiProtectionExemptionMap(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;->fromDeserialized(Ljava/util/Map;)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 153
    const-string p0, "ImsiPrivacyProtectionExemptionMap"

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

    .line 149
    iget-object p0, p0, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;->mDataSource:Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;->hasNewDataToSerialize()Z

    move-result p0

    return p0
.end method

.method public resetData()V
    .registers 1

    .line 145
    iget-object p0, p0, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;->mDataSource:Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;->reset()V

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 3

    .line 77
    iget-object p2, p0, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;->mDataSource:Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;

    invoke-interface {p2}, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData$DataSource;->toSerialize()Ljava/util/Map;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/server/wifi/ImsiPrivacyProtectionExemptionStoreData;->integerMapToStringMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    .line 78
    const-string p2, "CarrierExemptionMap"

    invoke-static {p1, p2, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
