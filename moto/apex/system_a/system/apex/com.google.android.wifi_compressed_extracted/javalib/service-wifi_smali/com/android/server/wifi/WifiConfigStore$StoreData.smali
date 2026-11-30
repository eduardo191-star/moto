.class public interface abstract Lcom/android/server/wifi/WifiConfigStore$StoreData;
.super Ljava/lang/Object;
.source "WifiConfigStore.java"


# virtual methods
.method public abstract deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
.end method

.method public deserializeDataForSection(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;Ljava/lang/String;)V
    .registers 6

    .line 956
    invoke-interface {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V

    return-void
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public getSectionsToParse()Ljava/util/Set;
    .registers 1

    .line 985
    invoke-interface {p0}, Lcom/android/server/wifi/WifiConfigStore$StoreData;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public abstract getStoreFileId()I
.end method

.method public abstract hasNewDataToSerialize()Z
.end method

.method public abstract resetData()V
.end method

.method public abstract serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
.end method
