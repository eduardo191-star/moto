.class public Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData;
.super Ljava/lang/Object;
.source "PasspointConfigSharedStoreData.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field private final mDataSource:Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;)V
    .registers 2

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData;->mDataSource:Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;

    return-void
.end method

.method private deserializeShareData(Lorg/xmlpull/v1/XmlPullParser;I)V
    .registers 8

    .line 144
    :goto_0
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v0

    if-nez v0, :cond_44

    const/4 v0, 0x1

    .line 145
    new-array v0, v0, [Ljava/lang/String;

    .line 146
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    .line 147
    aget-object v3, v0, v2

    if-eqz v3, :cond_3f

    .line 150
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    const-string v4, "ProviderIndex"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_33

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Ignoring unknown value under share store data "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PasspointConfigSharedStoreData"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 152
    :cond_33
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData;->mDataSource:Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;->setProviderIndex(J)V

    goto :goto_0

    .line 148
    :cond_3f
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    :cond_44
    return-void
.end method

.method private serializeShareData(Lorg/xmlpull/v1/XmlSerializer;)V
    .registers 4

    .line 131
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData;->mDataSource:Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;->getProviderIndex()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string v0, "ProviderIndex"

    invoke-static {p1, v0, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 95
    :cond_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData;->deserializeShareData(Lorg/xmlpull/v1/XmlPullParser;I)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 114
    const-string p0, "PasspointConfigData"

    return-object p0
.end method

.method public getStoreFileId()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public resetData()V
    .registers 3

    .line 103
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData;->mDataSource:Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;

    const-wide/16 v0, 0x0

    invoke-interface {p0, v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;->setProviderIndex(J)V

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 3

    .line 83
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData;->serializeShareData(Lorg/xmlpull/v1/XmlSerializer;)V

    return-void
.end method
