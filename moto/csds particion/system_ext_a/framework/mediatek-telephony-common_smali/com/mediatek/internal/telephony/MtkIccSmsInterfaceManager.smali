.class public Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
.super Lcom/android/internal/telephony/IccSmsInterfaceManager;
.source "MtkIccSmsInterfaceManager.java"


# static fields
.field private static final blacklist CB_ACTIVATION_OFF:I = 0x0

.field private static final blacklist CB_ACTIVATION_ON:I = 0x1

.field private static final blacklist CB_ACTIVATION_UNKNOWN:I = -0x1

.field static final blacklist DBG:Z = true

.field private static final blacklist EVENT_GET_BROADCAST_ACTIVATION_DONE:I = 0x6a

.field private static final blacklist EVENT_GET_BROADCAST_CONFIG_CHANNEL_DONE:I = 0x6c

.field private static final blacklist EVENT_GET_BROADCAST_CONFIG_LANGUAGE_DONE:I = 0x6e

.field private static final blacklist EVENT_GET_SMSC_ADDRESS_BUNDLE_DONE:I = 0x71

.field private static final blacklist EVENT_GET_SMSC_ADDRESS_DONE:I = 0x70

.field private static final blacklist EVENT_GET_SMS_PARAMS:I = 0x67

.field private static final blacklist EVENT_GET_SMS_SIM_MEM_STATUS_DONE:I = 0x65

.field private static final blacklist EVENT_INSERT_TEXT_MESSAGE_TO_ICC_DONE:I = 0x66

.field private static final blacklist EVENT_LOAD_ONE_RECORD_DONE:I = 0x69

.field private static final blacklist EVENT_MTK_LOAD_DONE:I = 0x73

.field private static final blacklist EVENT_MTK_UPDATE_DONE:I = 0x74

.field private static final blacklist EVENT_REMOVE_BROADCAST_MSG_DONE:I = 0x6b

.field private static final blacklist EVENT_SET_BROADCAST_CONFIG_LANGUAGE_DONE:I = 0x6d

.field private static final blacklist EVENT_SET_ETWS_CONFIG_DONE:I = 0x6f

.field private static final blacklist EVENT_SET_SMSC_ADDRESS_DONE:I = 0x72

.field private static final blacklist EVENT_SET_SMS_PARAMS:I = 0x68

.field private static final blacklist EVENT_SIM_SMS_DELETE_DONE:I = 0x64

.field private static final blacklist INDEXT_SPLITOR:Ljava/lang/String; = ","

.field static final blacklist LOG_TAG:Ljava/lang/String; = "MtkIccSmsInterfaceManager"

.field private static blacklist sConcatenatedRef:I


# instance fields
.field private blacklist mCurrentCellBroadcastActivation:I

.field protected blacklist mMtkHandler:Landroid/os/Handler;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 139
    const/16 v0, 0x1c8

    sput v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sConcatenatedRef:I

    return-void
.end method

.method protected constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 4
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 375
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/IccSmsInterfaceManager;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 142
    new-instance v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager$1;-><init>(Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    .line 1602
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mCurrentCellBroadcastActivation:I

    .line 376
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;Ljava/util/ArrayList;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;
    .param p1, "x1"    # Ljava/util/ArrayList;

    .line 115
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->markMessagesAsRead(Ljava/util/ArrayList;)V

    return-void
.end method

.method private static blacklist checkPhoneNumberCharacter(C)Z
    .registers 2
    .param p0, "c"    # C

    .line 1259
    const/16 v0, 0x30

    if-lt p0, v0, :cond_8

    const/16 v0, 0x39

    if-le p0, v0, :cond_23

    :cond_8
    const/16 v0, 0x2a

    if-eq p0, v0, :cond_23

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_23

    const/16 v0, 0x23

    if-eq p0, v0, :cond_23

    const/16 v0, 0x4e

    if-eq p0, v0, :cond_23

    const/16 v0, 0x20

    if-eq p0, v0, :cond_23

    const/16 v0, 0x2d

    if-ne p0, v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v0, 0x1

    :goto_24
    return v0
.end method

.method private static blacklist checkPhoneNumberInternal(Ljava/lang/String;)Z
    .registers 5
    .param p0, "number"    # Ljava/lang/String;

    .line 1264
    const/4 v0, 0x1

    if-nez p0, :cond_4

    .line 1265
    return v0

    .line 1268
    :cond_4
    const/4 v1, 0x0

    .local v1, "i":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .local v2, "n":I
    :goto_9
    if-ge v1, v2, :cond_1b

    .line 1269
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->checkPhoneNumberCharacter(C)Z

    move-result v3

    if-eqz v3, :cond_19

    .line 1270
    nop

    .line 1268
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 1272
    :cond_19
    const/4 v0, 0x0

    return v0

    .line 1276
    .end local v1    # "i":I
    .end local v2    # "n":I
    :cond_1b
    return v0
.end method

.method private blacklist exitECBMIfNeeded(Ljava/lang/String;)V
    .registers 5
    .param p1, "callingPackage"    # Ljava/lang/String;

    .line 1836
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isInEcm()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 1837
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->isVVM(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_36

    .line 1838
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " normal text message, exitECBM"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1839
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1840
    .local v0, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    const-string v1, "AT+VMEMEXIT"

    const-string v2, "+VMEMEXIT"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->invokeOemRilRequestStrings([Ljava/lang/String;Landroid/os/Message;)V

    .line 1843
    .end local v0    # "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    :cond_36
    return-void
.end method

.method private blacklist filterDestAddress(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "destAddr"    # Ljava/lang/String;

    .line 1320
    const/4 v0, 0x0

    .line 1321
    .local v0, "result":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-static {v1, v2, p1}, Lcom/android/internal/telephony/SmsNumberUtils;->filterDestAddr(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1322
    if-eqz v0, :cond_11

    move-object v1, v0

    goto :goto_12

    :cond_11
    move-object v1, p1

    :goto_12
    return-object v1
.end method

.method private static blacklist getNextConcatRef()I
    .registers 2

    .line 1255
    sget v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sConcatenatedRef:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sConcatenatedRef:I

    return v0
.end method

.method private blacklist isVVM(Ljava/lang/String;)Z
    .registers 11
    .param p1, "callingPackage"    # Ljava/lang/String;

    .line 1794
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telecom/TelecomManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    .line 1795
    .local v0, "telecomManager":Landroid/telecom/TelecomManager;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1796
    .local v1, "packages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_1f

    .line 1797
    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->getDefaultDialerPackage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1798
    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->getSystemDialerPackage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1800
    :cond_1f
    const/4 v2, 0x0

    .line 1801
    .local v2, "carrierConfig":Landroid/os/PersistableBundle;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 1803
    .local v3, "token":J
    :try_start_24
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-class v6, Landroid/telephony/CarrierConfigManager;

    .line 1804
    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/telephony/CarrierConfigManager;

    .line 1805
    .local v5, "configManager":Landroid/telephony/CarrierConfigManager;
    if-eqz v5, :cond_3b

    .line 1806
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v6}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v6
    :try_end_3a
    .catchall {:try_start_24 .. :try_end_3a} :catchall_94

    move-object v2, v6

    .line 1809
    .end local v5    # "configManager":Landroid/telephony/CarrierConfigManager;
    :cond_3b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1810
    nop

    .line 1812
    if-eqz v2, :cond_63

    .line 1813
    nop

    .line 1815
    const-string v5, "carrier_vvm_package_name_string"

    invoke-virtual {v2, v5}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1813
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1816
    nop

    .line 1817
    const-string v5, "carrier_vvm_package_name_string_array"

    invoke-virtual {v2, v5}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1818
    .local v5, "vvmPackages":[Ljava/lang/String;
    if-eqz v5, :cond_63

    array-length v6, v5

    if-lez v6, :cond_63

    .line 1819
    array-length v6, v5

    const/4 v7, 0x0

    :goto_59
    if-ge v7, v6, :cond_63

    aget-object v8, v5, v7

    .line 1820
    .local v8, "packageName":Ljava/lang/String;
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1819
    .end local v8    # "packageName":Ljava/lang/String;
    add-int/lit8 v7, v7, 0x1

    goto :goto_59

    .line 1824
    .end local v5    # "vvmPackages":[Ljava/lang/String;
    :cond_63
    const/4 v5, 0x0

    .line 1825
    .local v5, "isVVM":Z
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "vvm apks: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1826
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_93

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 1827
    .local v7, "packageName":Ljava/lang/String;
    invoke-virtual {p1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_92

    .line 1828
    const/4 v5, 0x1

    .line 1829
    goto :goto_93

    .line 1831
    .end local v7    # "packageName":Ljava/lang/String;
    :cond_92
    goto :goto_7e

    .line 1832
    :cond_93
    :goto_93
    return v5

    .line 1809
    .end local v5    # "isVVM":Z
    :catchall_94
    move-exception v5

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1810
    throw v5
.end method

.method private static blacklist isValidParameters(Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)Z
    .registers 6
    .param p0, "destinationAddress"    # Ljava/lang/String;
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "sentIntent"    # Landroid/app/PendingIntent;

    .line 1336
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1338
    .local v0, "sentIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1341
    .local v1, "parts":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1342
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1348
    invoke-static {p0, v1, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->isValidParameters(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Z

    move-result v2

    return v2
.end method

.method private static blacklist isValidParameters(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Z
    .registers 9
    .param p0, "destinationAddress"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;)Z"
        }
    .end annotation

    .line 1362
    .local p1, "parts":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p2, "sentIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    const/4 v0, 0x1

    if-eqz p1, :cond_5e

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_5e

    .line 1366
    :cond_a
    invoke-static {p0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->isValidSmsDestinationAddress(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "IccSmsInterfaceManagerEx"

    if-nez v1, :cond_42

    .line 1367
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_14
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_2b

    .line 1368
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/PendingIntent;

    .line 1369
    .local v4, "sentIntent":Landroid/app/PendingIntent;
    if-eqz v4, :cond_28

    .line 1371
    :try_start_22
    invoke-virtual {v4, v0}, Landroid/app/PendingIntent;->send(I)V
    :try_end_25
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_22 .. :try_end_25} :catch_26

    .line 1372
    :goto_25
    goto :goto_28

    :catch_26
    move-exception v5

    goto :goto_25

    .line 1367
    .end local v4    # "sentIntent":Landroid/app/PendingIntent;
    :cond_28
    :goto_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 1376
    .end local v1    # "i":I
    :cond_2b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid destinationAddress: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1377
    return v2

    .line 1380
    :cond_42
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 1381
    const-string v0, "Invalid destinationAddress"

    invoke-static {v3, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1382
    return v2

    .line 1384
    :cond_4e
    if-eqz p1, :cond_58

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v1, v0, :cond_57

    goto :goto_58

    .line 1389
    :cond_57
    return v0

    .line 1385
    :cond_58
    :goto_58
    const-string v0, "Invalid message body"

    invoke-static {v3, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1386
    return v2

    .line 1363
    :cond_5e
    :goto_5e
    return v0
.end method

.method private static blacklist isValidSmsDestinationAddress(Ljava/lang/String;)Z
    .registers 4
    .param p0, "da"    # Ljava/lang/String;

    .line 1400
    invoke-static {p0}, Landroid/telephony/PhoneNumberUtils;->extractNetworkPortion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1401
    .local v0, "encodeAddress":Ljava/lang/String;
    const/4 v1, 0x1

    if-nez v0, :cond_8

    .line 1402
    return v1

    .line 1404
    :cond_8
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    xor-int/2addr v1, v2

    return v1
.end method


# virtual methods
.method public blacklist activateCellBroadcastSms(Z)Z
    .registers 5
    .param p1, "activate"    # Z

    .line 1408
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "activateCellBroadcastSms activate : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1409
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.RECEIVE_EMERGENCY_BROADCAST"

    const-string v2, "Activate CellBroadcast"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1412
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->setCellBroadcastActivation(Z)Z

    move-result v0

    return v0
.end method

.method protected blacklist buildValidRawData(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "[B>;)",
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/telephony/SmsRawData;",
            ">;"
        }
    .end annotation

    .line 506
    .local p1, "messages":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[B>;"
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 509
    .local v0, "count":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 512
    .local v1, "ret":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/SmsRawData;>;"
    const/4 v2, 0x0

    .line 514
    .local v2, "validSmsCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_b
    if-ge v3, v0, :cond_30

    .line 515
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 516
    .local v4, "ba":[B
    const/4 v5, 0x0

    aget-byte v5, v4, v5

    if-nez v5, :cond_1d

    .line 517
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    .line 520
    :cond_1d
    add-int/lit8 v2, v2, 0x1

    .line 522
    new-instance v5, Lcom/android/internal/telephony/SmsRawData;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-direct {v5, v6}, Lcom/android/internal/telephony/SmsRawData;-><init>([B)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 514
    .end local v4    # "ba":[B
    :goto_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 526
    .end local v3    # "i":I
    :cond_30
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "validSmsCount = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 529
    return-object v1
.end method

.method public blacklist copyTextMessageToIccCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IJ)I
    .registers 19
    .param p1, "callingPkg"    # Ljava/lang/String;
    .param p2, "scAddress"    # Ljava/lang/String;
    .param p3, "address"    # Ljava/lang/String;
    .param p5, "status"    # I
    .param p6, "timestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IJ)I"
        }
    .end annotation

    .line 1002
    .local p4, "text":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "copyTextMessageToIccCard, message count: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1003
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " status: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v9, p5

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1002
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1005
    const-string v1, "Copying message to USIM/SIM"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->enforceReceiveAndSend(Ljava/lang/String;)V

    .line 1006
    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v2, 0x16

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    move-object v10, p1

    invoke-virtual {v1, v2, v3, p1}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3d

    .line 1008
    return v2

    .line 1013
    :cond_3d
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->getSmsSimMemoryStatus(Ljava/lang/String;)Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;

    move-result-object v1

    .line 1015
    .local v1, "memStatus":Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    if-nez v1, :cond_49

    .line 1016
    const-string v3, "Fail to get SIM memory status"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1017
    return v2

    .line 1019
    :cond_49
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;->getUnused()I

    move-result v2

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_5a

    .line 1020
    const-string v2, "SIM memory is not enough"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1021
    const/4 v2, 0x7

    return v2

    .line 1026
    :cond_5a
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move/from16 v6, p5

    move-wide/from16 v7, p6

    invoke-virtual/range {v2 .. v8}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->copyTextMessageToIccCard(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IJ)I

    move-result v2

    return v2
.end method

.method public blacklist getAllMessagesFromIccEf(Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .param p1, "callingPackage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/SmsRawData;",
            ">;"
        }
    .end annotation

    .line 469
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getAllMessagesFromEF "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 472
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.RECEIVE_SMS"

    const-string v2, "Reading messages from Icc"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v1, 0x15

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v0, v1, v2, p1}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_33

    .line 477
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 480
    :cond_33
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 481
    .local v0, "getRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 484
    :try_start_39
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getIccFileHandler()Lcom/android/internal/telephony/uicc/IccFileHandler;

    move-result-object v1

    .line 485
    .local v1, "fh":Lcom/android/internal/telephony/uicc/IccFileHandler;
    if-nez v1, :cond_4b

    .line 486
    const-string v2, "MtkIccSmsInterfaceManager"

    const-string v3, "Cannot load Sms records. No icc card?"

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 487
    monitor-exit v0

    const/4 v2, 0x0

    return-object v2

    .line 490
    :cond_4b
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v3, 0x73

    invoke-virtual {v2, v3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 491
    .local v2, "response":Landroid/os/Message;
    const/16 v3, 0x6f3c

    invoke-virtual {v1, v3, v2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFLinearFixedAll(ILandroid/os/Message;)V

    .line 493
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 494
    .end local v1    # "fh":Lcom/android/internal/telephony/uicc/IccFileHandler;
    .end local v2    # "response":Landroid/os/Message;
    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_39 .. :try_end_5c} :catchall_61

    .line 495
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    return-object v1

    .line 494
    :catchall_61
    move-exception v1

    :try_start_62
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_61

    throw v1
.end method

.method public blacklist getAllMessagesFromIccEfByMode(Ljava/lang/String;I)Ljava/util/List;
    .registers 8
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/SmsRawData;",
            ">;"
        }
    .end annotation

    .line 924
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getAllMessagesFromIccEfByMode, mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 925
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lt p2, v1, :cond_7d

    const/4 v2, 0x2

    if-le p2, v2, :cond_1e

    goto :goto_7d

    .line 931
    :cond_1e
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.RECEIVE_SMS"

    const-string v4, "Reading messages from Icc"

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 935
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v3, 0x15

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    invoke-virtual {v2, v3, v4, p1}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_3b

    .line 937
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 940
    :cond_3b
    new-instance v2, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v2}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 941
    .local v2, "getRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v2

    .line 943
    :try_start_41
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getIccFileHandler()Lcom/android/internal/telephony/uicc/IccFileHandler;

    move-result-object v3

    .line 944
    .local v3, "fh":Lcom/android/internal/telephony/uicc/IccFileHandler;
    if-nez v3, :cond_52

    .line 945
    const-string v1, "MtkIccSmsInterfaceManager"

    const-string v4, "Cannot load Sms records. No icc card?"

    invoke-static {v1, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 946
    monitor-exit v2

    return-object v0

    .line 949
    :cond_52
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v4, 0x73

    invoke-virtual {v0, v4, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 950
    .local v0, "response":Landroid/os/Message;
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v4

    if-ne v1, v4, :cond_74

    .line 951
    const-string v1, "MtkIccSmsInterfaceManager"

    const-string v4, "getAllMessagesFromIccEfByMode. In the case of GSM phone"

    invoke-static {v1, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 952
    move-object v1, v3

    check-cast v1, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;

    .line 953
    .local v1, "sfh":Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;
    const/16 v4, 0x6f3c

    invoke-virtual {v1, v4, p2, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;->loadEFLinearFixedAll(IILandroid/os/Message;)V

    .line 955
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 957
    .end local v0    # "response":Landroid/os/Message;
    .end local v1    # "sfh":Lcom/mediatek/internal/telephony/uicc/MtkSIMFileHandler;
    .end local v3    # "fh":Lcom/android/internal/telephony/uicc/IccFileHandler;
    :cond_74
    monitor-exit v2
    :try_end_75
    .catchall {:try_start_41 .. :try_end_75} :catchall_7a

    .line 958
    iget-object v0, v2, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    return-object v0

    .line 957
    :catchall_7a
    move-exception v0

    :try_start_7b
    monitor-exit v2
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_7a

    throw v0

    .line 926
    .end local v2    # "getRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    :cond_7d
    :goto_7d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAllMessagesFromIccEfByMode wrong mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 927
    return-object v0
.end method

.method public blacklist getCellBroadcastLangs()Ljava/lang/String;
    .registers 4

    .line 1470
    const-string v0, "getCellBroadcastLangs"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1471
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.RECEIVE_EMERGENCY_BROADCAST"

    const-string v2, "Get CellBroadcast Langs"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1474
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1475
    .local v0, "getCBLRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 1476
    :try_start_14
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x6e

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1479
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1480
    .local v2, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    invoke-virtual {v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getGsmBroadcastLangs(Landroid/os/Message;)V

    .line 1482
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1483
    .end local v1    # "response":Landroid/os/Message;
    .end local v2    # "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_14 .. :try_end_29} :catchall_2e

    .line 1484
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    return-object v1

    .line 1483
    :catchall_2e
    move-exception v1

    :try_start_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    throw v1
.end method

.method public blacklist getCellBroadcastRanges()Ljava/lang/String;
    .registers 4

    .line 1433
    const-string v0, "getCellBroadcastChannels"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1434
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.RECEIVE_EMERGENCY_BROADCAST"

    const-string v2, "Get CellBroadcast Ranges"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1437
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1438
    .local v0, "getCBRRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 1439
    :try_start_14
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x6c

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1442
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v2, v1}, Lcom/android/internal/telephony/CommandsInterface;->getGsmBroadcastConfig(Landroid/os/Message;)V

    .line 1444
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1445
    .end local v1    # "response":Landroid/os/Message;
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_14 .. :try_end_27} :catchall_2c

    .line 1447
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    return-object v1

    .line 1445
    :catchall_2c
    move-exception v1

    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    throw v1
.end method

.method public blacklist getMessageFromIccEf(Ljava/lang/String;I)Lcom/android/internal/telephony/SmsRawData;
    .registers 7
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "index"    # I

    .line 897
    const-string v0, "getMessageFromIccEf"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 899
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.RECEIVE_SMS"

    const-string v2, "Reading messages from SIM"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 902
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v1, 0x15

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v0, v1, v2, p1}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_22

    .line 904
    const/4 v0, 0x0

    return-object v0

    .line 907
    :cond_22
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 908
    .local v0, "getRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 910
    :try_start_28
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getIccFileHandler()Lcom/android/internal/telephony/uicc/IccFileHandler;

    move-result-object v1

    .line 911
    .local v1, "fh":Lcom/android/internal/telephony/uicc/IccFileHandler;
    if-eqz v1, :cond_40

    .line 912
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v3, 0x69

    invoke-virtual {v2, v3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 914
    .local v2, "response":Landroid/os/Message;
    const/16 v3, 0x6f3c

    invoke-virtual {v1, v3, p2, v2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFLinearFixed(IILandroid/os/Message;)V

    .line 916
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 918
    .end local v1    # "fh":Lcom/android/internal/telephony/uicc/IccFileHandler;
    .end local v2    # "response":Landroid/os/Message;
    :cond_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_28 .. :try_end_41} :catchall_46

    .line 920
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/telephony/SmsRawData;

    return-object v1

    .line 918
    :catchall_46
    move-exception v1

    :try_start_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw v1
.end method

.method public blacklist getScAddress()Ljava/lang/String;
    .registers 4

    .line 1531
    const-string v0, "getScAddress"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1532
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    const-string v2, "get Sc Address"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1535
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1536
    .local v0, "getScRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 1537
    :try_start_14
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x70

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1540
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/Phone;->getSmscAddress(Landroid/os/Message;)V

    .line 1542
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1543
    .end local v1    # "response":Landroid/os/Message;
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_14 .. :try_end_25} :catchall_2f

    .line 1545
    const-string v1, "getScAddress: exit"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1546
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    return-object v1

    .line 1543
    :catchall_2f
    move-exception v1

    :try_start_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_2f

    throw v1
.end method

.method public blacklist getScAddressWithErrorCode()Landroid/os/Bundle;
    .registers 4

    .line 1555
    const-string v0, "getScAddressWithErrorCode"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1556
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    const-string v2, "get Sc Address with error code"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1559
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1560
    .local v0, "getScERequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 1561
    :try_start_14
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x71

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1564
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/Phone;->getSmscAddress(Landroid/os/Message;)V

    .line 1566
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1567
    .end local v1    # "response":Landroid/os/Message;
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_14 .. :try_end_25} :catchall_2f

    .line 1569
    const-string v1, "getScAddressWithErrorCode error code done"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1570
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Landroid/os/Bundle;

    return-object v1

    .line 1567
    :catchall_2f
    move-exception v1

    :try_start_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_2f

    throw v1
.end method

.method public blacklist getSmsParameters(Ljava/lang/String;)Lmediatek/telephony/MtkSmsParameters;
    .registers 5
    .param p1, "callingPackage"    # Ljava/lang/String;

    .line 962
    const-string v0, "getSmsParameters"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 963
    const-string v0, "Get SMS parametner on SIM"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->enforceReceiveAndSend(Ljava/lang/String;)V

    .line 964
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v1, 0x15

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v0, v1, v2, p1}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1a

    .line 966
    const/4 v0, 0x0

    return-object v0

    .line 968
    :cond_1a
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 969
    .local v0, "getParamRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 970
    :try_start_20
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x67

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 972
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 973
    .local v2, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    invoke-virtual {v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getSmsParameters(Landroid/os/Message;)V

    .line 975
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 976
    .end local v1    # "response":Landroid/os/Message;
    .end local v2    # "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_20 .. :try_end_35} :catchall_3a

    .line 977
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Lmediatek/telephony/MtkSmsParameters;

    return-object v1

    .line 976
    :catchall_3a
    move-exception v1

    :try_start_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_3a

    throw v1
.end method

.method public blacklist getSmsSimMemoryStatus(Ljava/lang/String;)Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    .registers 7
    .param p1, "callingPackage"    # Ljava/lang/String;

    .line 1231
    const-string v0, "getSmsSimMemoryStatus"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1232
    const-string v0, "Get SMS SIM Card Memory Status from RUIM"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->enforceReceiveAndSend(Ljava/lang/String;)V

    .line 1233
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v1, 0x15

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v0, v1, v2, p1}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1a

    .line 1235
    const/4 v0, 0x0

    return-object v0

    .line 1237
    :cond_1a
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1238
    .local v0, "getRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 1239
    :try_start_20
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x65

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1241
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1242
    .local v2, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3b

    .line 1243
    invoke-virtual {v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getSmsRuimMemoryStatus(Landroid/os/Message;)V

    goto :goto_3e

    .line 1245
    :cond_3b
    invoke-virtual {v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getSmsSimMemoryStatus(Landroid/os/Message;)V

    .line 1248
    :goto_3e
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1249
    .end local v1    # "response":Landroid/os/Message;
    .end local v2    # "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_20 .. :try_end_42} :catchall_47

    .line 1251
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;

    return-object v1

    .line 1249
    :catchall_47
    move-exception v1

    :try_start_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    throw v1
.end method

.method public blacklist insertRawMessageToIccCard(Ljava/lang/String;I[B[B)Lmediatek/telephony/MtkSimSmsInsertStatus;
    .registers 11
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "status"    # I
    .param p3, "pdu"    # [B
    .param p4, "smsc"    # [B

    .line 1199
    new-instance v0, Lmediatek/telephony/MtkSimSmsInsertStatus;

    const/4 v1, 0x0

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lmediatek/telephony/MtkSimSmsInsertStatus;-><init>(ILjava/lang/String;)V

    .line 1200
    .local v0, "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    const-string v1, "insertRawMessageToIccCard"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1201
    const-string v1, "insertRaw insert message into SIM"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->enforceReceiveAndSend(Ljava/lang/String;)V

    .line 1202
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v2, 0x16

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v1, v2, v3, p1}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_24

    .line 1204
    const/4 v1, 0x1

    iput v1, v0, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    .line 1205
    return-object v0

    .line 1207
    :cond_24
    new-instance v1, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v1}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1208
    .local v1, "insertRawRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v1

    .line 1209
    :try_start_2a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v3, 0x74

    invoke-virtual {v2, v3, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 1212
    .local v2, "response":Landroid/os/Message;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v3

    const/4 v4, 0x2

    if-eq v4, v3, :cond_4b

    .line 1213
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v3, v3, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-static {p4}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v4

    .line 1214
    invoke-static {p3}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v5

    .line 1213
    invoke-interface {v3, p2, v4, v5, v2}, Lcom/android/internal/telephony/CommandsInterface;->writeSmsToSim(ILjava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    goto :goto_52

    .line 1216
    :cond_4b
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v3, v3, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v3, p2, p3, v2}, Lcom/android/internal/telephony/CommandsInterface;->writeSmsToRuim(I[BLandroid/os/Message;)V

    .line 1219
    :goto_52
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1220
    .end local v2    # "response":Landroid/os/Message;
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_2a .. :try_end_56} :catchall_6b

    .line 1221
    iget-object v2, v1, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    move-object v0, v2

    check-cast v0, Lmediatek/telephony/MtkSimSmsInsertStatus;

    .line 1222
    iget v2, v0, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    if-nez v2, :cond_65

    .line 1223
    const-string v2, "insertRaw message inserted"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    goto :goto_6a

    .line 1225
    :cond_65
    const-string v2, "insertRaw pdu insert fail"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1227
    :goto_6a
    return-object v0

    .line 1220
    :catchall_6b
    move-exception v2

    :try_start_6c
    monitor-exit v1
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_6b

    throw v2
.end method

.method public blacklist insertTextMessageToIccCard(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IJ)Lmediatek/telephony/MtkSimSmsInsertStatus;
    .registers 41
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "scAddress"    # Ljava/lang/String;
    .param p3, "address"    # Ljava/lang/String;
    .param p5, "status"    # I
    .param p6, "timestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IJ)",
            "Lmediatek/telephony/MtkSimSmsInsertStatus;"
        }
    .end annotation

    .line 1032
    .local p4, "text":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v7, p0

    move-object/from16 v8, p4

    move/from16 v9, p5

    new-instance v0, Lmediatek/telephony/MtkSimSmsInsertStatus;

    const-string v1, ""

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lmediatek/telephony/MtkSimSmsInsertStatus;-><init>(ILjava/lang/String;)V

    .line 1034
    .local v0, "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    const-string v1, "insertTextMessageToIccCard"

    invoke-virtual {v7, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1035
    const-string v1, "insertText insert message into SIM"

    invoke-virtual {v7, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->enforceReceiveAndSend(Ljava/lang/String;)V

    .line 1036
    iget-object v1, v7, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v3, 0x16

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    move-object/from16 v10, p1

    invoke-virtual {v1, v3, v4, v10}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_2c

    .line 1038
    iput v3, v0, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    .line 1039
    return-object v0

    .line 1042
    :cond_2c
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v15

    .line 1043
    .local v15, "msgCount":I
    const/4 v1, 0x1

    .line 1045
    .local v1, "isDeliverPdu":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "insertText msgCount="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", status="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1047
    const-string v4, ""

    iput-object v4, v0, Lmediatek/telephony/MtkSimSmsInsertStatus;->indexInIcc:Ljava/lang/String;

    .line 1049
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->getSmsSimMemoryStatus(Ljava/lang/String;)Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;

    move-result-object v17

    .line 1050
    .local v17, "memStatus":Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;
    if-eqz v17, :cond_27d

    .line 1051
    invoke-virtual/range {v17 .. v17}, Lcom/mediatek/internal/telephony/MtkIccSmsStorageStatus;->getUnused()I

    move-result v4

    .line 1052
    .local v4, "unused":I
    const/4 v5, 0x7

    if-ge v4, v15, :cond_8b

    .line 1053
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insertText SIM mem is not enough ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1054
    iput v5, v0, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    .line 1055
    return-object v0

    .line 1057
    .end local v4    # "unused":I
    :cond_8b
    nop

    .line 1063
    invoke-static/range {p2 .. p2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->checkPhoneNumberInternal(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_9b

    .line 1064
    const-string v4, "insertText invalid sc address"

    invoke-virtual {v7, v4}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1065
    const/4 v4, 0x0

    move-object/from16 v26, v4

    .end local p2    # "scAddress":Ljava/lang/String;
    .local v4, "scAddress":Ljava/lang/String;
    goto :goto_9d

    .line 1063
    .end local v4    # "scAddress":Ljava/lang/String;
    .restart local p2    # "scAddress":Ljava/lang/String;
    :cond_9b
    move-object/from16 v26, p2

    .line 1068
    .end local p2    # "scAddress":Ljava/lang/String;
    .local v26, "scAddress":Ljava/lang/String;
    :goto_9d
    invoke-static/range {p3 .. p3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->checkPhoneNumberInternal(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_ad

    .line 1069
    const-string v2, "insertText invalid address"

    invoke-virtual {v7, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1070
    const/16 v2, 0x8

    iput v2, v0, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    .line 1071
    return-object v0

    .line 1074
    :cond_ad
    if-eq v9, v3, :cond_db

    const/4 v4, 0x3

    if-ne v9, v4, :cond_b3

    goto :goto_db

    .line 1077
    :cond_b3
    const/4 v4, 0x5

    if-eq v9, v4, :cond_d2

    if-ne v9, v5, :cond_b9

    goto :goto_d2

    .line 1081
    :cond_b9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "insertText invalid status "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1082
    iput v3, v0, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    .line 1083
    return-object v0

    .line 1078
    :cond_d2
    :goto_d2
    const-string v4, "insertText to encode submit pdu"

    invoke-virtual {v7, v4}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1079
    const/4 v1, 0x0

    move/from16 v27, v1

    goto :goto_e3

    .line 1075
    :cond_db
    :goto_db
    const-string v4, "insertText to encode delivery pdu"

    invoke-virtual {v7, v4}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1076
    const/4 v1, 0x1

    move/from16 v27, v1

    .line 1085
    .end local v1    # "isDeliverPdu":Z
    .local v27, "isDeliverPdu":Z
    :goto_e3
    const-string v1, "insertText params check pass"

    invoke-virtual {v7, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1087
    iget-object v1, v7, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v1

    const/4 v4, 0x2

    if-ne v4, v1, :cond_100

    .line 1088
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p5

    move-wide/from16 v5, p6

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->writeTextMessageToRuim(Ljava/lang/String;Ljava/util/List;IJ)Lmediatek/telephony/MtkSimSmsInsertStatus;

    move-result-object v1

    return-object v1

    .line 1092
    :cond_100
    const/4 v1, 0x0

    .line 1093
    .local v1, "encoding":I
    new-array v4, v15, [Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    .line 1094
    .local v4, "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_104
    if-ge v5, v15, :cond_123

    .line 1095
    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6, v2}, Lcom/android/internal/telephony/gsm/SmsMessage;->calculateLength(Ljava/lang/CharSequence;Z)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    move-result-object v6

    aput-object v6, v4, v5

    .line 1097
    aget-object v6, v4, v5

    iget v6, v6, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    if-eq v1, v6, :cond_120

    if-eqz v1, :cond_11c

    if-ne v1, v3, :cond_120

    .line 1100
    :cond_11c
    aget-object v6, v4, v5

    iget v1, v6, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    .line 1094
    :cond_120
    add-int/lit8 v5, v5, 0x1

    goto :goto_104

    .line 1104
    .end local v5    # "i":I
    :cond_123
    const-string v2, "insertText create & insert pdu start..."

    invoke-virtual {v7, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1105
    const/4 v2, 0x0

    move v5, v2

    move-object v2, v0

    .end local v0    # "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    .local v2, "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    .restart local v5    # "i":I
    :goto_12b
    if-ge v5, v15, :cond_264

    .line 1106
    iget v0, v2, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    if-ne v0, v3, :cond_139

    if-lez v5, :cond_139

    .line 1107
    const-string v0, "insertText last message insert fail"

    invoke-virtual {v7, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1108
    return-object v2

    .line 1111
    :cond_139
    const/4 v0, -0x1

    .line 1112
    .local v0, "singleShiftId":I
    const/4 v6, -0x1

    .line 1113
    .local v6, "lockingShiftId":I
    aget-object v11, v4, v5

    iget v14, v11, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->shiftLangId:I

    .line 1114
    .local v14, "language":I
    move v11, v1

    .line 1116
    .local v11, "encoding_detail":I
    if-ne v1, v3, :cond_182

    .line 1117
    aget-object v12, v4, v5

    iget v12, v12, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageTable:I

    if-lez v12, :cond_15e

    aget-object v12, v4, v5

    iget v12, v12, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageShiftTable:I

    if-lez v12, :cond_15e

    .line 1118
    aget-object v12, v4, v5

    iget v0, v12, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageTable:I

    .line 1119
    aget-object v12, v4, v5

    iget v6, v12, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageShiftTable:I

    .line 1120
    const/16 v11, 0xd

    move/from16 v28, v6

    move/from16 v29, v11

    move v6, v0

    goto :goto_187

    .line 1123
    :cond_15e
    aget-object v12, v4, v5

    iget v12, v12, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageShiftTable:I

    if-lez v12, :cond_170

    .line 1124
    aget-object v12, v4, v5

    iget v6, v12, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageShiftTable:I

    .line 1125
    const/16 v11, 0xc

    move/from16 v28, v6

    move/from16 v29, v11

    move v6, v0

    goto :goto_187

    .line 1127
    :cond_170
    aget-object v12, v4, v5

    iget v12, v12, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageTable:I

    if-lez v12, :cond_182

    .line 1128
    aget-object v12, v4, v5

    iget v0, v12, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageTable:I

    .line 1129
    const/16 v11, 0xb

    move/from16 v28, v6

    move/from16 v29, v11

    move v6, v0

    goto :goto_187

    .line 1134
    :cond_182
    move/from16 v28, v6

    move/from16 v29, v11

    move v6, v0

    .end local v0    # "singleShiftId":I
    .end local v11    # "encoding_detail":I
    .local v6, "singleShiftId":I
    .local v28, "lockingShiftId":I
    .local v29, "encoding_detail":I
    :goto_187
    const/4 v0, 0x0

    .line 1135
    .local v0, "smsHeader":[B
    if-le v15, v3, :cond_1a6

    .line 1136
    const-string v11, "insertText create pdu header for concat-message"

    invoke-virtual {v7, v11}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1137
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->getNextConcatRef()I

    move-result v11

    and-int/lit16 v12, v11, 0xff

    add-int/lit8 v13, v5, 0x1

    const/4 v11, -0x1

    move/from16 v30, v14

    .end local v14    # "language":I
    .local v30, "language":I
    move v14, v15

    move/from16 v31, v15

    .end local v15    # "msgCount":I
    .local v31, "msgCount":I
    move v15, v6

    move/from16 v16, v28

    invoke-static/range {v11 .. v16}, Lcom/mediatek/internal/telephony/MtkSmsHeader;->getSubmitPduHeaderWithLang(IIIIII)[B

    move-result-object v0

    move-object v11, v0

    goto :goto_1ab

    .line 1135
    .end local v30    # "language":I
    .end local v31    # "msgCount":I
    .restart local v14    # "language":I
    .restart local v15    # "msgCount":I
    :cond_1a6
    move/from16 v30, v14

    move/from16 v31, v15

    .end local v14    # "language":I
    .end local v15    # "msgCount":I
    .restart local v30    # "language":I
    .restart local v31    # "msgCount":I
    move-object v11, v0

    .line 1141
    .end local v0    # "smsHeader":[B
    .local v11, "smsHeader":[B
    :goto_1ab
    if-eqz v27, :cond_206

    .line 1142
    nop

    .line 1144
    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v20, v12

    check-cast v20, Ljava/lang/String;

    .line 1143
    move-object/from16 v18, v26

    move-object/from16 v19, p3

    move-object/from16 v21, v11

    move-wide/from16 v22, p6

    move/from16 v24, v29

    move/from16 v25, v30

    invoke-static/range {v18 .. v25}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getDeliverPduWithLang(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BJII)Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;

    move-result-object v12

    .line 1146
    .local v12, "pdu":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;
    if-eqz v12, :cond_1fd

    .line 1147
    new-instance v13, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v13}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1148
    .local v13, "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v13

    .line 1149
    :try_start_1ce
    iget-object v14, v7, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v14, v14, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v15, v12, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;->encodedScAddress:[B

    .line 1150
    invoke-static {v15}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v15

    iget-object v3, v12, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;->encodedMessage:[B

    .line 1151
    invoke-static {v3}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v3

    iget-object v0, v7, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;
    :try_end_1e0
    .catchall {:try_start_1ce .. :try_end_1e0} :catchall_1f6

    .line 1152
    move/from16 v32, v1

    const/16 v1, 0x66

    .end local v1    # "encoding":I
    .local v32, "encoding":I
    :try_start_1e4
    invoke-virtual {v0, v1, v13}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 1149
    invoke-interface {v14, v9, v15, v3, v0}, Lcom/android/internal/telephony/CommandsInterface;->writeSmsToSim(ILjava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 1154
    invoke-virtual {v7, v13}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1155
    monitor-exit v13
    :try_end_1ef
    .catchall {:try_start_1e4 .. :try_end_1ef} :catchall_1fb

    .line 1156
    iget-object v0, v13, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v0, Lmediatek/telephony/MtkSimSmsInsertStatus;

    .line 1157
    .end local v2    # "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    .end local v13    # "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    .local v0, "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    nop

    .line 1162
    .end local v12    # "pdu":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;
    move-object v2, v0

    goto :goto_24f

    .line 1155
    .end local v0    # "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    .end local v32    # "encoding":I
    .restart local v1    # "encoding":I
    .restart local v2    # "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    .restart local v12    # "pdu":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;
    .restart local v13    # "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    :catchall_1f6
    move-exception v0

    move/from16 v32, v1

    .end local v1    # "encoding":I
    .restart local v32    # "encoding":I
    :goto_1f9
    :try_start_1f9
    monitor-exit v13
    :try_end_1fa
    .catchall {:try_start_1f9 .. :try_end_1fa} :catchall_1fb

    throw v0

    :catchall_1fb
    move-exception v0

    goto :goto_1f9

    .line 1158
    .end local v13    # "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    .end local v32    # "encoding":I
    .restart local v1    # "encoding":I
    :cond_1fd
    const-string v0, "insertText fail to create deliver pdu"

    invoke-virtual {v7, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1159
    const/4 v0, 0x1

    iput v0, v2, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    .line 1160
    return-object v2

    .line 1163
    .end local v12    # "pdu":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;
    :cond_206
    move/from16 v32, v1

    .line 1165
    .end local v1    # "encoding":I
    .restart local v32    # "encoding":I
    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v20, v0

    check-cast v20, Ljava/lang/String;

    .line 1164
    const/16 v21, 0x0

    const/16 v25, -0x1

    move-object/from16 v18, v26

    move-object/from16 v19, p3

    move-object/from16 v22, v11

    move/from16 v23, v29

    move/from16 v24, v30

    invoke-static/range {v18 .. v25}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getSubmitPduWithLang(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIII)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    move-result-object v1

    .line 1167
    .local v1, "pdu":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    if-eqz v1, :cond_25b

    .line 1168
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    move-object v3, v0

    .line 1169
    .local v3, "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v3

    .line 1170
    :try_start_22b
    iget-object v0, v7, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v12, v1, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;->encodedScAddress:[B

    .line 1171
    invoke-static {v12}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v12

    iget-object v13, v1, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;->encodedMessage:[B

    .line 1172
    invoke-static {v13}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v13

    iget-object v14, v7, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    .line 1173
    const/16 v15, 0x66

    invoke-virtual {v14, v15, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v14

    .line 1170
    invoke-interface {v0, v9, v12, v13, v14}, Lcom/android/internal/telephony/CommandsInterface;->writeSmsToSim(ILjava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 1176
    invoke-virtual {v7, v3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1177
    monitor-exit v3
    :try_end_24a
    .catchall {:try_start_22b .. :try_end_24a} :catchall_258

    .line 1178
    iget-object v0, v3, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v0, Lmediatek/telephony/MtkSimSmsInsertStatus;

    .line 1179
    .end local v2    # "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    .end local v3    # "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    .restart local v0    # "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    move-object v2, v0

    .line 1105
    .end local v0    # "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    .end local v1    # "pdu":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .end local v6    # "singleShiftId":I
    .end local v11    # "smsHeader":[B
    .end local v28    # "lockingShiftId":I
    .end local v29    # "encoding_detail":I
    .end local v30    # "language":I
    .restart local v2    # "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    :goto_24f
    add-int/lit8 v5, v5, 0x1

    move/from16 v15, v31

    move/from16 v1, v32

    const/4 v3, 0x1

    goto/16 :goto_12b

    .line 1177
    .restart local v1    # "pdu":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .restart local v3    # "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    .restart local v6    # "singleShiftId":I
    .restart local v11    # "smsHeader":[B
    .restart local v28    # "lockingShiftId":I
    .restart local v29    # "encoding_detail":I
    .restart local v30    # "language":I
    :catchall_258
    move-exception v0

    :try_start_259
    monitor-exit v3
    :try_end_25a
    .catchall {:try_start_259 .. :try_end_25a} :catchall_258

    throw v0

    .line 1180
    .end local v3    # "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    :cond_25b
    const-string v0, "insertText fail to create submit pdu"

    invoke-virtual {v7, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1181
    const/4 v0, 0x1

    iput v0, v2, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    .line 1182
    return-object v2

    .line 1105
    .end local v6    # "singleShiftId":I
    .end local v11    # "smsHeader":[B
    .end local v28    # "lockingShiftId":I
    .end local v29    # "encoding_detail":I
    .end local v30    # "language":I
    .end local v31    # "msgCount":I
    .end local v32    # "encoding":I
    .local v1, "encoding":I
    .restart local v15    # "msgCount":I
    :cond_264
    move/from16 v32, v1

    move/from16 v31, v15

    .line 1186
    .end local v1    # "encoding":I
    .end local v5    # "i":I
    .end local v15    # "msgCount":I
    .restart local v31    # "msgCount":I
    .restart local v32    # "encoding":I
    const-string v0, "insertText create & insert pdu end"

    invoke-virtual {v7, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1188
    iget v0, v2, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    if-nez v0, :cond_277

    .line 1189
    const-string v0, "insertText all messages inserted"

    invoke-virtual {v7, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    goto :goto_27c

    .line 1191
    :cond_277
    const-string v0, "insertText pdu insert fail"

    invoke-virtual {v7, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1194
    :goto_27c
    return-object v2

    .line 1058
    .end local v2    # "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    .end local v4    # "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .end local v26    # "scAddress":Ljava/lang/String;
    .end local v27    # "isDeliverPdu":Z
    .end local v31    # "msgCount":I
    .end local v32    # "encoding":I
    .restart local v0    # "smsInsertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    .local v1, "isDeliverPdu":Z
    .restart local v15    # "msgCount":I
    .restart local p2    # "scAddress":Ljava/lang/String;
    :cond_27d
    const-string v2, "insertText fail to get SIM mem status"

    invoke-virtual {v7, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1059
    const/4 v2, 0x1

    iput v2, v0, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    .line 1060
    return-object v0
.end method

.method public blacklist isSmsReady()Z
    .registers 4

    .line 706
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.READ_PHONE_STATE"

    const-string v2, "Is Sms Ready"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 709
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->isSmsReady()Z

    move-result v0

    .line 711
    .local v0, "isReady":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSmsReady: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 712
    return v0
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "msg"    # Ljava/lang/String;

    .line 579
    const-string v0, "MtkIccSmsInterfaceManager"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 581
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p1, "msg"    # Ljava/lang/String;

    .line 585
    const-string v0, "MtkIccSmsInterfaceManager"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    return-void
.end method

.method protected blacklist makeSmsRecordData(I[B)[B
    .registers 9
    .param p1, "status"    # I
    .param p2, "pdu"    # [B

    .line 541
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/16 v1, 0xb0

    const/4 v2, 0x1

    if-ne v2, v0, :cond_e

    .line 542
    new-array v0, v1, [B

    .local v0, "data":[B
    goto :goto_12

    .line 544
    .end local v0    # "data":[B
    :cond_e
    const/16 v0, 0xff

    new-array v0, v0, [B

    .line 548
    .restart local v0    # "data":[B
    :goto_12
    and-int/lit8 v3, p1, 0x7

    int-to-byte v3, v3

    const/4 v4, 0x0

    aput-byte v3, v0, v4

    .line 550
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ISIM-makeSmsRecordData: pdu size = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    array-length v5, p2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 551
    array-length v3, p2

    if-ne v3, v1, :cond_44

    .line 552
    const-string v1, "ISIM-makeSmsRecordData: sim pdu"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 554
    :try_start_37
    array-length v1, p2

    sub-int/2addr v1, v2

    invoke-static {p2, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_3c
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_37 .. :try_end_3c} :catch_3d

    goto :goto_43

    .line 555
    :catch_3d
    move-exception v1

    .line 556
    .local v1, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    const-string v3, "ISIM-makeSmsRecordData: out of bounds, sim pdu"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 557
    .end local v1    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    :goto_43
    goto :goto_54

    .line 559
    :cond_44
    const-string v1, "ISIM-makeSmsRecordData: normal pdu"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 561
    :try_start_49
    array-length v1, p2

    invoke-static {p2, v4, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_4d
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_49 .. :try_end_4d} :catch_4e

    .line 564
    goto :goto_54

    .line 562
    :catch_4e
    move-exception v1

    .line 563
    .restart local v1    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    const-string v3, "ISIM-makeSmsRecordData: out of bounds, normal pdu"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 569
    .end local v1    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    :goto_54
    array-length v1, p2

    add-int/2addr v1, v2

    .local v1, "j":I
    :goto_56
    array-length v2, v0

    if-ge v1, v2, :cond_5f

    .line 570
    const/4 v2, -0x1

    aput-byte v2, v0, v1

    .line 569
    add-int/lit8 v1, v1, 0x1

    goto :goto_56

    .line 573
    .end local v1    # "j":I
    :cond_5f
    return-object v0
.end method

.method public blacklist queryCellBroadcastSmsActivation()Z
    .registers 4

    .line 1416
    const-string v0, "queryCellBroadcastSmsActivation"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1417
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.RECEIVE_EMERGENCY_BROADCAST"

    const-string v2, "Query CellBroadcast Activation"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1420
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1421
    .local v0, "queryRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 1422
    :try_start_14
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x6a

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1424
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1425
    .local v2, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    invoke-virtual {v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getGsmBroadcastActivation(Landroid/os/Message;)V

    .line 1427
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1428
    .end local v1    # "response":Landroid/os/Message;
    .end local v2    # "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_14 .. :try_end_29} :catchall_32

    .line 1429
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 1428
    :catchall_32
    move-exception v1

    :try_start_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw v1
.end method

.method public blacklist removeCellBroadcastMsg(II)Z
    .registers 6
    .param p1, "channelId"    # I
    .param p2, "serialId"    # I

    .line 1488
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "removeCellBroadcastMsg("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " , "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1489
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.RECEIVE_EMERGENCY_BROADCAST"

    const-string v2, "Remove CellBroadcast Msg"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1492
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1493
    .local v0, "removeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 1494
    :try_start_35
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x6b

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1497
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1498
    .local v2, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    invoke-virtual {v2, p1, p2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->removeCellBroadcastMsg(IILandroid/os/Message;)V

    .line 1500
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1501
    .end local v1    # "response":Landroid/os/Message;
    .end local v2    # "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_35 .. :try_end_4a} :catchall_53

    .line 1503
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 1501
    :catchall_53
    move-exception v1

    :try_start_54
    monitor-exit v0
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_53

    throw v1
.end method

.method protected blacklist sendDataInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V
    .registers 10
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "destPort"    # I
    .param p5, "data"    # [B
    .param p6, "sentIntent"    # Landroid/app/PendingIntent;
    .param p7, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p8, "isForVvm"    # Z

    .line 449
    const-string v0, "sendDataMessage"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 451
    const-string v0, "send_data"

    invoke-static {p2, v0, p6}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->isValidParameters(Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 452
    return-void

    .line 455
    :cond_e
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 457
    .local v0, "context":Landroid/content/Context;
    invoke-super/range {p0 .. p8}, Lcom/android/internal/telephony/IccSmsInterfaceManager;->sendDataInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    .line 459
    return-void
.end method

.method public blacklist sendDataWithOriginalPort(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V
    .registers 24
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "destPort"    # I
    .param p5, "originalPort"    # I
    .param p6, "data"    # [B
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p9, "checkPermission"    # Z

    .line 619
    move-object v0, p0

    const-string v1, "MtkIccSmsInterfaceManager"

    const-string v2, "Enter IccSmsInterfaceManager.sendDataWithOriginalPort"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 620
    if-eqz p9, :cond_67

    .line 621
    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "android.permission.SEND_SMS"

    const-string v3, "Sending SMS message"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 625
    const-string v1, "SMS"

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_53

    .line 626
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendData: data=\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {p6 .. p6}, Lcom/android/internal/telephony/HexDump;->toHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\' sentIntent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v11, p7

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " deliveryIntent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v12, p8

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    goto :goto_57

    .line 625
    :cond_53
    move-object/from16 v11, p7

    move-object/from16 v12, p8

    .line 629
    :goto_57
    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v2, 0x14

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    move-object v13, p1

    invoke-virtual {v1, v2, v3, p1}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_6c

    .line 631
    return-void

    .line 620
    :cond_67
    move-object v13, p1

    move-object/from16 v11, p7

    move-object/from16 v12, p8

    .line 634
    :cond_6c
    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    move-object v2, v1

    check-cast v2, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;

    move-object v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    invoke-virtual/range {v2 .. v10}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V

    .line 636
    return-void
.end method

.method public blacklist sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZJ)V
    .registers 14
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "callingAttributionTag"    # Ljava/lang/String;
    .param p3, "destAddr"    # Ljava/lang/String;
    .param p4, "scAddr"    # Ljava/lang/String;
    .param p8, "persistMessageForNonDefaultSmsApp"    # Z
    .param p9, "messageId"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;ZJ)V"
        }
    .end annotation

    .line 668
    .local p5, "parts":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p6, "sentIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    .local p7, "deliveryIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.SEND_SMS"

    const-string v2, "Sending SMS message"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 674
    const-string v0, "sendMultipartTextMessage"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 676
    invoke-static {p3, p5, p6}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->isValidParameters(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 677
    return-void

    .line 680
    :cond_19
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 681
    .local v0, "context":Landroid/content/Context;
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->exitECBMIfNeeded(Ljava/lang/String;)V

    .line 682
    invoke-super/range {p0 .. p10}, Lcom/android/internal/telephony/IccSmsInterfaceManager;->sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZJ)V

    .line 685
    return-void
.end method

.method public blacklist sendMultipartTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/util/List;Ljava/util/List;Z)V
    .registers 21
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p5, "encodingType"    # I
    .param p8, "persistMessageForNonDefaultSmsApp"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;Z)V"
        }
    .end annotation

    .line 777
    .local p4, "parts":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p6, "sentIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    .local p7, "deliveryIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v8, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move/from16 v7, p8

    move/from16 v11, p5

    invoke-virtual/range {v0 .. v11}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sendMultipartTextWithOptions(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZIZII)V

    .line 781
    return-void
.end method

.method public blacklist sendMultipartTextWithExtraParams(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;Ljava/util/List;Ljava/util/List;Z)V
    .registers 32
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p5, "extraParams"    # Landroid/os/Bundle;
    .param p8, "persistMessageForNonDefaultSmsApp"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/Bundle;",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;Z)V"
        }
    .end annotation

    .line 842
    .local p4, "parts":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p6, "sentIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    .local p7, "deliveryIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    move-object/from16 v14, p0

    move-object/from16 v15, p6

    move-object/from16 v12, p7

    iget-object v0, v14, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.SEND_SMS"

    const-string v2, "Sending SMS message"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 846
    iget-object v0, v14, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v1, 0x14

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    move-object/from16 v13, p1

    invoke-virtual {v0, v1, v2, v13}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_24

    .line 848
    return-void

    .line 851
    :cond_24
    move-object/from16 v0, p2

    invoke-direct {v14, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->filterDestAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 852
    .end local p2    # "destAddr":Ljava/lang/String;
    .local v16, "destAddr":Ljava/lang/String;
    const-string v0, "validity_period"

    const/4 v1, -0x1

    move-object/from16 v11, p5

    invoke-virtual {v11, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v17

    .line 854
    .local v17, "validityPeriod":I
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_106

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    if-ge v0, v1, :cond_106

    invoke-static {}, Landroid/telephony/SmsMessage;->hasEmsSupport()Z

    move-result v0

    if-nez v0, :cond_106

    .line 855
    const/4 v0, 0x0

    move v10, v0

    .local v10, "i":I
    :goto_4a
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_105

    .line 858
    move-object/from16 v9, p4

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 859
    .local v0, "singlePart":Ljava/lang/String;
    invoke-static {}, Landroid/telephony/SmsMessage;->shouldAppendPageNumberAsPrefix()Z

    move-result v1

    const/16 v2, 0x2f

    const/16 v3, 0x20

    if-eqz v1, :cond_8c

    .line 860
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v4, v10, 0x1

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v18, v0

    goto :goto_b5

    .line 862
    :cond_8c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v3, v10, 0x1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 863
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 862
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v18, v0

    .line 866
    .end local v0    # "singlePart":Ljava/lang/String;
    .local v18, "singlePart":Ljava/lang/String;
    :goto_b5
    const/4 v0, 0x0

    .line 867
    .local v0, "singleSentIntent":Landroid/app/PendingIntent;
    if-eqz v15, :cond_c8

    invoke-interface/range {p6 .. p6}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v10, :cond_c8

    .line 868
    invoke-interface {v15, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Landroid/app/PendingIntent;

    move-object/from16 v19, v0

    goto :goto_ca

    .line 871
    :cond_c8
    move-object/from16 v19, v0

    .end local v0    # "singleSentIntent":Landroid/app/PendingIntent;
    .local v19, "singleSentIntent":Landroid/app/PendingIntent;
    :goto_ca
    const/4 v0, 0x0

    .line 872
    .local v0, "singleDeliveryIntent":Landroid/app/PendingIntent;
    if-eqz v12, :cond_dd

    invoke-interface/range {p7 .. p7}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v10, :cond_dd

    .line 873
    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Landroid/app/PendingIntent;

    move-object/from16 v20, v0

    goto :goto_df

    .line 877
    :cond_dd
    move-object/from16 v20, v0

    .end local v0    # "singleDeliveryIntent":Landroid/app/PendingIntent;
    .local v20, "singleDeliveryIntent":Landroid/app/PendingIntent;
    :goto_df
    const/16 v21, -0x1

    const/16 v22, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, v16

    move-object/from16 v4, p3

    move-object/from16 v5, v18

    move-object/from16 v6, v19

    move-object/from16 v7, v20

    move/from16 v8, p8

    move/from16 v9, v21

    move/from16 v21, v10

    .end local v10    # "i":I
    .local v21, "i":I
    move/from16 v10, v22

    move/from16 v11, v17

    invoke-virtual/range {v0 .. v11}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sendTextWithOptions(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;ZIZI)V

    .line 855
    .end local v18    # "singlePart":Ljava/lang/String;
    .end local v19    # "singleSentIntent":Landroid/app/PendingIntent;
    .end local v20    # "singleDeliveryIntent":Landroid/app/PendingIntent;
    add-int/lit8 v10, v21, 0x1

    move-object/from16 v11, p5

    .end local v21    # "i":I
    .restart local v10    # "i":I
    goto/16 :goto_4a

    .line 882
    .end local v10    # "i":I
    :cond_105
    return-void

    .line 885
    :cond_106
    const/4 v10, 0x0

    const-wide/16 v18, 0x0

    const/4 v2, 0x0

    const/4 v9, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, v16

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v11, v17

    move-wide/from16 v12, v18

    invoke-virtual/range {v0 .. v13}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sendMultipartTextWithOptions(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZIZIJ)V

    .line 889
    return-void
.end method

.method public blacklist sendMultipartTextWithOptions(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZIZII)V
    .registers 34
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p7, "persistMessageForNonDefaultSmsApp"    # Z
    .param p8, "priority"    # I
    .param p9, "expectMore"    # Z
    .param p10, "validityPeriod"    # I
    .param p11, "encodingType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/List<",
            "Landroid/app/PendingIntent;",
            ">;ZIZII)V"
        }
    .end annotation

    .line 1743
    .local p4, "parts":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p5, "sentIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    .local p6, "deliveryIntents":Ljava/util/List;, "Ljava/util/List<Landroid/app/PendingIntent;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "android.permission.SEND_SMS"

    const-string v6, "Sending SMS message"

    invoke-virtual {v4, v5, v6}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1747
    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v5, 0x14

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    move-object/from16 v15, p1

    invoke-virtual {v4, v5, v6, v15}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_26

    .line 1749
    return-void

    .line 1752
    :cond_26
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->exitECBMIfNeeded(Ljava/lang/String;)V

    .line 1754
    move-object/from16 v4, p2

    invoke-direct {v0, v4}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->filterDestAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1756
    .end local p2    # "destAddr":Ljava/lang/String;
    .local v4, "destAddr":Ljava/lang/String;
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_f5

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0xa

    if-ge v5, v6, :cond_f5

    invoke-static {}, Landroid/telephony/SmsMessage;->hasEmsSupport()Z

    move-result v5

    if-nez v5, :cond_f5

    .line 1757
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_45
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_f4

    .line 1760
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1761
    .local v6, "singlePart":Ljava/lang/String;
    invoke-static {}, Landroid/telephony/SmsMessage;->shouldAppendPageNumberAsPrefix()Z

    move-result v7

    const/16 v8, 0x2f

    const/16 v9, 0x20

    if-eqz v7, :cond_83

    .line 1762
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v10, v5, 0x1

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_aa

    .line 1764
    :cond_83
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v9, v5, 0x1

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 1765
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1764
    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1768
    :goto_aa
    const/4 v7, 0x0

    .line 1769
    .local v7, "singleSentIntent":Landroid/app/PendingIntent;
    if-eqz v2, :cond_bd

    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v8

    if-le v8, v5, :cond_bd

    .line 1770
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v7, v8

    check-cast v7, Landroid/app/PendingIntent;

    move-object/from16 v20, v7

    goto :goto_bf

    .line 1773
    :cond_bd
    move-object/from16 v20, v7

    .end local v7    # "singleSentIntent":Landroid/app/PendingIntent;
    .local v20, "singleSentIntent":Landroid/app/PendingIntent;
    :goto_bf
    const/4 v7, 0x0

    .line 1774
    .local v7, "singleDeliveryIntent":Landroid/app/PendingIntent;
    if-eqz v3, :cond_d2

    invoke-interface/range {p6 .. p6}, Ljava/util/List;->size()I

    move-result v8

    if-le v8, v5, :cond_d2

    .line 1775
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v7, v8

    check-cast v7, Landroid/app/PendingIntent;

    move-object/from16 v21, v7

    goto :goto_d4

    .line 1778
    :cond_d2
    move-object/from16 v21, v7

    .end local v7    # "singleDeliveryIntent":Landroid/app/PendingIntent;
    .local v21, "singleDeliveryIntent":Landroid/app/PendingIntent;
    :goto_d4
    iget-object v7, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    check-cast v7, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;

    const/4 v14, 0x0

    move-object v8, v4

    move-object/from16 v9, p3

    move-object v10, v6

    move/from16 v11, p11

    move-object/from16 v12, v20

    move-object/from16 v13, v21

    move-object/from16 v15, p1

    move/from16 v16, p7

    move/from16 v17, p8

    move/from16 v18, p9

    move/from16 v19, p10

    invoke-virtual/range {v7 .. v19}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->sendTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZI)V

    .line 1757
    .end local v6    # "singlePart":Ljava/lang/String;
    .end local v20    # "singleSentIntent":Landroid/app/PendingIntent;
    .end local v21    # "singleDeliveryIntent":Landroid/app/PendingIntent;
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_45

    .line 1783
    .end local v5    # "i":I
    :cond_f4
    return-void

    .line 1786
    :cond_f5
    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    move-object v7, v5

    check-cast v7, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;

    move-object v10, v1

    check-cast v10, Ljava/util/ArrayList;

    move-object v12, v2

    check-cast v12, Ljava/util/ArrayList;

    move-object v13, v3

    check-cast v13, Ljava/util/ArrayList;

    const/4 v14, 0x0

    move-object v8, v4

    move-object/from16 v9, p3

    move/from16 v11, p11

    move-object/from16 v15, p1

    move/from16 v16, p7

    move/from16 v17, p8

    move/from16 v18, p9

    move/from16 v19, p10

    invoke-virtual/range {v7 .. v19}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->sendMultipartTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ILjava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI)V

    .line 1791
    return-void
.end method

.method protected blacklist sendTextInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;ZIZIZJZ)V
    .registers 16
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "text"    # Ljava/lang/String;
    .param p5, "sentIntent"    # Landroid/app/PendingIntent;
    .param p6, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p7, "persistMessageForNonDefaultSmsApp"    # Z
    .param p8, "priority"    # I
    .param p9, "expectMore"    # Z
    .param p10, "validityPeriod"    # I
    .param p11, "isForVvm"    # Z
    .param p12, "messageId"    # J
    .param p14, "skipShortCodeCheck"    # Z

    .line 407
    const-string v0, "sendTextMessage"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 409
    invoke-static {p2, p4, p5}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->isValidParameters(Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 410
    return-void

    .line 413
    :cond_c
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 414
    .local v0, "context":Landroid/content/Context;
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->exitECBMIfNeeded(Ljava/lang/String;)V

    .line 415
    invoke-super/range {p0 .. p14}, Lcom/android/internal/telephony/IccSmsInterfaceManager;->sendTextInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;ZIZIZJZ)V

    .line 418
    return-void
.end method

.method public blacklist sendTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V
    .registers 21
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "text"    # Ljava/lang/String;
    .param p5, "encodingType"    # I
    .param p6, "sentIntent"    # Landroid/app/PendingIntent;
    .param p7, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p8, "persistMessageForNonDefaultSmsApp"    # Z

    .line 744
    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v8, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move/from16 v7, p8

    move/from16 v11, p5

    invoke-virtual/range {v0 .. v11}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sendTextWithOptions(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;ZIZII)V

    .line 747
    return-void
.end method

.method public blacklist sendTextWithExtraParams(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V
    .registers 29
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "text"    # Ljava/lang/String;
    .param p5, "extraParams"    # Landroid/os/Bundle;
    .param p6, "sentIntent"    # Landroid/app/PendingIntent;
    .param p7, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p8, "persistMessageForNonDefaultSmsApp"    # Z

    .line 803
    move-object/from16 v15, p0

    iget-object v0, v15, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.SEND_SMS"

    const-string v2, "Sending SMS message"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    iget-object v0, v15, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v1, 0x14

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    move-object/from16 v14, p1

    invoke-virtual {v0, v1, v2, v14}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_20

    .line 809
    return-void

    .line 812
    :cond_20
    const-string v0, "validity_period"

    const/4 v1, -0x1

    move-object/from16 v12, p5

    invoke-virtual {v12, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v16

    .line 813
    .local v16, "validityPeriod":I
    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move/from16 v7, p8

    move/from16 v10, v16

    move-wide/from16 v12, v17

    move/from16 v14, v19

    invoke-virtual/range {v0 .. v14}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->sendTextInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;ZIZIZJZ)V

    .line 816
    return-void
.end method

.method public blacklist sendTextWithOptions(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;ZIZII)V
    .registers 29
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "text"    # Ljava/lang/String;
    .param p5, "sentIntent"    # Landroid/app/PendingIntent;
    .param p6, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p7, "persistMessageForNonDefaultSmsApp"    # Z
    .param p8, "priority"    # I
    .param p9, "expectMore"    # Z
    .param p10, "validityPeriod"    # I
    .param p11, "encodingType"    # I

    .line 1677
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "android.permission.SEND_SMS"

    const-string v3, "Sending SMS message"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1681
    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v2, 0x14

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    move-object/from16 v15, p1

    invoke-virtual {v1, v2, v3, v15}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_20

    .line 1683
    return-void

    .line 1686
    :cond_20
    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    move-object v4, v1

    check-cast v4, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;

    const/4 v11, 0x0

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move/from16 v8, p11

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    move-object/from16 v12, p1

    move/from16 v13, p7

    move/from16 v14, p8

    move/from16 v15, p9

    move/from16 v16, p10

    invoke-virtual/range {v4 .. v16}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->sendTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZI)V

    .line 1690
    return-void
.end method

.method protected blacklist setCellBroadcastActivation(Z)Z
    .registers 6
    .param p1, "activate"    # Z

    .line 1607
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Calling proprietary setCellBroadcastActivation("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1609
    move v0, p1

    .line 1613
    .local v0, "newActivationState":I
    iget v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mCurrentCellBroadcastActivation:I

    if-eq v1, v0, :cond_26

    .line 1614
    invoke-super {p0, p1}, Lcom/android/internal/telephony/IccSmsInterfaceManager;->setCellBroadcastActivation(Z)Z

    move-result v1

    .local v1, "success":Z
    goto :goto_27

    .line 1616
    .end local v1    # "success":Z
    :cond_26
    const/4 v1, 0x1

    .line 1619
    .restart local v1    # "success":Z
    :goto_27
    if-eqz v1, :cond_47

    iget v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mCurrentCellBroadcastActivation:I

    if-eq v2, v0, :cond_47

    .line 1620
    iput v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mCurrentCellBroadcastActivation:I

    .line 1621
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mCurrentCellBroadcastActivation change to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mCurrentCellBroadcastActivation:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1624
    :cond_47
    return v1
.end method

.method public blacklist setCellBroadcastLangs(Ljava/lang/String;)Z
    .registers 5
    .param p1, "lang"    # Ljava/lang/String;

    .line 1451
    const-string v0, "setCellBroadcastLangs"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1452
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.RECEIVE_EMERGENCY_BROADCAST"

    const-string v2, "Set CellBroadcast Langs"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1455
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1456
    .local v0, "setCBLRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 1457
    :try_start_14
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x6d

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1460
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1461
    .local v2, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    invoke-virtual {v2, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->setGsmBroadcastLangs(Ljava/lang/String;Landroid/os/Message;)V

    .line 1463
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1464
    .end local v1    # "response":Landroid/os/Message;
    .end local v2    # "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_14 .. :try_end_29} :catchall_32

    .line 1466
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 1464
    :catchall_32
    move-exception v1

    :try_start_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw v1
.end method

.method public blacklist setEtwsConfig(I)Z
    .registers 5
    .param p1, "mode"    # I

    .line 1507
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Calling setEtwsConfig("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1508
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.RECEIVE_EMERGENCY_BROADCAST"

    const-string v2, "Set Etws Config"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1511
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1512
    .local v0, "etwsRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 1513
    :try_start_2b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x6f

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1516
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1517
    .local v2, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    invoke-virtual {v2, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->setEtws(ILandroid/os/Message;)V

    .line 1519
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1520
    .end local v1    # "response":Landroid/os/Message;
    .end local v2    # "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_2b .. :try_end_40} :catchall_49

    .line 1522
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 1520
    :catchall_49
    move-exception v1

    :try_start_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_49

    throw v1
.end method

.method public blacklist setScAddress(Ljava/lang/String;)Z
    .registers 5
    .param p1, "address"    # Ljava/lang/String;

    .line 1581
    const-string v0, "setScAddressUsingSubId"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1582
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.MODIFY_PHONE_STATE"

    const-string v2, "set Sc Address"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1585
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 1586
    .local v0, "setScRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 1587
    :try_start_14
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x72

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1590
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2, p1, v1}, Lcom/android/internal/telephony/Phone;->setSmscAddress(Ljava/lang/String;Landroid/os/Message;)V

    .line 1592
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1593
    .end local v1    # "response":Landroid/os/Message;
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_14 .. :try_end_25} :catchall_4c

    .line 1594
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setScAddressUsingSubId result "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1596
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 1593
    :catchall_4c
    move-exception v1

    :try_start_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    throw v1
.end method

.method public blacklist setSmsMemoryStatus(Z)V
    .registers 5
    .param p1, "status"    # Z

    .line 694
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSmsMemoryStatus: set storage status -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 695
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.MODIFY_PHONE_STATE"

    const-string v2, "Set Sms Memory Status"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 697
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->setSmsMemoryStatus(Z)V

    .line 698
    return-void
.end method

.method public blacklist setSmsParameters(Ljava/lang/String;Lmediatek/telephony/MtkSmsParameters;)Z
    .registers 6
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "params"    # Lmediatek/telephony/MtkSmsParameters;

    .line 981
    const-string v0, "setSmsParameters"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 982
    const-string v0, "Set SMS parametner on SIM"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->enforceReceiveAndSend(Ljava/lang/String;)V

    .line 983
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v1, 0x16

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v0, v1, v2, p1}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1a

    .line 985
    const/4 v0, 0x0

    return v0

    .line 987
    :cond_1a
    new-instance v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    .line 988
    .local v0, "setParamRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v0

    .line 989
    :try_start_20
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x68

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 991
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 992
    .local v2, "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    invoke-virtual {v2, p2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->setSmsParameters(Lmediatek/telephony/MtkSmsParameters;Landroid/os/Message;)V

    .line 994
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 995
    .end local v1    # "response":Landroid/os/Message;
    .end local v2    # "ci":Lcom/mediatek/internal/telephony/MtkRIL;
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_20 .. :try_end_35} :catchall_3e

    .line 996
    iget-object v1, v0, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1

    .line 995
    :catchall_3e
    move-exception v1

    :try_start_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    throw v1
.end method

.method protected blacklist writeTextMessageToRuim(Ljava/lang/String;Ljava/util/List;IJ)Lmediatek/telephony/MtkSimSmsInsertStatus;
    .registers 14
    .param p1, "address"    # Ljava/lang/String;
    .param p3, "status"    # I
    .param p4, "timestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IJ)",
            "Lmediatek/telephony/MtkSimSmsInsertStatus;"
        }
    .end annotation

    .line 1285
    .local p2, "text":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Lmediatek/telephony/MtkSimSmsInsertStatus;

    const-string v1, ""

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lmediatek/telephony/MtkSimSmsInsertStatus;-><init>(ILjava/lang/String;)V

    .line 1287
    .local v0, "insertRet":Lmediatek/telephony/MtkSimSmsInsertStatus;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_57

    .line 1288
    iget v3, v0, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1a

    .line 1289
    const-string v2, "[copyText Exception happened when copy message"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1290
    return-object v0

    .line 1293
    :cond_1a
    nop

    .line 1295
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1294
    invoke-static {p1, v3, p4, p5}, Lcom/mediatek/internal/telephony/cdma/MtkSmsMessage;->createEfPdu(Ljava/lang/String;Ljava/lang/String;J)Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;

    move-result-object v3

    .line 1297
    .local v3, "pdu":Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;
    if-eqz v3, :cond_4f

    .line 1298
    new-instance v4, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;

    invoke-direct {v4}, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;-><init>()V

    move-object v5, v4

    .line 1299
    .local v5, "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    monitor-enter v5

    .line 1300
    :try_start_2e
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mMtkHandler:Landroid/os/Handler;

    const/16 v6, 0x66

    invoke-virtual {v4, v6, v5}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 1302
    .local v4, "response":Landroid/os/Message;
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v6, v6, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v7, v3, Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;->encodedMessage:[B

    invoke-interface {v6, p3, v7, v4}, Lcom/android/internal/telephony/CommandsInterface;->writeSmsToRuim(I[BLandroid/os/Message;)V

    .line 1304
    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;)V

    .line 1305
    .end local v4    # "response":Landroid/os/Message;
    monitor-exit v5
    :try_end_43
    .catchall {:try_start_2e .. :try_end_43} :catchall_4c

    .line 1306
    iget-object v4, v5, Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;->mResult:Ljava/lang/Object;

    move-object v0, v4

    check-cast v0, Lmediatek/telephony/MtkSimSmsInsertStatus;

    .line 1307
    .end local v5    # "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    nop

    .line 1287
    .end local v3    # "pdu":Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 1305
    .restart local v3    # "pdu":Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;
    .restart local v5    # "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    :catchall_4c
    move-exception v2

    :try_start_4d
    monitor-exit v5
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    throw v2

    .line 1308
    .end local v5    # "writeRequest":Lcom/android/internal/telephony/IccSmsInterfaceManager$Request;
    :cond_4f
    const-string v2, "writeTextMessageToRuim: pdu == null"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1309
    iput v4, v0, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    .line 1310
    return-object v0

    .line 1314
    .end local v1    # "i":I
    .end local v3    # "pdu":Lcom/android/internal/telephony/cdma/SmsMessage$SubmitPdu;
    :cond_57
    const-string v1, "writeTextMessageToRuim: done"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkIccSmsInterfaceManager;->log(Ljava/lang/String;)V

    .line 1315
    iput v2, v0, Lmediatek/telephony/MtkSimSmsInsertStatus;->insertStatus:I

    .line 1316
    return-object v0
.end method
