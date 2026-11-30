.class public Lcom/android/server/wifi/RandomizedMacStoreData;
.super Ljava/lang/Object;
.source "RandomizedMacStoreData.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field private mMacMapping:Ljava/util/Map;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 8

    if-nez p1, :cond_3

    goto :goto_40

    .line 65
    :cond_3
    :goto_3
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result p3

    if-nez p3, :cond_40

    const/4 p3, 0x1

    .line 66
    new-array p3, p3, [Ljava/lang/String;

    .line 67
    invoke-static {p1, p3}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p4

    const/4 v0, 0x0

    .line 68
    aget-object v1, p3, v0

    if-eqz v1, :cond_3b

    .line 71
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    const-string v2, "MacMapEntry"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 76
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring unknown tag under MacAddressMap: "

    invoke-direct {p4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p3, p3, v0

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "RandomizedMacStoreData"

    invoke-static {p4, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 73
    :cond_36
    check-cast p4, Ljava/util/Map;

    iput-object p4, p0, Lcom/android/server/wifi/RandomizedMacStoreData;->mMacMapping:Ljava/util/Map;

    goto :goto_3

    .line 69
    :cond_3b
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    :cond_40
    :goto_40
    return-void
.end method

.method public getMacMapping()Ljava/util/Map;
    .registers 1

    .line 112
    iget-object p0, p0, Lcom/android/server/wifi/RandomizedMacStoreData;->mMacMapping:Ljava/util/Map;

    if-nez p0, :cond_9

    .line 113
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    :cond_9
    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 97
    const-string p0, "MacAddressMap"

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
    .registers 2

    const/4 v0, 0x0

    .line 86
    iput-object v0, p0, Lcom/android/server/wifi/RandomizedMacStoreData;->mMacMapping:Ljava/util/Map;

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 3

    .line 51
    iget-object p0, p0, Lcom/android/server/wifi/RandomizedMacStoreData;->mMacMapping:Ljava/util/Map;

    if-eqz p0, :cond_9

    .line 52
    const-string p2, "MacMapEntry"

    invoke-static {p1, p2, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_9
    return-void
.end method

.method public setMacMapping(Ljava/util/Map;)V
    .registers 2

    .line 123
    iput-object p1, p0, Lcom/android/server/wifi/RandomizedMacStoreData;->mMacMapping:Ljava/util/Map;

    return-void
.end method
