.class public Lcom/android/server/wifi/SsidSetStoreData;
.super Ljava/lang/Object;
.source "SsidSetStoreData.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field private final mDataSource:Lcom/android/server/wifi/SsidSetStoreData$DataSource;

.field private final mTagName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/android/server/wifi/SsidSetStoreData$DataSource;)V
    .registers 4

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ConfigData"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/SsidSetStoreData;->mTagName:Ljava/lang/String;

    .line 77
    iput-object p2, p0, Lcom/android/server/wifi/SsidSetStoreData;->mDataSource:Lcom/android/server/wifi/SsidSetStoreData$DataSource;

    return-void
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 8

    if-nez p1, :cond_3

    goto :goto_53

    .line 99
    :cond_3
    :goto_3
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result p3

    if-nez p3, :cond_53

    const/4 p3, 0x1

    .line 100
    new-array p3, p3, [Ljava/lang/String;

    .line 101
    invoke-static {p1, p3}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p4

    const/4 v0, 0x0

    .line 102
    aget-object v1, p3, v0

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4e

    .line 105
    aget-object v1, p3, v0

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    const-string v2, "SSIDSet"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_46

    .line 110
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v1, "Ignoring unknown tag under "

    invoke-direct {p4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SsidSetStoreData;->mTagName:Ljava/lang/String;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p3, p3, v0

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "SsidSetStoreData"

    invoke-static {p4, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 107
    :cond_46
    iget-object p3, p0, Lcom/android/server/wifi/SsidSetStoreData;->mDataSource:Lcom/android/server/wifi/SsidSetStoreData$DataSource;

    check-cast p4, Ljava/util/Set;

    invoke-interface {p3, p4}, Lcom/android/server/wifi/SsidSetStoreData$DataSource;->setSsids(Ljava/util/Set;)V

    goto :goto_3

    .line 103
    :cond_4e
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    :cond_53
    :goto_53
    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 129
    iget-object p0, p0, Lcom/android/server/wifi/SsidSetStoreData;->mTagName:Ljava/lang/String;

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

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public resetData()V
    .registers 2

    .line 118
    iget-object p0, p0, Lcom/android/server/wifi/SsidSetStoreData;->mDataSource:Lcom/android/server/wifi/SsidSetStoreData$DataSource;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p0, v0}, Lcom/android/server/wifi/SsidSetStoreData$DataSource;->setSsids(Ljava/util/Set;)V

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 3

    .line 84
    iget-object p2, p0, Lcom/android/server/wifi/SsidSetStoreData;->mDataSource:Lcom/android/server/wifi/SsidSetStoreData$DataSource;

    invoke-interface {p2}, Lcom/android/server/wifi/SsidSetStoreData$DataSource;->getSsids()Ljava/util/Set;

    move-result-object p2

    if-eqz p2, :cond_19

    .line 85
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_19

    .line 86
    iget-object p0, p0, Lcom/android/server/wifi/SsidSetStoreData;->mDataSource:Lcom/android/server/wifi/SsidSetStoreData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/SsidSetStoreData$DataSource;->getSsids()Ljava/util/Set;

    move-result-object p0

    const-string p2, "SSIDSet"

    invoke-static {p1, p2, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_19
    return-void
.end method
