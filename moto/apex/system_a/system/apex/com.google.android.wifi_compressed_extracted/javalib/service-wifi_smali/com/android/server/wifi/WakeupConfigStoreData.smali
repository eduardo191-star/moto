.class public Lcom/android/server/wifi/WakeupConfigStoreData;
.super Ljava/lang/Object;
.source "WakeupConfigStoreData.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigStore$StoreData;


# instance fields
.field private mHasBeenRead:Z

.field private final mIsActiveDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

.field private final mIsOnboardedDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

.field private final mNetworkDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

.field private final mNotificationsDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;)V
    .registers 6

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mHasBeenRead:Z

    .line 92
    iput-object p1, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mIsActiveDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    .line 93
    iput-object p2, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mIsOnboardedDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    .line 94
    iput-object p3, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mNotificationsDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    .line 95
    iput-object p4, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mNetworkDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    return-void
.end method

.method private parseFeatureState(Lorg/xmlpull/v1/XmlPullParser;I)V
    .registers 13

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    .line 221
    :goto_4
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v4

    if-nez v4, :cond_74

    const/4 v4, 0x1

    .line 222
    new-array v5, v4, [Ljava/lang/String;

    .line 223
    invoke-static {p1, v5}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 224
    aget-object v7, v5, v0

    if-eqz v7, :cond_6e

    .line 227
    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v8

    const/4 v9, -0x1

    sparse-switch v8, :sswitch_data_90

    :goto_20
    move v4, v9

    goto :goto_40

    :sswitch_22
    const-string v4, "NotificationsShown"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b

    goto :goto_20

    :cond_2b
    const/4 v4, 0x2

    goto :goto_40

    :sswitch_2d
    const-string v8, "IsActive"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_40

    goto :goto_20

    :sswitch_36
    const-string v4, "IsOnboarded"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3f

    goto :goto_20

    :cond_3f
    move v4, v0

    :cond_40
    :goto_40
    packed-switch v4, :pswitch_data_9e

    .line 238
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Unknown value found: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v5, v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "WakeupConfigStoreData"

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 235
    :pswitch_59
    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_4

    .line 229
    :pswitch_60
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_4

    .line 232
    :pswitch_67
    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_4

    .line 225
    :cond_6e
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-void

    .line 243
    :cond_74
    iget-object p1, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mIsActiveDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->setData(Ljava/lang/Object;)V

    .line 244
    iget-object p1, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mIsOnboardedDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->setData(Ljava/lang/Object;)V

    .line 245
    iget-object p0, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mNotificationsDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->setData(Ljava/lang/Object;)V

    return-void

    :sswitch_data_90
    .sparse-switch
        -0x66d2d2e4 -> :sswitch_36
        -0x28c92b10 -> :sswitch_2d
        0x35908d29 -> :sswitch_22
    .end sparse-switch

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_67
        :pswitch_60
        :pswitch_59
    .end packed-switch
.end method

.method private parseNetwork(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/ScanResultMatchInfo;
    .registers 9

    .line 312
    new-instance v0, Lcom/android/server/wifi/ScanResultMatchInfo;

    invoke-direct {v0}, Lcom/android/server/wifi/ScanResultMatchInfo;-><init>()V

    .line 313
    :goto_5
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_82

    .line 314
    const-string v1, "name"

    const/4 v2, 0x0

    invoke-interface {p1, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_32

    .line 315
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2c

    .line 319
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    const-string v2, "SecurityParamsList"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    goto :goto_5

    :cond_26
    add-int/lit8 v1, p2, 0x1

    .line 321
    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/WakeupConfigStoreData;->parseSecurityParamsList(Lorg/xmlpull/v1/XmlPullParser;ILcom/android/server/wifi/ScanResultMatchInfo;)V

    goto :goto_5

    .line 317
    :cond_2c
    const-string p0, "Unexpected null tag found"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v2

    :cond_32
    const/4 v1, 0x1

    .line 327
    new-array v1, v1, [Ljava/lang/String;

    .line 328
    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    .line 329
    aget-object v5, v1, v4

    if-eqz v5, :cond_7c

    .line 332
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    const-string v2, "SSID"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_77

    const-string v2, "Security"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_67

    .line 342
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Ignoring unknown tag under WakeupConfigStoreData: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v1, v4

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WakeupConfigStoreData"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 338
    :cond_67
    iget-object v1, v0, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    check-cast v3, Ljava/lang/Integer;

    .line 339
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v2

    .line 338
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 334
    :cond_77
    check-cast v3, Ljava/lang/String;

    iput-object v3, v0, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    goto :goto_5

    .line 330
    :cond_7c
    const-string p0, "Missing value name"

    invoke-static {p0}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object v2

    :cond_82
    return-object v0
.end method

.method private parseSecurityParams(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/SecurityParams;
    .registers 10

    const/4 p0, 0x0

    move-object v0, p0

    .line 251
    :goto_2
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v1

    if-nez v1, :cond_92

    const/4 v1, 0x1

    .line 252
    new-array v2, v1, [Ljava/lang/String;

    .line 253
    invoke-static {p1, v2}, Lcom/android/server/wifi/util/XmlUtil;->readCurrentValue(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    .line 254
    aget-object v2, v2, v4

    if-eqz v2, :cond_8c

    .line 258
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, -0x1

    sparse-switch v5, :sswitch_data_94

    :goto_1f
    move v1, v6

    goto :goto_4a

    :sswitch_21
    const-string v1, "SaeIsH2eOnlyMode"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    goto :goto_1f

    :cond_2a
    const/4 v1, 0x3

    goto :goto_4a

    :sswitch_2c
    const-string v1, "SecurityType"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_35

    goto :goto_1f

    :cond_35
    const/4 v1, 0x2

    goto :goto_4a

    :sswitch_37
    const-string v4, "IsAddedByAutoUpgrade"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4a

    goto :goto_1f

    :sswitch_40
    const-string v1, "SaeIsPkOnlyMode"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_49

    goto :goto_1f

    :cond_49
    move v1, v4

    :cond_4a
    :goto_4a
    const-string v2, "Missing security type."

    packed-switch v1, :pswitch_data_a6

    goto :goto_2

    :pswitch_50
    if-eqz v0, :cond_5c

    .line 266
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/SecurityParams;->enableSaeH2eOnlyMode(Z)V

    goto :goto_2

    .line 264
    :cond_5c
    invoke-static {v2}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object p0

    .line 260
    :pswitch_60
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/net/wifi/SecurityParams;->createSecurityParamsBySecurityType(I)Landroid/net/wifi/SecurityParams;

    move-result-object v0

    goto :goto_2

    :pswitch_6b
    if-eqz v0, :cond_77

    .line 278
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/SecurityParams;->setIsAddedByAutoUpgrade(Z)V

    goto :goto_2

    .line 276
    :cond_77
    invoke-static {v2}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object p0

    :pswitch_7b
    if-eqz v0, :cond_88

    .line 272
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/wifi/SecurityParams;->enableSaePkOnlyMode(Z)V

    goto/16 :goto_2

    .line 270
    :cond_88
    invoke-static {v2}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object p0

    .line 256
    :cond_8c
    const-string p1, "Missing value name"

    invoke-static {p1}, Lcom/android/server/wifi/util/XmlUtil$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-object p0

    :cond_92
    return-object v0

    nop

    :sswitch_data_94
    .sparse-switch
        -0x42abe755 -> :sswitch_40
        -0x354599a0 -> :sswitch_37
        0x39f82eba -> :sswitch_2c
        0x61468769 -> :sswitch_21
    .end sparse-switch

    :pswitch_data_a6
    .packed-switch 0x0
        :pswitch_7b
        :pswitch_6b
        :pswitch_60
        :pswitch_50
    .end packed-switch
.end method

.method private parseSecurityParamsList(Lorg/xmlpull/v1/XmlPullParser;ILcom/android/server/wifi/ScanResultMatchInfo;)V
    .registers 6

    .line 288
    :cond_0
    :goto_0
    invoke-static {p1, p2}, Lcom/android/server/wifi/util/XmlUtil;->isNextSectionEnd(Lorg/xmlpull/v1/XmlPullParser;I)Z

    move-result v0

    if-nez v0, :cond_24

    .line 289
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    const-string v1, "SecurityParams"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_0

    :cond_16
    add-int/lit8 v0, p2, 0x1

    .line 291
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WakeupConfigStoreData;->parseSecurityParams(Lorg/xmlpull/v1/XmlPullParser;I)Landroid/net/wifi/SecurityParams;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 293
    iget-object v1, p3, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_24
    return-void
.end method

.method private writeFeatureState(Lorg/xmlpull/v1/XmlSerializer;)V
    .registers 5

    .line 125
    const-string v0, "FeatureState"

    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 127
    iget-object v1, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mIsActiveDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    invoke-interface {v1}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->getData()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "IsActive"

    invoke-static {p1, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 128
    iget-object v1, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mIsOnboardedDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    invoke-interface {v1}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->getData()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "IsOnboarded"

    invoke-static {p1, v2, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 129
    iget-object p0, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mNotificationsDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    .line 130
    invoke-interface {p0}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->getData()Ljava/lang/Object;

    move-result-object p0

    .line 129
    const-string v1, "NotificationsShown"

    invoke-static {p1, v1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 132
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private writeNetwork(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/ScanResultMatchInfo;)V
    .registers 6

    .line 168
    const-string v0, "Network"

    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 170
    const-string v1, "SSID"

    iget-object v2, p2, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    invoke-static {p1, v1, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 171
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WakeupConfigStoreData;->writeSecurityParamsList(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/ScanResultMatchInfo;)V

    .line 173
    invoke-static {p1, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method

.method private writeSecurityParamsList(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/ScanResultMatchInfo;)V
    .registers 7

    .line 138
    const-string p0, "SecurityParamsList"

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 139
    iget-object p2, p2, Lcom/android/server/wifi/ScanResultMatchInfo;->securityParamsList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/SecurityParams;

    .line 140
    const-string v1, "SecurityParams"

    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionStart(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    .line 143
    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 141
    const-string v3, "SecurityType"

    invoke-static {p1, v3, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 146
    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->isSaeH2eOnlyMode()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 144
    const-string v3, "SaeIsH2eOnlyMode"

    invoke-static {p1, v3, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 149
    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->isSaePkOnlyMode()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 147
    const-string v3, "SaeIsPkOnlyMode"

    invoke-static {p1, v3, v2}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 152
    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->isAddedByAutoUpgrade()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 150
    const-string v2, "IsAddedByAutoUpgrade"

    invoke-static {p1, v2, v0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextValue(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/Object;)V

    .line 153
    invoke-static {p1, v1}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    goto :goto_b

    .line 155
    :cond_54
    invoke-static {p1, p0}, Lcom/android/server/wifi/util/XmlUtil;->writeNextSectionEnd(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public deserializeData(Lorg/xmlpull/v1/XmlPullParser;IILcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 7

    .line 181
    iget-boolean p3, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mHasBeenRead:Z

    const/4 p4, 0x1

    if-nez p3, :cond_e

    .line 182
    const-string p3, "WakeupConfigStoreData"

    const-string v0, "WifiWake user data has been read"

    invoke-static {p3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iput-boolean p4, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mHasBeenRead:Z

    :cond_e
    if-nez p1, :cond_11

    return-void

    .line 190
    :cond_11
    new-instance p3, Landroid/util/ArraySet;

    invoke-direct {p3}, Landroid/util/ArraySet;-><init>()V

    .line 192
    new-array p4, p4, [Ljava/lang/String;

    .line 193
    :goto_18
    invoke-static {p1, p4, p2}, Lcom/android/server/wifi/util/XmlUtil;->gotoNextSectionOrEnd(Lorg/xmlpull/v1/XmlPullParser;[Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_45

    const/4 v0, 0x0

    .line 194
    aget-object v0, p4, v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    const-string v1, "Network"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    const-string v1, "FeatureState"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35

    goto :goto_18

    :cond_35
    add-int/lit8 v0, p2, 0x1

    .line 196
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WakeupConfigStoreData;->parseFeatureState(Lorg/xmlpull/v1/XmlPullParser;I)V

    goto :goto_18

    :cond_3b
    add-int/lit8 v0, p2, 0x1

    .line 199
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WakeupConfigStoreData;->parseNetwork(Lorg/xmlpull/v1/XmlPullParser;I)Lcom/android/server/wifi/ScanResultMatchInfo;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_18

    .line 204
    :cond_45
    iget-object p0, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mNetworkDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    invoke-interface {p0, p3}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->setData(Ljava/lang/Object;)V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 1

    .line 366
    const-string p0, "WakeupConfigStoreData"

    return-object p0
.end method

.method public getStoreFileId()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method public hasBeenRead()Z
    .registers 1

    .line 102
    iget-boolean p0, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mHasBeenRead:Z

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

    .line 352
    iget-object v0, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mNetworkDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->setData(Ljava/lang/Object;)V

    .line 353
    iget-object v0, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mIsActiveDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->setData(Ljava/lang/Object;)V

    .line 354
    iget-object v0, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mIsOnboardedDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->setData(Ljava/lang/Object;)V

    .line 355
    iget-object p0, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mNotificationsDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->setData(Ljava/lang/Object;)V

    return-void
.end method

.method public serializeData(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/util/WifiConfigStoreEncryptionUtil;)V
    .registers 4

    .line 109
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WakeupConfigStoreData;->writeFeatureState(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 111
    iget-object p2, p0, Lcom/android/server/wifi/WakeupConfigStoreData;->mNetworkDataSource:Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;

    invoke-interface {p2}, Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ScanResultMatchInfo;

    .line 112
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WakeupConfigStoreData;->writeNetwork(Lorg/xmlpull/v1/XmlSerializer;Lcom/android/server/wifi/ScanResultMatchInfo;)V

    goto :goto_f

    :cond_1f
    return-void
.end method
