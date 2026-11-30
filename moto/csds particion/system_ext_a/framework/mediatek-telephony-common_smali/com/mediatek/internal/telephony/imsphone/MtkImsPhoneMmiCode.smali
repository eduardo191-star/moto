.class public final Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;
.super Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;
.source "MtkImsPhoneMmiCode.java"


# static fields
.field private static final blacklist DIALOG_DISPLAY_TIME:I = 0x3e8

.field static final blacklist LOG_TAG:Ljava/lang/String; = "MtkImsPhoneMmiCode"

.field private static final blacklist SC_CFNotRegister:Ljava/lang/String; = "68"

.field private static final blacklist SENLOG:Z

.field static blacklist sFac:Ljava/util/regex/Pattern;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 109
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "user"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->SENLOG:Z

    .line 120
    const-string v0, "^\\#\\d+\\#[^*]+\\*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->sFac:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/imsphone/ImsPhone;)V
    .registers 2
    .param p1, "phone"    # Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 126
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;-><init>(Lcom/android/internal/telephony/imsphone/ImsPhone;)V

    .line 127
    return-void
.end method

.method private blacklist createQueryCallBarringResultMessage(I)Ljava/lang/CharSequence;
    .registers 5
    .param p1, "serviceClass"    # I

    .line 348
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mContext:Landroid/content/Context;

    .line 349
    const v2, 0x104093a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 351
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v1, 0x1

    .local v1, "classMask":I
    :goto_f
    const/16 v2, 0x200

    if-gt v1, v2, :cond_28

    .line 352
    and-int v2, v1, p1

    if-eqz v2, :cond_25

    .line 353
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 354
    and-int v2, v1, p1

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->serviceClassToCFString(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 351
    :cond_25
    shl-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 357
    .end local v1    # "classMask":I
    :cond_28
    return-object v0
.end method

.method private blacklist getBooleanCarrierConfig(Ljava/lang/String;)Z
    .registers 5
    .param p1, "key"    # Ljava/lang/String;

    .line 230
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mContext:Landroid/content/Context;

    .line 231
    const-string v1, "carrier_config"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 232
    .local v0, "ConfigManager":Landroid/telephony/CarrierConfigManager;
    const/4 v1, 0x0

    .line 233
    .local v1, "b":Landroid/os/PersistableBundle;
    if-eqz v0, :cond_17

    .line 235
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getSubId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v1

    .line 237
    :cond_17
    if-eqz v1, :cond_1e

    .line 238
    invoke-virtual {v1, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    return v2

    .line 241
    :cond_1e
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    return v2
.end method

.method private blacklist handleGeneralError()V
    .registers 4

    .line 475
    sget-object v0, Lcom/android/internal/telephony/MmiCode$State;->FAILED:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->getScString()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 477
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 478
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mContext:Landroid/content/Context;

    const v2, 0x1040649

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 480
    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mMessage:Ljava/lang/CharSequence;

    .line 481
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v1, p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->onMMIDone(Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;)V

    .line 482
    return-void
.end method

.method private static blacklist isFacFormatNumber(Ljava/lang/String;)Z
    .registers 3
    .param p0, "dialString"    # Ljava/lang/String;

    .line 491
    sget-object v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->sFac:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 492
    .local v0, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    return v1
.end method

.method public static blacklist isServiceCodeCallForwardingEx(Ljava/lang/String;)Z
    .registers 2
    .param p0, "sc"    # Ljava/lang/String;

    .line 462
    if-eqz p0, :cond_c

    const-string v0, "68"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private blacklist removeLastErrorCode(Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 7
    .param p1, "str"    # Ljava/lang/CharSequence;

    .line 453
    const-string v0, ""

    .line 454
    .local v0, "result":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->reverse()Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 455
    .local v1, "reverse":Ljava/lang/String;
    const-string v2, "\\)[0-9]{5}\\("

    .line 456
    .local v2, "pattern":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, ""

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->reverse()Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 457
    return-object v0
.end method

.method public static blacklist scToCallForwardReasonEx(Ljava/lang/String;)I
    .registers 3
    .param p0, "sc"    # Ljava/lang/String;

    .line 467
    const-string v0, "68"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 468
    const/4 v0, 0x6

    return v0

    .line 470
    :cond_a
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "scToCallForwardReasonEx: invalid call forward sc"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected static blacklist siToServiceClass(Ljava/lang/String;)I
    .registers 3
    .param p0, "si"    # Ljava/lang/String;

    .line 131
    invoke-static {p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;->siToServiceClass(Ljava/lang/String;)I

    move-result v0

    .line 133
    .local v0, "sc":I
    const/16 v1, 0x10

    if-ne v0, v1, :cond_a

    .line 134
    add-int/lit16 v0, v0, 0x200

    .line 137
    :cond_a
    return v0
.end method

.method private blacklist supportMdAutoSetupIms()Z
    .registers 4

    .line 221
    const/4 v0, 0x0

    .line 222
    .local v0, "r":Z
    const-string v1, "ro.vendor.md_auto_setup_ims"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 223
    const/4 v0, 0x1

    .line 225
    :cond_10
    return v0
.end method


# virtual methods
.method protected blacklist getErrorMessage(Landroid/os/AsyncResult;)Ljava/lang/CharSequence;
    .registers 6
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 436
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v0, v0, Lcom/android/internal/telephony/CommandException;

    if-eqz v0, :cond_3b

    .line 437
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v0, Lcom/android/internal/telephony/CommandException;

    .line 438
    .local v0, "err":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v0}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 439
    .local v1, "errorMsg":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v2

    sget-object v3, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_1:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v2, v3, :cond_3b

    .line 440
    if-eqz v1, :cond_3b

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3b

    .line 443
    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->removeLastErrorCode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 444
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getErrorMessage, errorMsg = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MtkImsPhoneMmiCode"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    return-object v1

    .line 449
    .end local v0    # "err":Lcom/android/internal/telephony/CommandException;
    .end local v1    # "errorMsg":Ljava/lang/String;
    :cond_3b
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;->getErrorMessage(Landroid/os/AsyncResult;)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getImsErrorMessage(Landroid/os/AsyncResult;)Ljava/lang/CharSequence;
    .registers 7
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 419
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v0, Lcom/android/ims/ImsException;

    .line 421
    .local v0, "error":Lcom/android/ims/ImsException;
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->getMmiErrorMessage(Landroid/os/AsyncResult;)Ljava/lang/CharSequence;

    move-result-object v1

    move-object v2, v1

    .local v2, "errorMessage":Ljava/lang/CharSequence;
    if-eqz v1, :cond_c

    .line 422
    return-object v2

    .line 423
    :cond_c
    invoke-virtual {v0}, Lcom/android/ims/ImsException;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_33

    .line 426
    invoke-virtual {v0}, Lcom/android/ims/ImsException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->removeLastErrorCode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 427
    .local v1, "errorMsg":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getImsErrorMessage, errorMsg = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MtkImsPhoneMmiCode"

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    return-object v1

    .line 430
    .end local v1    # "errorMsg":Ljava/lang/String;
    :cond_33
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->getErrorMessage(Landroid/os/AsyncResult;)Ljava/lang/CharSequence;

    move-result-object v1

    return-object v1
.end method

.method public blacklist getMmiErrorMessage(Landroid/os/AsyncResult;)Ljava/lang/CharSequence;
    .registers 6
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 379
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;->getMmiErrorMessage(Landroid/os/AsyncResult;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 380
    .local v0, "errorMessage":Ljava/lang/CharSequence;
    if-nez v0, :cond_5a

    .line 381
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mContext:Landroid/content/Context;

    const v2, 0x1040649

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    .line 382
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v1, v1, Lcom/android/ims/ImsException;

    if-eqz v1, :cond_33

    .line 383
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/ims/ImsException;

    invoke-virtual {v1}, Lcom/android/ims/ImsException;->getCode()I

    move-result v1

    packed-switch v1, :pswitch_data_5c

    .line 393
    goto :goto_5a

    .line 385
    :pswitch_21
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/ims/ImsException;

    .line 386
    .local v1, "error":Lcom/android/ims/ImsException;
    invoke-virtual {v1}, Lcom/android/ims/ImsException;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 387
    .local v2, "errorMsg":Ljava/lang/String;
    if-eqz v2, :cond_5a

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5a

    .line 388
    move-object v0, v2

    goto :goto_5a

    .line 395
    .end local v1    # "error":Lcom/android/ims/ImsException;
    .end local v2    # "errorMsg":Ljava/lang/String;
    :cond_33
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v1, v1, Lcom/android/internal/telephony/CommandException;

    if-eqz v1, :cond_5a

    .line 396
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v1, Lcom/android/internal/telephony/CommandException;

    .line 397
    .local v1, "err":Lcom/android/internal/telephony/CommandException;
    sget-object v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode$1;->$SwitchMap$com$android$internal$telephony$CommandException$Error:[I

    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/CommandException$Error;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_62

    goto :goto_5a

    .line 402
    :pswitch_4d
    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 403
    .restart local v2    # "errorMsg":Ljava/lang/String;
    if-eqz v2, :cond_5a

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5a

    .line 404
    move-object v0, v2

    .line 414
    .end local v1    # "err":Lcom/android/internal/telephony/CommandException;
    .end local v2    # "errorMsg":Ljava/lang/String;
    :cond_5a
    :goto_5a
    return-object v0

    nop

    :pswitch_data_5c
    .packed-switch 0xf009
        :pswitch_21
    .end packed-switch

    :pswitch_data_62
    .packed-switch 0x1
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
        :pswitch_4d
    .end packed-switch
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 185
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_6a

    .line 214
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;->handleMessage(Landroid/os/Message;)V

    goto :goto_68

    .line 187
    :pswitch_9
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 194
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_64

    iget v1, p1, Landroid/os/Message;->arg1:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_64

    .line 195
    iget v1, p1, Landroid/os/Message;->arg2:I

    if-ne v1, v2, :cond_1c

    move v1, v2

    goto :goto_1d

    :cond_1c
    const/4 v1, 0x0

    .line 197
    .local v1, "cffEnabled":Z
    :goto_1d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_SET_CFF_COMPLETE: cffEnabled:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mDialingNumber="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mDialingNumber:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mIccRecords="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "MtkImsPhoneMmiCode"

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-object v3, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    if-eqz v3, :cond_64

    .line 201
    iget-object v3, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    iget-object v3, v3, Lcom/android/internal/telephony/imsphone/ImsPhone;->mDefaultPhone:Lcom/android/internal/telephony/Phone;

    check-cast v3, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mDialingNumber:Ljava/lang/String;

    invoke-virtual {v3, v2, v1, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 204
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    check-cast v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhone;->saveTimeSlot([J)V

    .line 209
    .end local v1    # "cffEnabled":Z
    :cond_64
    invoke-virtual {p0, p1, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->onSetComplete(Landroid/os/Message;Landroid/os/AsyncResult;)V

    .line 210
    nop

    .line 217
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :goto_68
    return-void

    nop

    :pswitch_data_6a
    .packed-switch 0x4
        :pswitch_9
    .end packed-switch
.end method

.method protected blacklist isFacToDial(Ljava/lang/String;)Z
    .registers 10
    .param p1, "dialString"    # Ljava/lang/String;

    .line 502
    invoke-static {p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->isFacFormatNumber(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 505
    return v1

    .line 507
    :cond_8
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 508
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "carrier_config"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 509
    .local v0, "configManager":Landroid/telephony/CarrierConfigManager;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getSubId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v2

    .line 510
    .local v2, "b":Landroid/os/PersistableBundle;
    if-eqz v2, :cond_41

    .line 511
    const-string v3, "feature_access_codes_string_array"

    invoke-virtual {v2, v3}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 513
    .local v3, "dialFacList":[Ljava/lang/String;
    invoke-static {v3}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_41

    .line 514
    array-length v4, v3

    move v5, v1

    :goto_30
    if-ge v5, v4, :cond_41

    aget-object v6, v3, v5

    .line 515
    .local v6, "fac":Ljava/lang/String;
    iget-object v7, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3e

    .line 516
    const/4 v1, 0x1

    return v1

    .line 514
    .end local v6    # "fac":Ljava/lang/String;
    :cond_3e
    add-int/lit8 v5, v5, 0x1

    goto :goto_30

    .line 521
    .end local v3    # "dialFacList":[Ljava/lang/String;
    :cond_41
    return v1
.end method

.method public blacklist isSupportedOverImsPhone()Z
    .registers 8

    .line 143
    const-string v0, "MtkImsPhoneMmiCode"

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->isShortCode()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_a

    return v2

    .line 145
    :cond_a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->isServiceCodeCallForwarding(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_aa

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    .line 146
    invoke-static {v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->isServiceCodeCallBarring(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_aa

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    if-eqz v1, :cond_29

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    .line 147
    const-string v4, "43"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_aa

    :cond_29
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    const-string v4, "31"

    if-eqz v1, :cond_37

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    .line 148
    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_aa

    :cond_37
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    const-string v5, "30"

    if-eqz v1, :cond_45

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    .line 149
    invoke-virtual {v1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_aa

    :cond_45
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    if-eqz v1, :cond_53

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    .line 150
    const-string v6, "77"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_aa

    :cond_53
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    if-eqz v1, :cond_61

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    .line 151
    const-string v6, "76"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_aa

    :cond_61
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    if-eqz v1, :cond_6f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    .line 152
    const-string v6, "156"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_aa

    :cond_6f
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    if-eqz v1, :cond_7e

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    .line 153
    const-string v6, "157"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7e

    goto :goto_aa

    .line 170
    :cond_7e
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->isPinPukCommand()Z

    move-result v0

    if-nez v0, :cond_a9

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    if-eqz v0, :cond_a3

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    .line 172
    const-string v1, "03"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a9

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a9

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a3

    goto :goto_a9

    .line 174
    :cond_a3
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPoundString:Ljava/lang/String;

    if-eqz v0, :cond_a8

    return v2

    .line 176
    :cond_a8
    return v3

    .line 173
    :cond_a9
    :goto_a9
    return v3

    .line 154
    :cond_aa
    :goto_aa
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->supportMdAutoSetupIms()Z

    move-result v1

    if-eqz v1, :cond_df

    .line 156
    :try_start_b0
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSib:Ljava/lang/String;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->siToServiceClass(Ljava/lang/String;)I

    move-result v1

    .line 157
    .local v1, "serviceClass":I
    and-int/lit8 v4, v1, 0x1

    if-nez v4, :cond_c2

    and-int/lit16 v4, v1, 0x200

    if-nez v4, :cond_c2

    if-nez v1, :cond_c1

    goto :goto_c2

    .line 164
    :cond_c1
    return v3

    .line 160
    :cond_c2
    :goto_c2
    const-string v4, "isSupportedOverImsPhone(), return true!"

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c7
    .catch Ljava/lang/RuntimeException; {:try_start_b0 .. :try_end_c7} :catch_c8

    .line 161
    return v2

    .line 165
    .end local v1    # "serviceClass":I
    :catch_c8
    move-exception v1

    .line 166
    .local v1, "exc":Ljava/lang/RuntimeException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid service class "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    .end local v1    # "exc":Ljava/lang/RuntimeException;
    :cond_df
    return v3
.end method

.method protected blacklist isVoiceUnconditionalForwarding(II)Z
    .registers 4
    .param p1, "reason"    # I
    .param p2, "serviceClass"    # I

    .line 530
    invoke-static {p1, p2}, Lcom/android/internal/telephony/gsm/GsmMmiCode;->isVoiceUnconditionalForwarding(II)Z

    move-result v0

    return v0
.end method

.method protected blacklist onQueryCfComplete(Landroid/os/AsyncResult;)V
    .registers 12
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->getScString()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 249
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    iget-object v2, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_16

    .line 252
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;->onQueryCfComplete(Landroid/os/AsyncResult;)V

    .line 253
    return-void

    .line 257
    :cond_16
    iget-object v2, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [Lcom/android/internal/telephony/CallForwardInfo;

    .line 259
    .local v2, "infos":[Lcom/android/internal/telephony/CallForwardInfo;
    const/4 v3, 0x1

    const-string v4, "MtkImsPhoneMmiCode"

    if-eqz v2, :cond_9c

    array-length v5, v2

    if-nez v5, :cond_24

    goto/16 :goto_9c

    .line 269
    :cond_24
    new-instance v5, Landroid/text/SpannableStringBuilder;

    invoke-direct {v5}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 277
    .local v5, "tb":Landroid/text/SpannableStringBuilder;
    const/4 v6, 0x1

    .line 278
    .local v6, "serviceClassMask":I
    :goto_2a
    const/16 v7, 0x200

    if-gt v6, v7, :cond_98

    .line 280
    const/16 v8, 0x100

    if-ne v6, v8, :cond_33

    goto :goto_95

    .line 282
    :cond_33
    const-string v8, "call_forwarding_ussd_show_video_response"

    invoke-direct {p0, v8}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_43

    if-ne v6, v7, :cond_43

    .line 285
    const-string v7, "ignore video serviceClassMask"

    invoke-static {v4, v7}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    goto :goto_95

    .line 291
    :cond_43
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "carrierid: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    if-eqz v8, :cond_59

    iget-object v8, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v8}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getCarrierId()I

    move-result v8

    goto :goto_5a

    :cond_59
    const/4 v8, -0x1

    :goto_5a
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    iget-object v7, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    if-eqz v7, :cond_7b

    iget-object v7, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v7}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getCarrierId()I

    move-result v7

    const/16 v8, 0x77a

    if-ne v7, v8, :cond_7b

    if-eq v6, v3, :cond_7b

    .line 294
    const-string v7, "just filter voice serviceClassMask"

    invoke-static {v4, v7}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    goto :goto_95

    .line 299
    :cond_7b
    const/4 v7, 0x0

    .local v7, "i":I
    array-length v8, v2

    .local v8, "s":I
    :goto_7d
    if-ge v7, v8, :cond_95

    .line 300
    aget-object v9, v2, v7

    iget v9, v9, Lcom/android/internal/telephony/CallForwardInfo;->serviceClass:I

    and-int/2addr v9, v6

    if-eqz v9, :cond_92

    .line 301
    aget-object v9, v2, v7

    invoke-virtual {p0, v9, v6}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->makeCFQueryResultMessage(Lcom/android/internal/telephony/CallForwardInfo;I)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 303
    invoke-virtual {v5, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 299
    :cond_92
    add-int/lit8 v7, v7, 0x1

    goto :goto_7d

    .line 279
    .end local v7    # "i":I
    .end local v8    # "s":I
    :cond_95
    :goto_95
    shl-int/lit8 v6, v6, 0x1

    goto :goto_2a

    .line 307
    .end local v6    # "serviceClassMask":I
    :cond_98
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_b3

    .line 261
    .end local v5    # "tb":Landroid/text/SpannableStringBuilder;
    :cond_9c
    :goto_9c
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mContext:Landroid/content/Context;

    const v5, 0x1040938

    invoke-virtual {v1, v5}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 264
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    if-eqz v1, :cond_b3

    .line 265
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v1, v3, v5, v6}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setVoiceCallForwardingFlag(IZLjava/lang/String;)V

    .line 310
    :cond_b3
    :goto_b3
    sget-object v1, Lcom/android/internal/telephony/MmiCode$State;->COMPLETE:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 313
    .end local v2    # "infos":[Lcom/android/internal/telephony/CallForwardInfo;
    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mMessage:Ljava/lang/CharSequence;

    .line 314
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onQueryCfComplete: mmi="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v1, p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->onMMIDone(Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;)V

    .line 316
    return-void
.end method

.method protected blacklist onSuppSvcQueryComplete(Landroid/os/AsyncResult;)V
    .registers 7
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 323
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mSc:Ljava/lang/String;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->isServiceCodeCallBarring(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_68

    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_68

    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    instance-of v0, v0, Landroid/os/Bundle;

    if-nez v0, :cond_68

    .line 325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->getScString()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 326
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    const-string v1, "onSuppSvcQueryComplete: Received Call Barring Response."

    const-string v2, "MtkImsPhoneMmiCode"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    iget-object v1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [I

    .line 331
    .local v1, "cbInfos":[I
    const/4 v3, 0x0

    aget v4, v1, v3

    if-nez v4, :cond_3d

    .line 332
    iget-object v3, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mContext:Landroid/content/Context;

    const v4, 0x1040938

    invoke-virtual {v3, v4}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    goto :goto_46

    .line 335
    :cond_3d
    aget v3, v1, v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->createQueryCallBarringResultMessage(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 338
    :goto_46
    sget-object v3, Lcom/android/internal/telephony/MmiCode$State;->COMPLETE:Lcom/android/internal/telephony/MmiCode$State;

    iput-object v3, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mState:Lcom/android/internal/telephony/MmiCode$State;

    .line 339
    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mMessage:Ljava/lang/CharSequence;

    .line 340
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onSuppSvcQueryComplete mmi="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v2, p0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->onMMIDone(Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;)V

    .line 342
    return-void

    .line 344
    .end local v0    # "sb":Ljava/lang/StringBuilder;
    .end local v1    # "cbInfos":[I
    :cond_68
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;->onSuppSvcQueryComplete(Landroid/os/AsyncResult;)V

    .line 345
    return-void
.end method

.method protected blacklist serviceClassToCFString(I)Ljava/lang/CharSequence;
    .registers 4
    .param p1, "serviceClass"    # I

    .line 367
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "serviceClassToCFString, serviceClass = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsPhoneMmiCode"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    sparse-switch p1, :sswitch_data_2a

    .line 373
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;->serviceClassToCFString(I)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0

    .line 371
    :sswitch_20
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneMmiCode;->mContext:Landroid/content/Context;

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

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MtkImsPhoneMmiCode <"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 537
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneMmiCode;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 538
    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 539
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
