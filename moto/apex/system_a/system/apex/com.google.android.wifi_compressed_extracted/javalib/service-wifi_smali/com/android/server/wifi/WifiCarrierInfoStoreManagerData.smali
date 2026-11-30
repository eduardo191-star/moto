.class public Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;
.super Ljava/lang/Object;
.source "WifiCarrierInfoStoreManagerData.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field private final mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;)V
    .registers 2

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;

    return-void
.end method

.method private parseWifiCarrierInfoStoreMaps(Lorg/xmlpull/v1/XmlPullParser;I)V
    .registers 10

    .line 133
    :cond_0
    :goto_0
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v0

    if-nez v0, :cond_8d

    const/4 v0, 0x1

    .line 134
    new-array v1, v0, [Ljava/lang/String;

    .line 135
    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 136
    aget-object v4, v1, v3

    if-eqz v4, :cond_88

    .line 139
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, -0x1

    sparse-switch v5, :sswitch_data_8e

    goto :goto_3e

    :sswitch_1e
    const-string v5, "UnmergedCarrierNetworkOffloadMap"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_27

    goto :goto_3e

    :cond_27
    const/4 v6, 0x2

    goto :goto_3e

    :sswitch_29
    const-string v5, "AutoJoinFlippedOnOobPseudonymEnabled"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_32

    goto :goto_3e

    :cond_32
    move v6, v0

    goto :goto_3e

    :sswitch_34
    const-string v5, "MergedCarrierNetworkOffloadMap"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3d

    goto :goto_3e

    :cond_3d
    move v6, v3

    :goto_3e
    packed-switch v6, :pswitch_data_9c

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unknown tag under WifiCarrierInfoStoreManagerDataStores: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiCarrierInfoStoreManagerData"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 147
    :pswitch_57
    instance-of v0, v2, Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 148
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;

    check-cast v2, Ljava/util/Map;

    .line 149
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->stringMapToSparseArray(Ljava/util/Map;)Landroid/util/SparseBooleanArray;

    move-result-object v1

    .line 148
    invoke-interface {v0, v1, v3}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;->setCarrierNetworkOffloadMap(Landroid/util/SparseBooleanArray;Z)V

    goto :goto_0

    .line 153
    :pswitch_67
    instance-of v0, v2, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 154
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;->setAutoJoinFlippedOnOobPseudonymEnabled(Z)V

    goto :goto_0

    .line 141
    :pswitch_77
    instance-of v1, v2, Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 142
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;

    check-cast v2, Ljava/util/Map;

    .line 143
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->stringMapToSparseArray(Ljava/util/Map;)Landroid/util/SparseBooleanArray;

    move-result-object v2

    .line 142
    invoke-interface {v1, v2, v0}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;->setCarrierNetworkOffloadMap(Landroid/util/SparseBooleanArray;Z)V

    goto/16 :goto_0

    .line 137
    :cond_88
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    :cond_8d
    return-void

    :sswitch_data_8e
    .sparse-switch
        -0x48c28d97 -> :sswitch_34
        -0x3e0efcc9 -> :sswitch_29
        0xde2742 -> :sswitch_1e
    .end sparse-switch

    :pswitch_data_9c
    .packed-switch 0x0
        :pswitch_77
        :pswitch_67
        :pswitch_57
    .end packed-switch
.end method

.method private sparseArrayToStringMap(Landroid/util/SparseBooleanArray;)Ljava/util/Map;
    .registers 5

    .line 167
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    if-nez p1, :cond_8

    goto :goto_25

    :cond_8
    const/4 v0, 0x0

    .line 171
    :goto_9
    invoke-virtual {p1}, Landroid/util/SparseBooleanArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 172
    invoke-virtual {p1, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_25
    :goto_25
    return-object p0
.end method

.method private stringMapToSparseArray(Ljava/util/Map;)Landroid/util/SparseBooleanArray;
    .registers 5

    .line 178
    new-instance p0, Landroid/util/SparseBooleanArray;

    invoke-direct {p0}, Landroid/util/SparseBooleanArray;-><init>()V

    if-nez p1, :cond_8

    goto :goto_52

    .line 182
    :cond_8
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_52

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 184
    :try_start_1c
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {p0, v1, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V
    :try_end_37
    .catch Ljava/lang/NumberFormatException; {:try_start_1c .. :try_end_37} :catch_38

    goto :goto_10

    .line 186
    :catch_38
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to Integer convert: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiCarrierInfoStoreManagerData"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10

    :cond_52
    :goto_52
    return-object p0
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 5

    .line 124
    iget-object p3, p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;

    invoke-interface {p3}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;->reset()V

    if-eqz p1, :cond_a

    .line 126
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->parseWifiCarrierInfoStoreMaps(Lorg/xmlpull/v1/XmlPullParser;I)V

    :cond_a
    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 204
    const-string p0, "WifiCarrierInfoStoreManagerDataStores"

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

    .line 199
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;->hasNewDataToSerialize()Z

    move-result p0

    return p0
.end method

.method public resetData()V
    .registers 1

    .line 194
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;->reset()V

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 4

    .line 111
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;

    const/4 v0, 0x1

    .line 112
    invoke-interface {p2, v0}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;->getCarrierNetworkOffloadMap(Z)Landroid/util/SparseBooleanArray;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->sparseArrayToStringMap(Landroid/util/SparseBooleanArray;)Ljava/util/Map;

    move-result-object p2

    .line 111
    const-string v0, "MergedCarrierNetworkOffloadMap"

    invoke-static {p1, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 113
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;

    const/4 v0, 0x0

    .line 114
    invoke-interface {p2, v0}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;->getCarrierNetworkOffloadMap(Z)Landroid/util/SparseBooleanArray;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->sparseArrayToStringMap(Landroid/util/SparseBooleanArray;)Ljava/util/Map;

    move-result-object p2

    .line 113
    const-string v0, "UnmergedCarrierNetworkOffloadMap"

    invoke-static {p1, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 115
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;

    .line 116
    invoke-interface {p2}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;->getAutoJoinFlippedOnOobPseudonymEnabled()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 115
    const-string v0, "AutoJoinFlippedOnOobPseudonymEnabled"

    invoke-static {p1, v0, p2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 117
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData;->mDataSource:Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;

    invoke-interface {p0}, Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;->serializeComplete()V

    return-void
.end method
