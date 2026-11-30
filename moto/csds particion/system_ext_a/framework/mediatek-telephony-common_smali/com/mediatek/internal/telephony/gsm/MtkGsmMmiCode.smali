.class public final Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;
.super Lcom/android/internal/telephony/gsm/GsmMmiCode;
.source "MtkGsmMmiCode.java"


# static fields
.field static final blacklist CNAPMmi:Ljava/lang/String; = "Calling Name Presentation"

.field static final blacklist EVENT_GET_COLP_COMPLETE:I = 0x9

.field static final blacklist EVENT_GET_COLR_COMPLETE:I = 0x8

.field static final blacklist LOG_TAG:Ljava/lang/String; = "MtkGsmMmiCode"

.field static final blacklist SC_CNAP:Ljava/lang/String; = "300"

.field static final blacklist SC_COLP:Ljava/lang/String; = "76"

.field static final blacklist SC_COLR:Ljava/lang/String; = "77"

.field private static final blacklist SENLOG:Z


# instance fields
.field blacklist mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 75
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "user"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->SENLOG:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/uicc/UiccCardApplication;)V
    .registers 4
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;
    .param p2, "app"    # Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 97
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/gsm/GsmMmiCode;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/uicc/UiccCardApplication;)V

    .line 98
    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 99
    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;Lcom/android/internal/telephony/uicc/UiccCardApplication;)V
    .registers 3
    .param p1, "phone"    # Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;
    .param p2, "app"    # Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 92
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/gsm/GsmMmiCode;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/uicc/UiccCardApplication;)V

    .line 93
    iput-object p1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 94
    return-void
.end method

.method private blacklist createQueryCnapResultMessage(II)Ljava/lang/CharSequence;
    .registers 7
    .param p1, "status"    # I
    .param p2, "serviceProvisioned"    # I

    .line 511
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createQueryCnapResultMessage, status = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", provisioned = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmMmiCode"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 515
    .local v0, "sb":Ljava/lang/StringBuilder;
    const v2, 0x104093c

    packed-switch p2, :pswitch_data_78

    .line 530
    iget-object v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_60

    .line 521
    :pswitch_37
    if-nez p1, :cond_46

    .line 522
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v3, 0x1040938

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_60

    .line 524
    :cond_46
    const/4 v2, 0x1

    if-ne p1, v2, :cond_60

    .line 525
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v3, 0x1040939

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_60

    .line 517
    :pswitch_56
    iget-object v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 519
    nop

    .line 534
    :cond_60
    :goto_60
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CNAP_sb = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    return-object v0

    nop

    :pswitch_data_78
    .packed-switch 0x0
        :pswitch_56
        :pswitch_37
    .end packed-switch
.end method

.method private blacklist getBooleanCarrierConfig(Ljava/lang/String;)Z
    .registers 5
    .param p1, "key"    # Ljava/lang/String;

    .line 358
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    .line 359
    const-string v1, "carrier_config"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 360
    .local v0, "ConfigManager":Landroid/telephony/CarrierConfigManager;
    const/4 v1, 0x0

    .line 361
    .local v1, "b":Landroid/os/PersistableBundle;
    if-eqz v0, :cond_17

    .line 363
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getSubId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v1

    .line 365
    :cond_17
    if-eqz v1, :cond_1e

    .line 366
    invoke-virtual {v1, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    return v2

    .line 369
    :cond_1e
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    return v2
.end method

.method private blacklist onGetColpComplete(Landroid/os/AsyncResult;)V
    .registers 6
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 539
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->getScString()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 540
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 542
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_1e

    .line 543
    sget-object v1, Lcom/android/internal/telephony/MmiCode$State;->FAILED:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 544
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->getErrorMessage(Landroid/os/AsyncResult;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_5c

    .line 547
    :cond_1e
    iget-object v1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [I

    .line 550
    .local v1, "colpArgs":[I
    const/4 v2, 0x1

    aget v2, v1, v2

    packed-switch v2, :pswitch_data_64

    goto :goto_5c

    .line 562
    :pswitch_29
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v3, 0x1040649

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 564
    sget-object v2, Lcom/android/internal/telephony/MmiCode$State;->COMPLETE:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    goto :goto_5c

    .line 557
    :pswitch_3a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v3, 0x805000c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 559
    sget-object v2, Lcom/android/internal/telephony/MmiCode$State;->COMPLETE:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 560
    goto :goto_5c

    .line 552
    :pswitch_4b
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v3, 0x104093c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 554
    sget-object v2, Lcom/android/internal/telephony/MmiCode$State;->COMPLETE:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 555
    nop

    .line 568
    .end local v1    # "colpArgs":[I
    :goto_5c
    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mMessage:Ljava/lang/CharSequence;

    .line 569
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1, p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->onMMIDone(Lcom/android/internal/telephony/MmiCode;)V

    .line 570
    return-void

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_4b
        :pswitch_3a
        :pswitch_29
    .end packed-switch
.end method

.method private blacklist onGetColrComplete(Landroid/os/AsyncResult;)V
    .registers 6
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 573
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->getScString()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 574
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 576
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_1e

    .line 577
    sget-object v1, Lcom/android/internal/telephony/MmiCode$State;->FAILED:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 578
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->getErrorMessage(Landroid/os/AsyncResult;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_5c

    .line 581
    :cond_1e
    iget-object v1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [I

    .line 584
    .local v1, "colrArgs":[I
    const/4 v2, 0x0

    aget v2, v1, v2

    packed-switch v2, :pswitch_data_64

    goto :goto_5c

    .line 598
    :pswitch_29
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v3, 0x1040649

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 600
    sget-object v2, Lcom/android/internal/telephony/MmiCode$State;->FAILED:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    goto :goto_5c

    .line 592
    :pswitch_3a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v3, 0x805000c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 594
    sget-object v2, Lcom/android/internal/telephony/MmiCode$State;->COMPLETE:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 595
    goto :goto_5c

    .line 586
    :pswitch_4b
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v3, 0x104093c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 588
    sget-object v2, Lcom/android/internal/telephony/MmiCode$State;->COMPLETE:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 589
    nop

    .line 606
    .end local v1    # "colrArgs":[I
    :goto_5c
    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mMessage:Ljava/lang/CharSequence;

    .line 607
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1, p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->onMMIDone(Lcom/android/internal/telephony/MmiCode;)V

    .line 608
    return-void

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_4b
        :pswitch_3a
        :pswitch_29
    .end packed-switch
.end method

.method public static blacklist shouldCreateMmiCode(Ljava/lang/String;)Z
    .registers 7
    .param p0, "dialString"    # Ljava/lang/String;

    .line 103
    nop

    .line 104
    invoke-static {p0}, Landroid/telephony/PhoneNumberUtils;->stripSeparators(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 103
    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->extractNetworkPortionAlt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 105
    .local v0, "dialPart":Ljava/lang/String;
    const-string v1, "*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_24

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_24

    .line 106
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    goto :goto_24

    :cond_22
    move v1, v2

    goto :goto_25

    :cond_24
    :goto_24
    move v1, v3

    .line 107
    .local v1, "isMmi":Z
    :goto_25
    if-nez v1, :cond_36

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x2

    if-le v4, v5, :cond_36

    .line 108
    const-string v3, "MtkGsmMmiCode"

    const-string v4, "Not belong to MMI format."

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    return v2

    .line 112
    :cond_36
    return v3
.end method

.method protected static blacklist siToServiceClass(Ljava/lang/String;)I
    .registers 3
    .param p0, "si"    # Ljava/lang/String;

    .line 116
    invoke-static {p0}, Lcom/android/internal/telephony/gsm/GsmMmiCode;->siToServiceClass(Ljava/lang/String;)I

    move-result v0

    .line 118
    .local v0, "sc":I
    const/16 v1, 0x10

    if-ne v0, v1, :cond_a

    .line 119
    add-int/lit16 v0, v0, 0x200

    .line 122
    :cond_a
    return v0
.end method

.method private blacklist supportMdAutoSetupIms()Z
    .registers 4

    .line 611
    const/4 v0, 0x0

    .line 612
    .local v0, "r":Z
    const-string v1, "ro.vendor.md_auto_setup_ims"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 613
    const/4 v0, 0x1

    .line 615
    :cond_10
    return v0
.end method


# virtual methods
.method protected blacklist createQueryCallBarringResultMessage(I)Ljava/lang/CharSequence;
    .registers 5
    .param p1, "serviceClass"    # I

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    .line 495
    const v2, 0x104093a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 497
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x1

    .line 498
    .local v1, "classMask":I
    :goto_f
    const/16 v2, 0x200

    if-gt v1, v2, :cond_28

    .line 501
    and-int v2, v1, p1

    if-eqz v2, :cond_25

    .line 502
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 503
    and-int v2, v1, p1

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->serviceClassToCFString(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 499
    :cond_25
    shl-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 506
    .end local v1    # "classMask":I
    :cond_28
    return-object v0
.end method

.method protected blacklist createQueryCallWaitingResultMessage(I)Ljava/lang/CharSequence;
    .registers 5
    .param p1, "serviceClass"    # I

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    .line 477
    const v2, 0x104093a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 479
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x1

    .line 480
    .local v1, "classMask":I
    :goto_f
    const/16 v2, 0x200

    if-gt v1, v2, :cond_28

    .line 483
    and-int v2, v1, p1

    if-eqz v2, :cond_25

    .line 484
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    and-int v2, v1, p1

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->serviceClassToCFString(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 481
    :cond_25
    shl-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 488
    .end local v1    # "classMask":I
    :cond_28
    return-object v0
.end method

.method public blacklist getErrorMessage(Landroid/os/AsyncResult;)Ljava/lang/CharSequence;
    .registers 7
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 630
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v0, v0, Lcom/android/internal/telephony/CommandException;

    if-eqz v0, :cond_6f

    .line 631
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v0, Lcom/android/internal/telephony/CommandException;

    invoke-virtual {v0}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v0

    .line 634
    .local v0, "err":Lcom/android/internal/telephony/CommandException$Error;
    sget-object v1, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_25:Lcom/android/internal/telephony/CommandException$Error;

    const-string v2, "MtkGsmMmiCode"

    if-eq v0, v1, :cond_38

    sget-object v1, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_6:Lcom/android/internal/telephony/CommandException$Error;

    if-eq v0, v1, :cond_38

    sget-object v1, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_24:Lcom/android/internal/telephony/CommandException$Error;

    if-eq v0, v1, :cond_38

    sget-object v1, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_23:Lcom/android/internal/telephony/CommandException$Error;

    if-eq v0, v1, :cond_38

    sget-object v1, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_22:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v0, v1, :cond_25

    goto :goto_38

    .line 655
    :cond_25
    sget-object v1, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_5:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v0, v1, :cond_6f

    .line 656
    const-string v1, "getErrorMessage, OEM_ERROR_5 CALL_BARRED"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 657
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v2, 0x8050008

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    return-object v1

    .line 639
    :cond_38
    :goto_38
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->supportMdAutoSetupIms()Z

    move-result v1

    const v3, 0x1040649

    if-eqz v1, :cond_68

    .line 640
    const-string v1, "getErrorMessage, OEM_ERROR"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    .line 642
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkSuppServManager;->getSuppServHelper(I)Lcom/mediatek/internal/telephony/MtkSuppServHelper;

    move-result-object v1

    .line 643
    .local v1, "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    const/4 v2, 0x0

    .line 644
    .local v2, "errorMsg":Ljava/lang/String;
    if-eqz v1, :cond_67

    .line 645
    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/MtkSuppServHelper;->getXCAPErrorMessageFromSysProp(Lcom/android/internal/telephony/CommandException$Error;)Ljava/lang/String;

    move-result-object v2

    .line 646
    if-eqz v2, :cond_60

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_60

    .line 647
    return-object v2

    .line 649
    :cond_60
    iget-object v4, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    return-object v3

    .line 652
    .end local v1    # "ssHelper":Lcom/mediatek/internal/telephony/MtkSuppServHelper;
    .end local v2    # "errorMsg":Ljava/lang/String;
    :cond_67
    goto :goto_6f

    .line 653
    :cond_68
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    return-object v1

    .line 660
    .end local v0    # "err":Lcom/android/internal/telephony/CommandException$Error;
    :cond_6f
    :goto_6f
    invoke-super {p0, p1}, Lcom/android/internal/telephony/gsm/GsmMmiCode;->getErrorMessage(Landroid/os/AsyncResult;)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getScString()Ljava/lang/CharSequence;
    .registers 3

    .line 621
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSc:Ljava/lang/String;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSc:Ljava/lang/String;

    const-string v1, "300"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 622
    const-string v0, "Calling Name Presentation"

    return-object v0

    .line 624
    :cond_11
    invoke-super {p0}, Lcom/android/internal/telephony/gsm/GsmMmiCode;->getScString()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method blacklist handleCNAP(Ljava/lang/String;)V
    .registers 4
    .param p1, "cnapssMessage"    # Ljava/lang/String;

    .line 163
    const-string v0, "MtkGsmMmiCode"

    const-string v1, "processCode: is CNAP"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->isInterrogate()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 174
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x5

    invoke-virtual {p0, v1, p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->sendCNAP(Ljava/lang/String;Landroid/os/Message;)V

    .line 178
    return-void

    .line 176
    :cond_1a
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Invalid or Unsupported MMI Code"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist handleCOLP()V
    .registers 3

    .line 183
    const-string v0, "MtkGsmMmiCode"

    const-string v1, "processCode: is COLP"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->isInterrogate()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 185
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->supportMdAutoSetupIms()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 186
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0x9

    invoke-virtual {p0, v1, p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getCOLP(Landroid/os/Message;)V

    .line 187
    return-void

    .line 192
    :cond_21
    return-void

    .line 190
    :cond_22
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Invalid or Unsupported MMI Code"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist handleCOLR()V
    .registers 3

    .line 196
    const-string v0, "MtkGsmMmiCode"

    const-string v1, "processCode: is COLR"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->isInterrogate()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 198
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->supportMdAutoSetupIms()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 199
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0x8

    invoke-virtual {p0, v1, p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getCOLR(Landroid/os/Message;)V

    .line 200
    return-void

    .line 205
    :cond_21
    return-void

    .line 203
    :cond_22
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Invalid or Unsupported MMI Code"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist handleChangeBarringPassward()V
    .registers 11

    .line 210
    const-string v0, "MtkGsmMmiCode"

    const-string v1, "processCode: is Change PWD"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSib:Ljava/lang/String;

    .line 217
    .local v0, "oldPwd":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSic:Ljava/lang/String;

    .line 218
    .local v1, "newPwd":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->isActivate()Z

    move-result v2

    if-nez v2, :cond_20

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->isRegister()Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_20

    .line 259
    :cond_18
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Invalid or Unsupported MMI Code"

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 220
    :cond_20
    :goto_20
    const-string v2, "**"

    iput-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mAction:Ljava/lang/String;

    .line 222
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSia:Ljava/lang/String;

    if-nez v2, :cond_2c

    .line 224
    const-string v2, "AB"

    move-object v8, v2

    .local v2, "facility":Ljava/lang/String;
    goto :goto_33

    .line 226
    .end local v2    # "facility":Ljava/lang/String;
    :cond_2c
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSia:Ljava/lang/String;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->scToBarringFacility(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v8, v2

    .line 230
    .local v8, "facility":Ljava/lang/String;
    :goto_33
    const v2, 0x10406cd

    if-eqz v0, :cond_a3

    if-eqz v1, :cond_a3

    iget-object v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPwd:Ljava/lang/String;

    if-eqz v3, :cond_a3

    .line 231
    iget-object v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPwd:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v3, v4, :cond_9f

    .line 232
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_9f

    iget-object v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPwd:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v3, v4, :cond_5a

    goto :goto_9f

    .line 235
    :cond_5a
    const/4 v2, 0x0

    .line 236
    .local v2, "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    instance-of v3, v3, Lcom/android/internal/telephony/imsphone/ImsPhone;

    if-eqz v3, :cond_70

    .line 237
    iget-object v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    move-object v2, v3

    check-cast v2, Lcom/android/internal/telephony/imsphone/ImsPhone;

    move-object v9, v2

    goto :goto_71

    .line 236
    :cond_70
    move-object v9, v2

    .line 240
    .end local v2    # "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    .local v9, "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    :goto_71
    const/4 v2, 0x1

    if-eqz v9, :cond_8d

    invoke-virtual {v9}, Lcom/android/internal/telephony/imsphone/ImsPhone;->isInCall()Z

    move-result v3

    if-eqz v3, :cond_8d

    .line 241
    invoke-virtual {p0, v2, p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 242
    .local v2, "msg":Landroid/os/Message;
    new-instance v3, Lcom/android/internal/telephony/CommandException;

    sget-object v4, Lcom/android/internal/telephony/CommandException$Error;->GENERIC_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v3, v4}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    .line 244
    .local v3, "ce":Lcom/android/internal/telephony/CommandException;
    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 245
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 246
    .end local v2    # "msg":Landroid/os/Message;
    .end local v3    # "ce":Lcom/android/internal/telephony/CommandException;
    goto :goto_9e

    .line 250
    :cond_8d
    iget-object v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v3, v3, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPwd:Ljava/lang/String;

    .line 251
    invoke-virtual {p0, v2, p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    .line 250
    move-object v2, v3

    move-object v3, v8

    move-object v4, v0

    move-object v5, v1

    invoke-virtual/range {v2 .. v7}, Lcom/mediatek/internal/telephony/MtkRIL;->changeBarringPassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 253
    .end local v9    # "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    :goto_9e
    goto :goto_a6

    .line 233
    :cond_9f
    :goto_9f
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->handlePasswordError(I)V

    goto :goto_a6

    .line 256
    :cond_a3
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->handlePasswordError(I)V

    .line 261
    :goto_a6
    return-void
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 270
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_50

    .line 309
    :pswitch_5
    invoke-super {p0, p1}, Lcom/android/internal/telephony/gsm/GsmMmiCode;->handleMessage(Landroid/os/Message;)V

    goto :goto_4e

    .line 293
    :pswitch_9
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 294
    .local v0, "ar":Landroid/os/AsyncResult;
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->onGetColpComplete(Landroid/os/AsyncResult;)V

    .line 295
    goto :goto_4e

    .line 298
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :pswitch_11
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 299
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->onGetColrComplete(Landroid/os/AsyncResult;)V

    .line 300
    goto :goto_4e

    .line 277
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :pswitch_19
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 283
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_3a

    iget v1, p1, Landroid/os/Message;->arg1:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3a

    .line 284
    iget v1, p1, Landroid/os/Message;->arg2:I

    if-ne v1, v2, :cond_2c

    move v1, v2

    goto :goto_2d

    :cond_2c
    const/4 v1, 0x0

    .line 285
    .local v1, "cffEnabled":Z
    :goto_2d
    iget-object v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mDialingNumber:Ljava/lang/String;

    invoke-virtual {v3, v2, v1, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 286
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->saveTimeSlot([J)V

    .line 289
    .end local v1    # "cffEnabled":Z
    :cond_3a
    invoke-virtual {p0, p1, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->onSetComplete(Landroid/os/Message;Landroid/os/AsyncResult;)V

    .line 290
    goto :goto_4e

    .line 303
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :pswitch_3e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 304
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->onQueryComplete(Landroid/os/AsyncResult;)V

    .line 305
    goto :goto_4e

    .line 272
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :pswitch_46
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 273
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    invoke-virtual {p0, p1, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->onSetComplete(Landroid/os/Message;Landroid/os/AsyncResult;)V

    .line 274
    nop

    .line 312
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :goto_4e
    return-void

    nop

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_46
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_3e
        :pswitch_19
        :pswitch_5
        :pswitch_11
        :pswitch_9
    .end packed-switch
.end method

.method protected blacklist isExtensionCode(Ljava/lang/String;)Z
    .registers 3
    .param p1, "sc"    # Ljava/lang/String;

    .line 134
    const-string v0, "300"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->isInterrogate()Z

    move-result v0

    if-nez v0, :cond_29

    .line 135
    :cond_e
    const-string v0, "76"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 136
    const-string v0, "77"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 137
    const-string v0, "03"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_29

    .line 140
    :cond_27
    const/4 v0, 0x0

    return v0

    .line 138
    :cond_29
    :goto_29
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist onQueryCfComplete(Landroid/os/AsyncResult;)V
    .registers 15
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->getScString()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 377
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    iget-object v2, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_16

    .line 380
    invoke-super {p0, p1}, Lcom/android/internal/telephony/gsm/GsmMmiCode;->onQueryCfComplete(Landroid/os/AsyncResult;)V

    .line 381
    return-void

    .line 385
    :cond_16
    iget-object v2, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [Lcom/android/internal/telephony/CallForwardInfo;

    .line 387
    .local v2, "infos":[Lcom/android/internal/telephony/CallForwardInfo;
    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, "MtkGsmMmiCode"

    const/4 v6, 0x1

    if-eqz v2, :cond_9b

    array-length v7, v2

    if-nez v7, :cond_26

    goto/16 :goto_9b

    .line 397
    :cond_26
    new-instance v7, Landroid/text/SpannableStringBuilder;

    invoke-direct {v7}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 405
    .local v7, "tb":Landroid/text/SpannableStringBuilder;
    const/4 v8, 0x1

    .line 406
    .local v8, "serviceClassMask":I
    :goto_2c
    const/16 v9, 0x200

    if-gt v8, v9, :cond_97

    .line 408
    const/16 v10, 0x100

    if-ne v8, v10, :cond_35

    goto :goto_94

    .line 410
    :cond_35
    const-string v10, "call_forwarding_ussd_show_video_response"

    invoke-direct {p0, v10}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_45

    if-ne v8, v9, :cond_45

    .line 413
    const-string v9, "ignore video serviceClassMask"

    invoke-static {v5, v9}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    goto :goto_94

    .line 419
    :cond_45
    iget-object v9, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    if-eqz v9, :cond_5b

    iget-object v9, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v9}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getCarrierId()I

    move-result v9

    const/16 v10, 0x77a

    if-ne v9, v10, :cond_5b

    if-eq v8, v6, :cond_5b

    .line 421
    const-string v9, "just filter voice serviceClassMask"

    invoke-static {v5, v9}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    goto :goto_94

    .line 426
    :cond_5b
    const/4 v9, 0x0

    .local v9, "i":I
    array-length v10, v2

    .local v10, "s":I
    :goto_5d
    if-ge v9, v10, :cond_94

    .line 427
    aget-object v11, v2, v9

    iget v11, v11, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    and-int/2addr v11, v8

    if-eqz v11, :cond_91

    .line 428
    aget-object v11, v2, v9

    invoke-virtual {p0, v11, v8}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->makeCFQueryResultMessage(Lcom/android/internal/telephony/CallForwardInfo;I)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 429
    invoke-virtual {v7, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 432
    aget-object v11, v2, v9

    iget v11, v11, Lcom/android/internal/telephony/CallForwardInfo;->reason:I

    if-nez v11, :cond_91

    aget-object v11, v2, v9

    iget v11, v11, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    and-int/2addr v11, v8

    if-ne v11, v6, :cond_91

    .line 435
    iget-object v11, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    if-eqz v11, :cond_91

    .line 436
    iget-object v11, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    aget-object v12, v2, v9

    iget v12, v12, Lcom/android/internal/telephony/CallForwardInfo;->status:I

    if-ne v12, v6, :cond_8d

    move v12, v6

    goto :goto_8e

    :cond_8d
    move v12, v4

    :goto_8e
    invoke-virtual {v11, v6, v12, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 426
    :cond_91
    add-int/lit8 v9, v9, 0x1

    goto :goto_5d

    .line 407
    .end local v9    # "i":I
    .end local v10    # "s":I
    :cond_94
    :goto_94
    shl-int/lit8 v8, v8, 0x1

    goto :goto_2c

    .line 443
    .end local v8    # "serviceClassMask":I
    :cond_97
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_b0

    .line 389
    .end local v7    # "tb":Landroid/text/SpannableStringBuilder;
    :cond_9b
    :goto_9b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v7, 0x1040938

    invoke-virtual {v1, v7}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 392
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    if-eqz v1, :cond_b0

    .line 393
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1, v6, v4, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 446
    :cond_b0
    :goto_b0
    sget-object v1, Lcom/android/internal/telephony/MmiCode$State;->COMPLETE:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 449
    .end local v2    # "infos":[Lcom/android/internal/telephony/CallForwardInfo;
    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mMessage:Ljava/lang/CharSequence;

    .line 450
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onQueryCfComplete: mmi="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v1, p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->onMMIDone(Lcom/android/internal/telephony/MmiCode;)V

    .line 452
    return-void
.end method

.method protected blacklist onQueryComplete(Landroid/os/AsyncResult;)V
    .registers 6
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 456
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->getScString()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 457
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 459
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_54

    .line 460
    iget-object v1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [I

    .line 461
    .local v1, "ints":[I
    array-length v2, v1

    if-eqz v2, :cond_54

    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSc:Ljava/lang/String;

    const-string v3, "300"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_54

    .line 463
    const/4 v2, 0x0

    aget v2, v1, v2

    const/4 v3, 0x1

    aget v3, v1, v3

    invoke-direct {p0, v2, v3}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->createQueryCnapResultMessage(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 464
    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mMessage:Ljava/lang/CharSequence;

    .line 465
    sget-object v2, Lcom/android/internal/telephony/MmiCode$State;->COMPLETE:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 466
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onQueryComplete_CNAP: mmi="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MtkGsmMmiCode"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v2, p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->onMMIDone(Lcom/android/internal/telephony/MmiCode;)V

    .line 468
    return-void

    .line 471
    .end local v1    # "ints":[I
    :cond_54
    invoke-super {p0, p1}, Lcom/android/internal/telephony/gsm/GsmMmiCode;->onQueryComplete(Landroid/os/AsyncResult;)V

    .line 472
    return-void
.end method

.method protected blacklist onSetComplete(Landroid/os/Message;Landroid/os/AsyncResult;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "ar"    # Landroid/os/AsyncResult;

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->getScString()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 317
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    iget-object v1, p2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_50

    .line 320
    sget-object v1, Lcom/android/internal/telephony/MmiCode$State;->FAILED:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 321
    iget-object v1, p2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v1, v1, Lcom/android/internal/telephony/CommandException;

    if-eqz v1, :cond_50

    .line 322
    iget-object v1, p2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/internal/telephony/CommandException;

    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v1

    .line 323
    .local v1, "err":Lcom/android/internal/telephony/CommandException$Error;
    sget-object v2, Lcom/android/internal/telephony/CommandException$Error;->REQUEST_NOT_SUPPORTED:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v1, v2, :cond_50

    .line 324
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSc:Ljava/lang/String;

    const-string v3, "31"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3c

    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSc:Ljava/lang/String;

    const-string v3, "30"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 328
    :cond_3c
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v3, 0x1040649

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 329
    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mMessage:Ljava/lang/CharSequence;

    .line 330
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPhone:Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v2, p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->onMMIDone(Lcom/android/internal/telephony/MmiCode;)V

    .line 331
    return-void

    .line 336
    .end local v1    # "err":Lcom/android/internal/telephony/CommandException$Error;
    :cond_50
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/gsm/GsmMmiCode;->onSetComplete(Landroid/os/Message;Landroid/os/AsyncResult;)V

    .line 337
    return-void
.end method

.method protected blacklist processExtensionCode()V
    .registers 3

    .line 145
    const-string v0, "MtkGsmMmiCode"

    const-string v1, "processExtensionCode"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSc:Ljava/lang/String;

    const-string v1, "300"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 147
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPoundString:Ljava/lang/String;

    if-eqz v0, :cond_1b

    .line 148
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mPoundString:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->handleCNAP(Ljava/lang/String;)V

    goto :goto_4c

    .line 150
    :cond_1b
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Invalid or Unsupported MMI Code"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 152
    :cond_23
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSc:Ljava/lang/String;

    const-string v1, "76"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 153
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->handleCOLP()V

    goto :goto_4c

    .line 154
    :cond_31
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSc:Ljava/lang/String;

    const-string v1, "77"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 155
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->handleCOLR()V

    goto :goto_4c

    .line 156
    :cond_3f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mSc:Ljava/lang/String;

    const-string v1, "03"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 157
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->handleChangeBarringPassward()V

    .line 159
    :cond_4c
    :goto_4c
    return-void
.end method

.method protected blacklist serviceClassToCFString(I)Ljava/lang/CharSequence;
    .registers 4
    .param p1, "serviceClass"    # I

    .line 346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "serviceClassToCFString, serviceClass = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmMmiCode"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    sparse-switch p1, :sswitch_data_2a

    .line 352
    invoke-super {p0, p1}, Lcom/android/internal/telephony/gsm/GsmMmiCode;->serviceClassToCFString(I)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0

    .line 350
    :sswitch_20
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmMmiCode;->mContext:Landroid/content/Context;

    const v1, 0x8050044

    invoke-virtual {v0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0

    :sswitch_data_2a
    .sparse-switch
        0x100 -> :sswitch_20
        0x200 -> :sswitch_20
    .end sparse-switch
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 665
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MtkGsmMmiCode <"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 667
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-super {p0}, Lcom/android/internal/telephony/gsm/GsmMmiCode;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 668
    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 669
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
