.class public Lcom/android/internal/telephony/WapPushOverSms;
.super Ljava/lang/Object;
.source "WapPushOverSms.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;
    }
.end annotation


# instance fields
.field protected final greylist-max-r mContext:Landroid/content/Context;
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation
.end field

.field protected blacklist mPowerWhitelistManager:Landroid/os/PowerWhitelistManager;

.field protected volatile greylist-max-r mWapPushManager:Lcom/android/internal/telephony/IWapPushManager;
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation
.end field

.field protected blacklist mWapPushManagerPackage:Ljava/lang/String;


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 3

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    iput-object p1, p0, Lcom/android/internal/telephony/WapPushOverSms;->mContext:Landroid/content/Context;

    .line 137
    const-class v0, Landroid/os/PowerWhitelistManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerWhitelistManager;

    iput-object v0, p0, Lcom/android/internal/telephony/WapPushOverSms;->mPowerWhitelistManager:Landroid/os/PowerWhitelistManager;

    .line 139
    const-string v0, "user"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 141
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/WapPushOverSms;->bindWapPushManagerService(Landroid/content/Context;)V

    return-void
.end method

.method private blacklist bindWapPushManagerService(Landroid/content/Context;)V
    .registers 5

    .line 83
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/internal/telephony/IWapPushManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 84
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/android/internal/telephony/WapPushOverSms;->resolveSystemService(Landroid/content/pm/PackageManager;Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v1

    .line 85
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    if-eqz v1, :cond_2c

    const/4 v2, 0x1

    .line 86
    invoke-virtual {p1, v0, p0, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p1

    if-nez p1, :cond_20

    goto :goto_2c

    .line 89
    :cond_20
    monitor-enter p0

    .line 90
    :try_start_21
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/WapPushOverSms;->mWapPushManagerPackage:Ljava/lang/String;

    .line 91
    monitor-exit p0

    goto :goto_33

    :catchall_29
    move-exception p1

    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_29

    throw p1

    .line 87
    :cond_2c
    :goto_2c
    const-string p0, "WAP PUSH"

    const-string p1, "bindService() for wappush manager failed"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_33
    return-void
.end method

.method public static blacklist getAppOpsStringPermissionForIntent(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 477
    const-string v0, "application/vnd.wap.mms-message"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 478
    const-string p0, "android:receive_mms"

    goto :goto_d

    .line 480
    :cond_b
    const-string p0, "android:receive_wap_push"

    :goto_d
    return-object p0
.end method

.method public static blacklist getPermissionForType(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 462
    const-string v0, "application/vnd.wap.mms-message"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 463
    const-string p0, "android.permission.RECEIVE_MMS"

    goto :goto_d

    .line 465
    :cond_b
    const-string p0, "android.permission.RECEIVE_WAP_PUSH"

    :goto_d
    return-object p0
.end method

.method private static blacklist resolveSystemService(Landroid/content/pm/PackageManager;Landroid/content/Intent;)Landroid/content/ComponentName;
    .registers 7
    .param p0    # Landroid/content/pm/PackageManager;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    const/high16 v0, 0x100000

    .line 104
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_a

    return-object v0

    :cond_a
    const/4 v1, 0x0

    .line 110
    :goto_b
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_51

    .line 111
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 112
    new-instance v3, Landroid/content/ComponentName;

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v4, v2, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v4, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v3, v4, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_2a

    add-int/lit8 v1, v1, 0x1

    move-object v0, v3

    goto :goto_b

    .line 115
    :cond_2a
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Multiple system services handle "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_51
    return-object v0
.end method

.method protected static blacklist shouldParseContentDisposition(I)Z
    .registers 3

    .line 455
    invoke-static {p0}, Landroid/telephony/SmsManager;->getSmsManagerForSubscriptionId(I)Landroid/telephony/SmsManager;

    move-result-object p0

    .line 456
    invoke-virtual {p0}, Landroid/telephony/SmsManager;->getCarrierConfigValues()Landroid/os/Bundle;

    move-result-object p0

    const-string v0, "supportMmsContentDisposition"

    const/4 v1, 0x1

    .line 457
    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method


# virtual methods
.method protected blacklist decodeWapPdu([BLcom/android/internal/telephony/InboundSmsHandler;)Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;
    .registers 25

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 166
    const-string v2, "WAP PUSH"

    new-instance v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;

    invoke-direct {v3, v1}, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;-><init>(Lcom/android/internal/telephony/WapPushOverSms;)V

    const/4 v4, 0x0

    const/4 v5, 0x2

    .line 171
    :try_start_d
    aget-byte v6, v0, v4

    and-int/lit16 v6, v6, 0xff

    const/4 v7, 0x1

    .line 172
    aget-byte v8, v0, v7

    and-int/lit16 v8, v8, 0xff

    .line 175
    invoke-virtual/range {p2 .. p2}, Lcom/android/internal/telephony/InboundSmsHandler;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v9

    const/4 v10, -0x1

    const/4 v11, 0x6

    if-eq v8, v11, :cond_4e

    const/4 v12, 0x7

    if-eq v8, v12, :cond_4e

    .line 179
    iget-object v6, v1, Lcom/android/internal/telephony/WapPushOverSms;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x10e0136

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v6

    if-eq v6, v10, :cond_4b

    add-int/lit8 v8, v6, 0x1

    .line 182
    aget-byte v13, v0, v6

    and-int/lit16 v13, v13, 0xff

    add-int/2addr v6, v5

    .line 183
    aget-byte v8, v0, v8

    and-int/lit16 v8, v8, 0xff

    if-eq v8, v11, :cond_50

    if-eq v8, v12, :cond_50

    .line 192
    iput v7, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->statusCode:I

    return-object v3

    :catch_46
    move-exception v0

    move-object/from16 v19, v2

    goto/16 :goto_171

    .line 197
    :cond_4b
    iput v7, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->statusCode:I

    return-object v3

    :cond_4e
    move v13, v6

    move v6, v5

    .line 202
    :cond_50
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v11

    const-class v12, Lcom/android/internal/telephony/WspTypeDecoder;

    invoke-virtual {v12}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v11

    .line 203
    invoke-virtual {v11, v0}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeWspTypeDecoder([B)Lcom/android/internal/telephony/WspTypeDecoder;

    move-result-object v11

    .line 211
    invoke-virtual {v11, v6}, Lcom/android/internal/telephony/WspTypeDecoder;->decodeUintvarInteger(I)Z

    move-result v12

    if-nez v12, :cond_6b

    .line 213
    iput v5, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->statusCode:I

    return-object v3

    .line 216
    :cond_6b
    invoke-virtual {v11}, Lcom/android/internal/telephony/WspTypeDecoder;->getValue32()J

    move-result-wide v14

    long-to-int v12, v14

    .line 217
    invoke-virtual {v11}, Lcom/android/internal/telephony/WspTypeDecoder;->getDecodedDataLength()I

    move-result v14

    add-int/2addr v6, v14

    .line 233
    invoke-virtual {v11, v6}, Lcom/android/internal/telephony/WspTypeDecoder;->decodeContentType(I)Z

    move-result v14

    if-nez v14, :cond_7e

    .line 235
    iput v5, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->statusCode:I

    return-object v3

    .line 239
    :cond_7e
    invoke-virtual {v11}, Lcom/android/internal/telephony/WspTypeDecoder;->getValueString()Ljava/lang/String;

    move-result-object v14

    .line 240
    invoke-virtual {v11}, Lcom/android/internal/telephony/WspTypeDecoder;->getValue32()J

    move-result-wide v15

    .line 241
    invoke-virtual {v11}, Lcom/android/internal/telephony/WspTypeDecoder;->getDecodedDataLength()I

    move-result v17

    add-int v5, v6, v17

    .line 243
    new-array v10, v12, [B

    .line 244
    invoke-static {v0, v6, v10, v4, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    if-eqz v14, :cond_9f

    .line 248
    const-string v7, "application/vnd.wap.coc"

    invoke-virtual {v14, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9f

    move-object/from16 v18, v10

    move-object v10, v0

    goto :goto_a9

    :cond_9f
    add-int/2addr v6, v12

    .line 252
    array-length v7, v0

    sub-int/2addr v7, v6

    move-object/from16 v18, v10

    new-array v10, v7, [B

    .line 253
    invoke-static {v0, v6, v10, v4, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 256
    :goto_a9
    invoke-static {v9}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v0

    .line 257
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v4

    if-nez v4, :cond_b7

    .line 258
    invoke-static {}, Landroid/telephony/SmsManager;->getDefaultSmsSubscriptionId()I

    move-result v0
    :try_end_b7
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_d .. :try_end_b7} :catch_46

    :cond_b7
    move v4, v0

    .line 265
    :try_start_b8
    new-instance v0, Lcom/google/android/mms/pdu/PduParser;

    invoke-static {v4}, Lcom/android/internal/telephony/WapPushOverSms;->shouldParseContentDisposition(I)Z

    move-result v7

    invoke-direct {v0, v10, v7}, Lcom/google/android/mms/pdu/PduParser;-><init>([BZ)V

    invoke-virtual {v0}, Lcom/google/android/mms/pdu/PduParser;->parse()Lcom/google/android/mms/pdu/GenericPdu;

    move-result-object v0
    :try_end_c5
    .catch Ljava/lang/Exception; {:try_start_b8 .. :try_end_c5} :catch_c6

    goto :goto_e0

    :catch_c6
    move-exception v0

    .line 267
    :try_start_c7
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to parse PDU: "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_e0
    if-eqz v0, :cond_11f

    .line 270
    invoke-virtual {v0}, Lcom/google/android/mms/pdu/GenericPdu;->getMessageType()I

    move-result v6

    const/16 v7, 0x82

    if-ne v6, v7, :cond_11f

    .line 271
    move-object v6, v0

    check-cast v6, Lcom/google/android/mms/pdu/NotificationInd;

    .line 275
    invoke-virtual {v6}, Lcom/google/android/mms/pdu/NotificationInd;->getContentLocation()[B

    move-result-object v7
    :try_end_f1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_c7 .. :try_end_f1} :catch_46

    move-object/from16 v19, v2

    .line 276
    :try_start_f3
    invoke-virtual {v6}, Lcom/google/android/mms/pdu/NotificationInd;->getTransactionId()[B

    move-result-object v2

    move/from16 v21, v8

    move/from16 v20, v9

    .line 277
    invoke-virtual {v6}, Lcom/google/android/mms/pdu/NotificationInd;->getMessageSize()J

    move-result-wide v8

    .line 274
    invoke-static {v7, v2, v8, v9}, Lcom/android/internal/telephony/WapPushCache;->putWapMessageSize([B[BJ)V

    .line 279
    invoke-virtual {v6}, Lcom/google/android/mms/pdu/NotificationInd;->getFrom()Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v2

    if-eqz v2, :cond_125

    iget-object v1, v1, Lcom/android/internal/telephony/WapPushOverSms;->mContext:Landroid/content/Context;

    .line 280
    invoke-virtual {v6}, Lcom/google/android/mms/pdu/NotificationInd;->getFrom()Lcom/google/android/mms/pdu/EncodedStringValue;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/mms/pdu/EncodedStringValue;->getString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    invoke-static {v1, v2, v6}, Lcom/android/internal/telephony/BlockChecker;->isBlocked(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Z

    move-result v1

    if-eqz v1, :cond_125

    const/4 v1, 0x1

    .line 281
    iput v1, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->statusCode:I

    return-object v3

    :catch_11d
    move-exception v0

    goto :goto_171

    :cond_11f
    move-object/from16 v19, v2

    move/from16 v21, v8

    move/from16 v20, v9

    :cond_125
    add-int/2addr v12, v5

    const/4 v1, 0x1

    sub-int/2addr v12, v1

    .line 292
    invoke-virtual {v11, v5, v12}, Lcom/android/internal/telephony/WspTypeDecoder;->seekXWapApplicationId(II)Z

    move-result v1

    if-eqz v1, :cond_151

    .line 293
    invoke-virtual {v11}, Lcom/android/internal/telephony/WspTypeDecoder;->getValue32()J

    move-result-wide v1

    long-to-int v1, v1

    .line 294
    invoke-virtual {v11, v1}, Lcom/android/internal/telephony/WspTypeDecoder;->decodeXWapApplicationId(I)Z

    .line 295
    invoke-virtual {v11}, Lcom/android/internal/telephony/WspTypeDecoder;->getValueString()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_145

    .line 297
    invoke-virtual {v11}, Lcom/android/internal/telephony/WspTypeDecoder;->getValue32()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 299
    :cond_145
    iput-object v1, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->wapAppId:Ljava/lang/String;

    if-nez v14, :cond_14e

    .line 301
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_14f

    :cond_14e
    move-object v1, v14

    .line 302
    :goto_14f
    iput-object v1, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->contentType:Ljava/lang/String;

    .line 306
    :cond_151
    iput v4, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->subId:I

    move/from16 v1, v20

    .line 307
    iput v1, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->phoneId:I

    .line 308
    iput-object v0, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->parsedPdu:Lcom/google/android/mms/pdu/GenericPdu;

    .line 309
    iput-object v14, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->mimeType:Ljava/lang/String;

    .line 310
    iput v13, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->transactionId:I

    move/from16 v8, v21

    .line 311
    iput v8, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->pduType:I

    move-object/from16 v1, v18

    .line 312
    iput-object v1, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->header:[B

    .line 313
    iput-object v10, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->intentData:[B

    .line 314
    invoke-virtual {v11}, Lcom/android/internal/telephony/WspTypeDecoder;->getContentParameters()Ljava/util/HashMap;

    move-result-object v0

    iput-object v0, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->contentTypeParameters:Ljava/util/HashMap;

    const/4 v1, -0x1

    .line 315
    iput v1, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->statusCode:I
    :try_end_170
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_f3 .. :try_end_170} :catch_11d

    goto :goto_18a

    .line 319
    :goto_171
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ignoring dispatchWapPdu() array index exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v19

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x2

    .line 320
    iput v1, v3, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->statusCode:I

    :goto_18a
    return-object v3
.end method

.method public blacklist dispatchWapPdu([BLcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;Lcom/android/internal/telephony/InboundSmsHandler;Ljava/lang/String;IJ)I
    .registers 27

    move-object/from16 v1, p0

    move-object/from16 v2, p4

    move-object/from16 v0, p1

    move-object/from16 v3, p3

    move-wide/from16 v4, p6

    .line 337
    invoke-virtual {v1, v0, v3}, Lcom/android/internal/telephony/WapPushOverSms;->decodeWapPdu([BLcom/android/internal/telephony/InboundSmsHandler;)Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;

    move-result-object v6

    .line 338
    iget v0, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->statusCode:I

    const/4 v8, -0x1

    if-eq v0, v8, :cond_14

    return v0

    .line 347
    :cond_14
    iget-object v0, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->wapAppId:Ljava/lang/String;

    const/16 v7, 0x13b

    const/4 v9, 0x1

    const/4 v10, 0x2

    if-eqz v0, :cond_7a

    .line 350
    :try_start_1c
    iget-object v0, v1, Lcom/android/internal/telephony/WapPushOverSms;->mWapPushManager:Lcom/android/internal/telephony/IWapPushManager;

    if-nez v0, :cond_21

    goto :goto_7a

    .line 355
    :cond_21
    monitor-enter p0
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_22} :catch_7a

    .line 356
    :try_start_22
    iget-object v11, v1, Lcom/android/internal/telephony/WapPushOverSms;->mPowerWhitelistManager:Landroid/os/PowerWhitelistManager;

    iget-object v12, v1, Lcom/android/internal/telephony/WapPushOverSms;->mWapPushManagerPackage:Ljava/lang/String;

    const-string v13, "mms-mgr"

    invoke-virtual {v11, v12, v10, v7, v13}, Landroid/os/PowerWhitelistManager;->whitelistAppTemporarilyForEvent(Ljava/lang/String;IILjava/lang/String;)J

    .line 359
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_22 .. :try_end_2c} :catchall_77

    .line 361
    :try_start_2c
    new-instance v11, Landroid/content/Intent;

    invoke-direct {v11}, Landroid/content/Intent;-><init>()V

    .line 362
    const-string v12, "transactionId"

    iget v13, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->transactionId:I

    invoke-virtual {v11, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 363
    const-string v12, "pduType"

    iget v13, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->pduType:I

    invoke-virtual {v11, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 364
    const-string v12, "header"

    iget-object v13, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->header:[B

    invoke-virtual {v11, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 365
    const-string v12, "data"

    iget-object v13, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->intentData:[B

    invoke-virtual {v11, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 366
    const-string v12, "contentTypeParameters"

    iget-object v13, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->contentTypeParameters:Ljava/util/HashMap;

    invoke-virtual {v11, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 367
    iget v12, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->phoneId:I

    invoke-static {v11, v12}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 368
    invoke-static/range {p4 .. p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_64

    .line 369
    const-string v12, "address"

    invoke-virtual {v11, v12, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 372
    :cond_64
    iget-object v12, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->wapAppId:Ljava/lang/String;

    iget-object v13, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->contentType:Ljava/lang/String;

    invoke-interface {v0, v12, v13, v11}, Lcom/android/internal/telephony/IWapPushManager;->processMessage(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)I

    move-result v0
    :try_end_6c
    .catch Landroid/os/RemoteException; {:try_start_2c .. :try_end_6c} :catch_7a

    and-int/lit8 v11, v0, 0x1

    if-lez v11, :cond_7a

    const v11, 0x8000

    and-int/2addr v0, v11

    if-nez v0, :cond_7a

    return v9

    :catchall_77
    move-exception v0

    .line 359
    :try_start_78
    monitor-exit p0
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_77

    :try_start_79
    throw v0
    :try_end_7a
    .catch Landroid/os/RemoteException; {:try_start_79 .. :try_end_7a} :catch_7a

    .line 389
    :catch_7a
    :cond_7a
    :goto_7a
    iget-object v0, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->mimeType:Ljava/lang/String;

    if-nez v0, :cond_7f

    return v10

    .line 394
    :cond_7f
    new-instance v11, Landroid/content/Intent;

    const-string v0, "android.provider.Telephony.WAP_PUSH_DELIVER"

    invoke-direct {v11, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 395
    iget-object v0, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->mimeType:Ljava/lang/String;

    invoke-virtual {v11, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 396
    const-string v0, "transactionId"

    iget v12, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->transactionId:I

    invoke-virtual {v11, v0, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 397
    const-string v0, "pduType"

    iget v12, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->pduType:I

    invoke-virtual {v11, v0, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 398
    const-string v0, "header"

    iget-object v12, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->header:[B

    invoke-virtual {v11, v0, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 399
    const-string v0, "data"

    iget-object v12, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->intentData:[B

    invoke-virtual {v11, v0, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 400
    const-string v0, "contentTypeParameters"

    iget-object v12, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->contentTypeParameters:Ljava/util/HashMap;

    invoke-virtual {v11, v0, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 401
    invoke-static/range {p4 .. p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b9

    .line 402
    const-string v0, "address"

    invoke-virtual {v11, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_b9
    const-wide/16 v12, 0x0

    cmp-long v0, v4, v12

    if-eqz v0, :cond_c4

    .line 405
    const-string v0, "messageId"

    invoke-virtual {v11, v0, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 410
    :cond_c4
    iget-object v0, v1, Lcom/android/internal/telephony/WapPushOverSms;->mContext:Landroid/content/Context;

    move/from16 v12, p5

    invoke-static {v0, v12}, Lcom/android/internal/telephony/util/TelephonyUtils;->getSubscriptionUserHandle(Landroid/content/Context;I)Landroid/os/UserHandle;

    move-result-object v0

    .line 411
    iget-object v2, v1, Lcom/android/internal/telephony/WapPushOverSms;->mContext:Landroid/content/Context;

    invoke-static {v2, v9, v0}, Lcom/android/internal/telephony/SmsApplication;->getDefaultMmsApplicationAsUser(Landroid/content/Context;ZLandroid/os/UserHandle;)Landroid/content/ComponentName;

    move-result-object v2

    if-eqz v2, :cond_f7

    .line 417
    invoke-virtual {v11, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 420
    iget-object v1, v1, Lcom/android/internal/telephony/WapPushOverSms;->mPowerWhitelistManager:Landroid/os/PowerWhitelistManager;

    .line 421
    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "mms-app"

    .line 420
    invoke-virtual {v1, v2, v10, v7, v4}, Landroid/os/PowerWhitelistManager;->whitelistAppTemporarilyForEvent(Ljava/lang/String;IILjava/lang/String;)J

    move-result-wide v14

    .line 423
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v1

    const/16 v17, 0x13b

    .line 424
    const-string v18, ""

    const/16 v16, 0x0

    move-object v13, v1

    invoke-virtual/range {v13 .. v18}, Landroid/app/BroadcastOptions;->setTemporaryAppAllowlist(JIILjava/lang/String;)V

    .line 428
    invoke-virtual {v1}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    :goto_f5
    move-object v4, v1

    goto :goto_f9

    :cond_f7
    const/4 v1, 0x0

    goto :goto_f5

    :goto_f9
    if-nez v0, :cond_fd

    .line 432
    sget-object v0, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    :cond_fd
    move-object v7, v0

    .line 434
    iget-object v0, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->mimeType:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/internal/telephony/WapPushOverSms;->getPermissionForType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, v6, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->mimeType:Ljava/lang/String;

    .line 435
    invoke-static {v0}, Lcom/android/internal/telephony/WapPushOverSms;->getAppOpsStringPermissionForIntent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, p3

    move-object v1, v11

    move-object v3, v5

    move-object/from16 v5, p2

    move-object v6, v7

    move/from16 v7, p5

    .line 434
    invoke-virtual/range {v0 .. v7}, Lcom/android/internal/telephony/InboundSmsHandler;->dispatchIntent(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Lcom/android/internal/telephony/InboundSmsHandler$SmsBroadcastReceiver;Landroid/os/UserHandle;I)V

    return v8
.end method

.method public blacklist dispose()V
    .registers 2

    .line 145
    iget-object v0, p0, Lcom/android/internal/telephony/WapPushOverSms;->mWapPushManager:Lcom/android/internal/telephony/IWapPushManager;

    if-eqz v0, :cond_a

    .line 147
    iget-object v0, p0, Lcom/android/internal/telephony/WapPushOverSms;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    goto :goto_11

    .line 149
    :cond_a
    const-string p0, "WAP PUSH"

    const-string v0, "dispose: not bound to a wappush manager"

    invoke-static {p0, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_11
    return-void
.end method

.method public greylist-max-r isWapPushForMms([BLcom/android/internal/telephony/InboundSmsHandler;)Z
    .registers 3
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 445
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/WapPushOverSms;->decodeWapPdu([BLcom/android/internal/telephony/InboundSmsHandler;)Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;

    move-result-object p0

    .line 446
    iget p1, p0, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->statusCode:I

    const/4 p2, -0x1

    if-ne p1, p2, :cond_15

    const-string p1, "application/vnd.wap.mms-message"

    iget-object p0, p0, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->mimeType:Ljava/lang/String;

    .line 447
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    :goto_16
    return p0
.end method

.method public whitelist onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 3

    .line 125
    invoke-static {p2}, Lcom/android/internal/telephony/IWapPushManager$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/telephony/IWapPushManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/WapPushOverSms;->mWapPushManager:Lcom/android/internal/telephony/IWapPushManager;

    return-void
.end method

.method public whitelist onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 2

    const/4 p1, 0x0

    .line 131
    iput-object p1, p0, Lcom/android/internal/telephony/WapPushOverSms;->mWapPushManager:Lcom/android/internal/telephony/IWapPushManager;

    return-void
.end method
