.class public Lcom/mediatek/internal/telephony/MtkSuppServUtTest;
.super Ljava/lang/Object;
.source "MtkSuppServUtTest.java"


# static fields
.field private static final blacklist ACTION_ACTIVATE:I = 0x1

.field private static final blacklist ACTION_DEACTIVATE:I = 0x0

.field private static final blacklist ACTION_INTERROGATE:I = 0x2

.field static final blacklist ACTION_SUPPLEMENTARY_SERVICE_ROAMING_TEST:Ljava/lang/String; = "android.intent.action.ACTION_SUPPLEMENTARY_SERVICE_ROAMING_TEST"

.field static final blacklist ACTION_SUPPLEMENTARY_SERVICE_UT_TEST:Ljava/lang/String; = "android.intent.action.ACTION_SUPPLEMENTARY_SERVICE_UT_TEST"

.field private static final blacklist EXTRA_ACTION:Ljava/lang/String; = "action"

.field private static final blacklist EXTRA_PHONE_ID:Ljava/lang/String; = "phoneId"

.field private static final blacklist EXTRA_SERVICE_CODE:Ljava/lang/String; = "serviceCode"

.field private static final blacklist EXTRA_SERVICE_INFO_A:Ljava/lang/String; = "serviceInfoA"

.field private static final blacklist EXTRA_SERVICE_INFO_B:Ljava/lang/String; = "serviceInfoB"

.field private static final blacklist EXTRA_SERVICE_INFO_C:Ljava/lang/String; = "serviceInfoC"

.field private static final blacklist EXTRA_SERVICE_INFO_D:Ljava/lang/String; = "serviceInfoD"

.field static final blacklist LOG_TAG:Ljava/lang/String; = "MtkSuppServUtTest"

.field private static final blacklist NUM_PRESENTATION_ALLOWED:I = 0x0

.field private static final blacklist NUM_PRESENTATION_RESTRICTED:I = 0x1

.field private static final blacklist SC_BAIC:Ljava/lang/String; = "35"

.field private static final blacklist SC_BAICr:Ljava/lang/String; = "351"

.field private static final blacklist SC_CFB:Ljava/lang/String; = "67"

.field private static final blacklist SC_CFNR:Ljava/lang/String; = "62"

.field private static final blacklist SC_CFNRy:Ljava/lang/String; = "61"

.field private static final blacklist SC_CFNotRegister:Ljava/lang/String; = "68"

.field private static final blacklist SC_CFU:Ljava/lang/String; = "21"

.field private static final blacklist SC_CFUR:Ljava/lang/String; = "22"

.field private static final blacklist SC_CLIP:Ljava/lang/String; = "30"

.field private static final blacklist SC_CLIR:Ljava/lang/String; = "31"

.field private static final blacklist SC_COLP:Ljava/lang/String; = "76"

.field private static final blacklist SC_COLR:Ljava/lang/String; = "77"

.field private static final blacklist SC_WAIT:Ljava/lang/String; = "43"

.field static final blacklist SUPPLEMENTARY_SERVICE_PERMISSION:Ljava/lang/String; = "com.mediatek.permission.SUPPLEMENTARY_SERVICE_UT_TEST"


# instance fields
.field private blacklist activeImsPhone:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

.field private blacklist activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist phoneId:I

.field private blacklist serviceCode:Ljava/lang/String;

.field private blacklist serviceInfoA:Ljava/lang/String;

.field private blacklist serviceInfoB:Ljava/lang/String;

.field private blacklist serviceInfoC:Ljava/lang/String;

.field private blacklist serviceInfoD:Ljava/lang/String;

.field private blacklist ssAction:I


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;Landroid/content/Intent;Lcom/android/internal/telephony/Phone;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    const-string v0, "action"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    .line 116
    const-string v0, "serviceCode"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    .line 117
    const-string v0, "serviceInfoA"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoA:Ljava/lang/String;

    .line 118
    const-string v0, "serviceInfoB"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoB:Ljava/lang/String;

    .line 119
    const-string v0, "serviceInfoC"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoC:Ljava/lang/String;

    .line 120
    const-string v0, "serviceInfoD"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoD:Ljava/lang/String;

    .line 121
    const-string v0, "phoneId"

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->getValidPhoneId(I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->phoneId:I

    .line 123
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->mContext:Landroid/content/Context;

    .line 124
    move-object v0, p3

    check-cast v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 125
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activeImsPhone:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    .line 126
    return-void
.end method

.method private static blacklist actionToCommandAction(I)I
    .registers 3
    .param p0, "action"    # I

    .line 324
    packed-switch p0, :pswitch_data_12

    .line 329
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "invalid action command"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 327
    :pswitch_b
    const/4 v0, 0x2

    return v0

    .line 326
    :pswitch_d
    const/4 v0, 0x3

    return v0

    .line 325
    :pswitch_f
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_f
        :pswitch_d
        :pswitch_b
    .end packed-switch
.end method

.method private blacklist checkIMSStatus(Ljava/lang/String;)V
    .registers 6
    .param p1, "reason"    # Ljava/lang/String;

    .line 312
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activeImsPhone:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    .line 313
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    const-string v1, "MtkSuppServUtTest"

    if-eqz v0, :cond_2d

    .line 314
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getState()I

    move-result v2

    if-eqz v2, :cond_16

    .line 315
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isUtEnabled()Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 316
    :cond_16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkIMSStatus: ready, code: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    return-void

    .line 319
    :cond_2d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkIMSStatus: IMS is not registered or not Ut enabled, code: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    return-void
.end method

.method private static blacklist convertToLongTime(Ljava/lang/String;)[J
    .registers 9
    .param p0, "timeSlotString"    # Ljava/lang/String;

    .line 391
    const/4 v0, 0x0

    .line 392
    .local v0, "timeSlot":[J
    if-eqz p0, :cond_38

    .line 393
    const-string v1, ","

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 394
    .local v1, "timeArray":[Ljava/lang/String;
    array-length v3, v1

    if-ne v3, v2, :cond_38

    .line 395
    new-array v0, v2, [J

    .line 396
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_10
    if-ge v3, v2, :cond_38

    .line 397
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "HH:mm"

    invoke-direct {v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 398
    .local v4, "dateFormat":Ljava/text/SimpleDateFormat;
    const-string v5, "GMT+8"

    invoke-static {v5}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 400
    :try_start_22
    aget-object v5, v1, v3

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v5

    .line 401
    .local v5, "date":Ljava/util/Date;
    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    aput-wide v6, v0, v3
    :try_end_2e
    .catch Ljava/text/ParseException; {:try_start_22 .. :try_end_2e} :catch_32

    .line 405
    .end local v5    # "date":Ljava/util/Date;
    nop

    .line 396
    .end local v4    # "dateFormat":Ljava/text/SimpleDateFormat;
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 402
    .restart local v4    # "dateFormat":Ljava/text/SimpleDateFormat;
    :catch_32
    move-exception v2

    .line 403
    .local v2, "e":Ljava/text/ParseException;
    invoke-virtual {v2}, Ljava/text/ParseException;->printStackTrace()V

    .line 404
    const/4 v5, 0x0

    return-object v5

    .line 409
    .end local v1    # "timeArray":[Ljava/lang/String;
    .end local v2    # "e":Ljava/text/ParseException;
    .end local v3    # "i":I
    .end local v4    # "dateFormat":Ljava/text/SimpleDateFormat;
    :cond_38
    return-object v0
.end method

.method private static blacklist getValidPhoneId(I)I
    .registers 2
    .param p0, "phoneId"    # I

    .line 277
    if-ltz p0, :cond_d

    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    if-ge p0, v0, :cond_d

    .line 278
    return p0

    .line 280
    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method private static blacklist isActivate(I)Z
    .registers 2
    .param p0, "action"    # I

    .line 297
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method private static blacklist isDeactivate(I)Z
    .registers 2
    .param p0, "action"    # I

    .line 301
    if-nez p0, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method private static blacklist isInterrogate(I)Z
    .registers 2
    .param p0, "action"    # I

    .line 305
    const/4 v0, 0x2

    if-ne p0, v0, :cond_5

    const/4 v0, 0x1

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    return v0
.end method

.method private static blacklist isServiceCodeCallBarring(Ljava/lang/String;)Z
    .registers 2
    .param p0, "sc"    # Ljava/lang/String;

    .line 291
    if-eqz p0, :cond_14

    .line 292
    const-string v0, "35"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 293
    const-string v0, "351"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_12
    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 291
    :goto_15
    return v0
.end method

.method private static blacklist isServiceCodeCallForwarding(Ljava/lang/String;)Z
    .registers 2
    .param p0, "sc"    # Ljava/lang/String;

    .line 284
    if-eqz p0, :cond_2c

    .line 285
    const-string v0, "21"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 286
    const-string v0, "67"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string v0, "61"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 287
    const-string v0, "62"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string v0, "68"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    :cond_2a
    const/4 v0, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v0, 0x0

    .line 284
    :goto_2d
    return v0
.end method

.method private static blacklist scToBarringFacility(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "sc"    # Ljava/lang/String;

    .line 354
    const-string v0, "invalid call barring sc"

    if-eqz p0, :cond_20

    .line 358
    const-string v1, "35"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 359
    const-string v0, "AI"

    return-object v0

    .line 360
    :cond_f
    const-string v1, "351"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 361
    const-string v0, "IR"

    return-object v0

    .line 363
    :cond_1a
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 355
    :cond_20
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static blacklist scToCallForwardReason(Ljava/lang/String;)I
    .registers 3
    .param p0, "sc"    # Ljava/lang/String;

    .line 334
    const-string v0, "invalid call forward sc"

    if-eqz p0, :cond_3c

    .line 338
    const-string v1, "21"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 339
    const/4 v0, 0x0

    return v0

    .line 340
    :cond_e
    const-string v1, "67"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 341
    const/4 v0, 0x1

    return v0

    .line 342
    :cond_18
    const-string v1, "62"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 343
    const/4 v0, 0x3

    return v0

    .line 344
    :cond_22
    const-string v1, "61"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 345
    const/4 v0, 0x2

    return v0

    .line 346
    :cond_2c
    const-string v1, "68"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 347
    const/4 v0, 0x6

    return v0

    .line 349
    :cond_36
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 335
    :cond_3c
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static blacklist siToServiceClass(Ljava/lang/String;)I
    .registers 5
    .param p0, "si"    # Ljava/lang/String;

    .line 368
    if-eqz p0, :cond_30

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_30

    .line 371
    :cond_9
    const/16 v0, 0xa

    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    .line 373
    .local v0, "serviceCode":I
    packed-switch v0, :pswitch_data_32

    .line 377
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unsupported service class "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 375
    :pswitch_2b
    const/16 v1, 0x200

    return v1

    .line 374
    :pswitch_2e
    const/4 v1, 0x1

    return v1

    .line 369
    .end local v0    # "serviceCode":I
    :cond_30
    :goto_30
    const/4 v0, 0x0

    return v0

    :pswitch_data_32
    .packed-switch 0x1
        :pswitch_2e
        :pswitch_2b
    .end packed-switch
.end method

.method private static blacklist siToTime(Ljava/lang/String;)I
    .registers 2
    .param p0, "si"    # Ljava/lang/String;

    .line 383
    if-eqz p0, :cond_10

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_10

    .line 386
    :cond_9
    const/16 v0, 0xa

    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    .line 384
    :cond_10
    :goto_10
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method blacklist run()V
    .registers 20

    .line 129
    move-object/from16 v1, p0

    const-string v0, "76"

    const-string v2, "77"

    const-string v3, "30"

    const-string v4, "31"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onReceive, ssAction = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", serviceCode = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", serviceInfoA = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoA:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", serviceInfoB = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoB:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", serviceInfoC = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoC:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", serviceInfoD = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoD:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", phoneId = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->phoneId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "MtkSuppServUtTest"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    :try_start_6c
    iget-object v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isServiceCodeCallForwarding(Ljava/lang/String;)Z

    move-result v5
    :try_end_72
    .catch Ljava/lang/RuntimeException; {:try_start_6c .. :try_end_72} :catch_336

    const-string v7, "onReceive: Not supported SS action"

    if-eqz v5, :cond_f0

    .line 136
    :try_start_76
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->actionToCommandAction(I)I

    move-result v9

    .line 137
    .local v9, "cfAction":I
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->scToCallForwardReason(Ljava/lang/String;)I

    move-result v0

    .line 138
    .local v0, "reason":I
    iget-object v11, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoA:Ljava/lang/String;

    .line 139
    .local v11, "dialingNumber":Ljava/lang/String;
    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoB:Ljava/lang/String;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->siToServiceClass(Ljava/lang/String;)I

    move-result v2

    .line 140
    .local v2, "serviceClass":I
    iget-object v3, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoC:Ljava/lang/String;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->siToTime(Ljava/lang/String;)I

    move-result v12

    .line 141
    .local v12, "time":I
    iget-object v3, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoD:Ljava/lang/String;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->convertToLongTime(Ljava/lang/String;)[J

    move-result-object v3

    .line 142
    .local v3, "timeSlot":[J
    new-instance v4, Landroid/os/Handler;

    invoke-direct {v4}, Landroid/os/Handler;-><init>()V

    invoke-static {v4}, Landroid/os/Message;->obtain(Landroid/os/Handler;)Landroid/os/Message;

    move-result-object v4

    .line 144
    .local v4, "msg":Landroid/os/Message;
    iget v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isInterrogate(I)Z

    move-result v5

    if-eqz v5, :cond_b5

    .line 145
    if-nez v0, :cond_af

    .line 146
    iget-object v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v5, v0, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallForwardInTimeSlot(ILandroid/os/Message;)V

    goto :goto_ee

    .line 148
    :cond_af
    iget-object v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v5, v0, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallForwardingOption(ILandroid/os/Message;)V

    goto :goto_ee

    .line 150
    :cond_b5
    iget v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v5

    if-nez v5, :cond_ca

    iget v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isDeactivate(I)Z

    move-result v5

    if-eqz v5, :cond_c6

    goto :goto_ca

    .line 162
    :cond_c6
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_ee

    .line 151
    :cond_ca
    :goto_ca
    if-nez v0, :cond_dc

    if-eqz v3, :cond_dc

    .line 153
    const-string v5, "onReceive: setCallForwardInTimeSlot"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    iget-object v8, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    move v10, v0

    move-object v13, v3

    move-object v14, v4

    invoke-virtual/range {v8 .. v14}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallForwardInTimeSlot(IILjava/lang/String;I[JLandroid/os/Message;)V

    goto :goto_ee

    .line 157
    :cond_dc
    const-string v5, "onReceive: setCallForwardingOption"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    iget-object v13, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    move v14, v9

    move v15, v0

    move-object/from16 v16, v11

    move/from16 v17, v12

    move-object/from16 v18, v4

    invoke-virtual/range {v13 .. v18}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallForwardingOption(IILjava/lang/String;ILandroid/os/Message;)V

    .line 164
    .end local v0    # "reason":I
    .end local v2    # "serviceClass":I
    .end local v3    # "timeSlot":[J
    .end local v4    # "msg":Landroid/os/Message;
    .end local v9    # "cfAction":I
    .end local v11    # "dialingNumber":Ljava/lang/String;
    .end local v12    # "time":I
    :goto_ee
    goto/16 :goto_335

    :cond_f0
    iget-object v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isServiceCodeCallBarring(Ljava/lang/String;)Z

    move-result v5

    const/4 v8, 0x0

    if-eqz v5, :cond_137

    .line 165
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v0

    .line 166
    .local v0, "lockState":Z
    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->scToBarringFacility(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 167
    .local v2, "facility":Ljava/lang/String;
    iget-object v3, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoB:Ljava/lang/String;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->siToServiceClass(Ljava/lang/String;)I

    move-result v3

    .line 168
    .local v3, "serviceClass":I
    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isInterrogate(I)Z

    move-result v4
    :try_end_111
    .catch Ljava/lang/RuntimeException; {:try_start_76 .. :try_end_111} :catch_336

    const-string v5, "1234"

    if-eqz v4, :cond_11b

    .line 169
    :try_start_115
    iget-object v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v4, v2, v5, v8}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallBarring(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    goto :goto_135

    .line 170
    :cond_11b
    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v4

    if-nez v4, :cond_130

    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isDeactivate(I)Z

    move-result v4

    if-eqz v4, :cond_12c

    goto :goto_130

    .line 174
    :cond_12c
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_135

    .line 171
    :cond_130
    :goto_130
    iget-object v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v4, v2, v0, v5, v8}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallBarring(Ljava/lang/String;ZLjava/lang/String;Landroid/os/Message;)V

    .line 176
    .end local v0    # "lockState":Z
    .end local v2    # "facility":Ljava/lang/String;
    .end local v3    # "serviceClass":I
    :goto_135
    goto/16 :goto_335

    :cond_137
    iget-object v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    if-eqz v5, :cond_184

    iget-object v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    const-string v9, "43"

    invoke-virtual {v5, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_184

    .line 177
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v0

    .line 178
    .local v0, "enable":Z
    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceInfoA:Ljava/lang/String;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->siToServiceClass(Ljava/lang/String;)I

    move-result v2

    .line 179
    .local v2, "serviceClass":I
    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    invoke-static {v3}, Landroid/os/Message;->obtain(Landroid/os/Handler;)Landroid/os/Message;

    move-result-object v3

    .line 181
    .local v3, "msg":Landroid/os/Message;
    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isInterrogate(I)Z

    move-result v4

    if-eqz v4, :cond_168

    .line 182
    iget-object v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v4, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCallWaiting(Landroid/os/Message;)V

    goto :goto_182

    .line 183
    :cond_168
    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v4

    if-nez v4, :cond_17d

    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isDeactivate(I)Z

    move-result v4

    if-eqz v4, :cond_179

    goto :goto_17d

    .line 186
    :cond_179
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_182

    .line 184
    :cond_17d
    :goto_17d
    iget-object v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v4, v0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setCallWaiting(ZLandroid/os/Message;)V

    .line 188
    .end local v0    # "enable":Z
    .end local v2    # "serviceClass":I
    .end local v3    # "msg":Landroid/os/Message;
    :goto_182
    goto/16 :goto_335

    :cond_184
    iget-object v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;
    :try_end_186
    .catch Ljava/lang/RuntimeException; {:try_start_115 .. :try_end_186} :catch_336

    const-string v9, "onReceive: Not supported service code"

    if-eqz v5, :cond_1bf

    :try_start_18a
    iget-object v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    const-string v10, "22"

    invoke-virtual {v5, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1bf

    .line 189
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v0

    if-nez v0, :cond_1aa

    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isDeactivate(I)Z

    move-result v0

    if-eqz v0, :cond_1a5

    goto :goto_1aa

    .line 194
    :cond_1a5
    invoke-static {v6, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_335

    .line 190
    :cond_1aa
    :goto_1aa
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.ACTION_SUPPLEMENTARY_SERVICE_ROAMING_TEST"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 191
    .local v0, "rIntent":Landroid/content/Intent;
    const-string v2, "phoneId"

    iget v3, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->phoneId:I

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 192
    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 193
    .end local v0    # "rIntent":Landroid/content/Intent;
    goto/16 :goto_335

    .line 196
    :cond_1bf
    iget-object v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    const/4 v10, 0x1

    if-eqz v5, :cond_204

    iget-object v5, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_204

    .line 197
    invoke-direct {v1, v4}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->checkIMSStatus(Ljava/lang/String;)V

    .line 198
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v0

    if-eqz v0, :cond_1d8

    .line 199
    goto :goto_1d9

    :cond_1d8
    const/4 v10, 0x2

    :goto_1d9
    move v0, v10

    .line 200
    .local v0, "clirMode":I
    iget v2, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isInterrogate(I)Z

    move-result v2

    if-eqz v2, :cond_1e8

    .line 201
    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v2, v8}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getOutgoingCallerIdDisplay(Landroid/os/Message;)V

    goto :goto_202

    .line 202
    :cond_1e8
    iget v2, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v2

    if-nez v2, :cond_1fd

    iget v2, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isDeactivate(I)Z

    move-result v2

    if-eqz v2, :cond_1f9

    goto :goto_1fd

    .line 205
    :cond_1f9
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_202

    .line 203
    :cond_1fd
    :goto_1fd
    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activePhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v2, v0, v8}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setOutgoingCallerIdDisplay(ILandroid/os/Message;)V

    .line 207
    .end local v0    # "clirMode":I
    :goto_202
    goto/16 :goto_335

    :cond_204
    iget-object v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    if-eqz v4, :cond_268

    iget-object v4, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_268

    .line 208
    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->checkIMSStatus(Ljava/lang/String;)V

    .line 209
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v0

    move v2, v0

    .line 210
    .local v2, "clipMode":Z
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isInterrogate(I)Z

    move-result v0
    :try_end_220
    .catch Ljava/lang/RuntimeException; {:try_start_18a .. :try_end_220} :catch_336

    if-eqz v0, :cond_23a

    .line 212
    :try_start_222
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activeImsPhone:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 213
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getUtInterface()Lcom/android/ims/ImsUtInterface;

    move-result-object v0

    invoke-interface {v0, v8}, Lcom/android/ims/ImsUtInterface;->queryCLIP(Landroid/os/Message;)V
    :try_end_231
    .catch Lcom/android/ims/ImsException; {:try_start_222 .. :try_end_231} :catch_232
    .catch Ljava/lang/RuntimeException; {:try_start_222 .. :try_end_231} :catch_336

    .line 216
    goto :goto_266

    .line 214
    :catch_232
    move-exception v0

    .line 215
    .local v0, "e":Lcom/android/ims/ImsException;
    :try_start_233
    const-string v3, "Could not get UT handle for queryCLIP."

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    nop

    .end local v0    # "e":Lcom/android/ims/ImsException;
    goto :goto_266

    .line 217
    :cond_23a
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v0

    if-nez v0, :cond_24f

    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isDeactivate(I)Z

    move-result v0

    if-eqz v0, :cond_24b

    goto :goto_24f

    .line 225
    :cond_24b
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24e
    .catch Ljava/lang/RuntimeException; {:try_start_233 .. :try_end_24e} :catch_336

    goto :goto_266

    .line 219
    :cond_24f
    :goto_24f
    :try_start_24f
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activeImsPhone:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 220
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getUtInterface()Lcom/android/ims/ImsUtInterface;

    move-result-object v0

    invoke-interface {v0, v2, v8}, Lcom/android/ims/ImsUtInterface;->updateCLIP(ZLandroid/os/Message;)V
    :try_end_25e
    .catch Lcom/android/ims/ImsException; {:try_start_24f .. :try_end_25e} :catch_25f
    .catch Ljava/lang/RuntimeException; {:try_start_24f .. :try_end_25e} :catch_336

    .line 223
    goto :goto_266

    .line 221
    :catch_25f
    move-exception v0

    .line 222
    .restart local v0    # "e":Lcom/android/ims/ImsException;
    :try_start_260
    const-string v3, "Could not get UT handle for updateCLIP."

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    nop

    .line 227
    .end local v0    # "e":Lcom/android/ims/ImsException;
    .end local v2    # "clipMode":Z
    :goto_266
    goto/16 :goto_335

    :cond_268
    iget-object v3, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    if-eqz v3, :cond_2cf

    iget-object v3, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2cf

    .line 228
    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->checkIMSStatus(Ljava/lang/String;)V

    .line 229
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v0

    if-eqz v0, :cond_280

    .line 230
    goto :goto_281

    :cond_280
    const/4 v10, 0x0

    :goto_281
    move v2, v10

    .line 231
    .local v2, "colrMode":I
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isInterrogate(I)Z

    move-result v0
    :try_end_288
    .catch Ljava/lang/RuntimeException; {:try_start_260 .. :try_end_288} :catch_336

    if-eqz v0, :cond_2a2

    .line 233
    :try_start_28a
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activeImsPhone:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 234
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getUtInterface()Lcom/android/ims/ImsUtInterface;

    move-result-object v0

    invoke-interface {v0, v8}, Lcom/android/ims/ImsUtInterface;->queryCOLR(Landroid/os/Message;)V
    :try_end_299
    .catch Lcom/android/ims/ImsException; {:try_start_28a .. :try_end_299} :catch_29a
    .catch Ljava/lang/RuntimeException; {:try_start_28a .. :try_end_299} :catch_336

    .line 237
    goto :goto_2ce

    .line 235
    :catch_29a
    move-exception v0

    .line 236
    .restart local v0    # "e":Lcom/android/ims/ImsException;
    :try_start_29b
    const-string v3, "processCode: Could not get UT handle for queryCOLR."

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    nop

    .end local v0    # "e":Lcom/android/ims/ImsException;
    goto :goto_2ce

    .line 238
    :cond_2a2
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v0

    if-nez v0, :cond_2b7

    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isDeactivate(I)Z

    move-result v0

    if-eqz v0, :cond_2b3

    goto :goto_2b7

    .line 246
    :cond_2b3
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b6
    .catch Ljava/lang/RuntimeException; {:try_start_29b .. :try_end_2b6} :catch_336

    goto :goto_2ce

    .line 240
    :cond_2b7
    :goto_2b7
    :try_start_2b7
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activeImsPhone:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 241
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getUtInterface()Lcom/android/ims/ImsUtInterface;

    move-result-object v0

    invoke-interface {v0, v2, v8}, Lcom/android/ims/ImsUtInterface;->updateCOLR(ILandroid/os/Message;)V
    :try_end_2c6
    .catch Lcom/android/ims/ImsException; {:try_start_2b7 .. :try_end_2c6} :catch_2c7
    .catch Ljava/lang/RuntimeException; {:try_start_2b7 .. :try_end_2c6} :catch_336

    .line 244
    goto :goto_2ce

    .line 242
    :catch_2c7
    move-exception v0

    .line 243
    .restart local v0    # "e":Lcom/android/ims/ImsException;
    :try_start_2c8
    const-string v3, "processCode: Could not get UT handle for updateCOLR."

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    nop

    .line 248
    .end local v0    # "e":Lcom/android/ims/ImsException;
    .end local v2    # "colrMode":I
    :goto_2ce
    goto :goto_335

    :cond_2cf
    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    if-eqz v2, :cond_332

    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->serviceCode:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_332

    .line 249
    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->checkIMSStatus(Ljava/lang/String;)V

    .line 250
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v0

    move v2, v0

    .line 251
    .local v2, "colpMode":Z
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isInterrogate(I)Z

    move-result v0
    :try_end_2eb
    .catch Ljava/lang/RuntimeException; {:try_start_2c8 .. :try_end_2eb} :catch_336

    if-eqz v0, :cond_305

    .line 253
    :try_start_2ed
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activeImsPhone:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 254
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getUtInterface()Lcom/android/ims/ImsUtInterface;

    move-result-object v0

    invoke-interface {v0, v8}, Lcom/android/ims/ImsUtInterface;->queryCOLP(Landroid/os/Message;)V
    :try_end_2fc
    .catch Lcom/android/ims/ImsException; {:try_start_2ed .. :try_end_2fc} :catch_2fd
    .catch Ljava/lang/RuntimeException; {:try_start_2ed .. :try_end_2fc} :catch_336

    .line 257
    goto :goto_331

    .line 255
    :catch_2fd
    move-exception v0

    .line 256
    .restart local v0    # "e":Lcom/android/ims/ImsException;
    :try_start_2fe
    const-string v3, "processCode: Could not get UT handle for queryCOLP."

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    nop

    .end local v0    # "e":Lcom/android/ims/ImsException;
    goto :goto_331

    .line 258
    :cond_305
    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isActivate(I)Z

    move-result v0

    if-nez v0, :cond_31a

    iget v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->ssAction:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->isDeactivate(I)Z

    move-result v0

    if-eqz v0, :cond_316

    goto :goto_31a

    .line 266
    :cond_316
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_319
    .catch Ljava/lang/RuntimeException; {:try_start_2fe .. :try_end_319} :catch_336

    goto :goto_331

    .line 260
    :cond_31a
    :goto_31a
    :try_start_31a
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkSuppServUtTest;->activeImsPhone:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 261
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getUtInterface()Lcom/android/ims/ImsUtInterface;

    move-result-object v0

    invoke-interface {v0, v2, v8}, Lcom/android/ims/ImsUtInterface;->updateCOLP(ZLandroid/os/Message;)V
    :try_end_329
    .catch Lcom/android/ims/ImsException; {:try_start_31a .. :try_end_329} :catch_32a
    .catch Ljava/lang/RuntimeException; {:try_start_31a .. :try_end_329} :catch_336

    .line 264
    goto :goto_331

    .line 262
    :catch_32a
    move-exception v0

    .line 263
    .restart local v0    # "e":Lcom/android/ims/ImsException;
    :try_start_32b
    const-string v3, "processCode: Could not get UT handle for updateCOLP."

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    nop

    .line 268
    .end local v0    # "e":Lcom/android/ims/ImsException;
    .end local v2    # "colpMode":Z
    :goto_331
    goto :goto_335

    .line 269
    :cond_332
    invoke-static {v6, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_335
    .catch Ljava/lang/RuntimeException; {:try_start_32b .. :try_end_335} :catch_336

    .line 273
    :goto_335
    goto :goto_33a

    .line 271
    :catch_336
    move-exception v0

    .line 272
    .local v0, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 274
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_33a
    return-void
.end method
