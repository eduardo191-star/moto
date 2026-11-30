.class public Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;
.super Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;
.source "MtkGsmSMSDispatcher.java"


# static fields
.field private static final blacklist ENG:Z

.field protected static final blacklist EVENT_COPY_TEXT_MESSAGE_DONE:I = 0x6a

.field private static final blacklist EVENT_SEND_SMS_AFTER_SET_LOC:I = 0x1e

.field protected static blacklist MSG_REF_NUM:Ljava/lang/String; = null

.field protected static blacklist PDU_SIZE:Ljava/lang/String; = null

.field private static final blacklist TAG:Ljava/lang/String; = "MtkGsmSMSDispatcher"

.field private static final blacklist TIME_SEND_SMS_AFTER_SET_LOC:I = 0x1388


# instance fields
.field private blacklist mEncodingType:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist mLock:Ljava/lang/Object;

.field private blacklist mOriginalPort:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mStorageAvailable:Z

.field private blacklist mSuccess:Z

.field protected blacklist messageCountNeedCopy:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 123
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->ENG:Z

    .line 152
    const-string v0, "pdu_size"

    sput-object v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->PDU_SIZE:Ljava/lang/String;

    .line 153
    const-string v0, "msg_ref_num"

    sput-object v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->MSG_REF_NUM:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;)V
    .registers 7
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "smsDispatchersController"    # Lcom/android/internal/telephony/SmsDispatchersController;
    .param p3, "gsmInboundSmsHandler"    # Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    .line 161
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/SmsDispatchersController;Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;)V

    .line 130
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mStorageAvailable:Z

    .line 132
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mSuccess:Z

    .line 135
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->messageCountNeedCopy:I

    .line 136
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mLock:Ljava/lang/Object;

    .line 138
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher$1;-><init>(Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mOriginalPort:Ljava/lang/ThreadLocal;

    .line 145
    new-instance v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher$2;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher$2;-><init>(Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    .line 162
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/uicc/UiccController;->unregisterForIccChanged(Landroid/os/Handler;)V

    .line 163
    new-instance v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 164
    .local v0, "phoneId":Ljava/lang/Integer;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    const/16 v2, 0xf

    invoke-virtual {v1, p0, v2, v0}, Lcom/android/internal/telephony/uicc/UiccController;->registerForIccChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 165
    const-string v1, "MtkGsmSMSDispatcher"

    const-string v2, "MtkGsmSMSDispatcher created"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    return-void
.end method

.method private blacklist getUiccControllerPhoneId(Landroid/os/Message;)Ljava/lang/Integer;
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 264
    new-instance v0, Ljava/lang/Integer;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 266
    .local v0, "phoneId":Ljava/lang/Integer;
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 267
    .local v1, "ar":Landroid/os/AsyncResult;
    if-eqz v1, :cond_17

    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    instance-of v2, v2, Ljava/lang/Integer;

    if-eqz v2, :cond_17

    .line 268
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    move-object v0, v2

    check-cast v0, Ljava/lang/Integer;

    .line 270
    :cond_17
    return-object v0
.end method

.method private blacklist isValidSmsAddress(Ljava/lang/String;)Z
    .registers 5
    .param p1, "address"    # Ljava/lang/String;

    .line 449
    invoke-static {p1}, Landroid/telephony/PhoneNumberUtils;->extractNetworkPortion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 451
    .local v0, "encodedAddress":Ljava/lang/String;
    if-eqz v0, :cond_13

    .line 452
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v1, v2, :cond_11

    goto :goto_13

    :cond_11
    const/4 v1, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v1, 0x1

    .line 451
    :goto_14
    return v1
.end method


# virtual methods
.method public blacklist copyTextMessageToIccCard(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;IJ)I
    .registers 32
    .param p1, "scAddress"    # Ljava/lang/String;
    .param p2, "address"    # Ljava/lang/String;
    .param p4, "status"    # I
    .param p5, "timestamp"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IJ)I"
        }
    .end annotation

    .line 300
    .local p3, "text":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move/from16 v3, p4

    const-string v0, "MtkGsmSMSDispatcher"

    const-string v4, "GsmSMSDispatcher: copy text message to icc card"

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    invoke-static/range {p1 .. p1}, Lcom/mediatek/internal/telephony/util/MtkSMSDispatcherUtil;->checkPhoneNumber(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 303
    const-string v0, "MtkGsmSMSDispatcher"

    const-string v4, "[copyText invalid sc address"

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    const/4 v0, 0x0

    move-object v12, v0

    .end local p1    # "scAddress":Ljava/lang/String;
    .local v0, "scAddress":Ljava/lang/String;
    goto :goto_1f

    .line 302
    .end local v0    # "scAddress":Ljava/lang/String;
    .restart local p1    # "scAddress":Ljava/lang/String;
    :cond_1d
    move-object/from16 v12, p1

    .line 307
    .end local p1    # "scAddress":Ljava/lang/String;
    .local v12, "scAddress":Ljava/lang/String;
    :goto_1f
    const/4 v13, 0x1

    iput-boolean v13, v1, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mSuccess:Z

    .line 309
    const/4 v0, 0x1

    .line 311
    .local v0, "isDeliverPdu":Z
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v14

    .line 315
    .local v14, "msgCount":I
    const-string v4, "MtkGsmSMSDispatcher"

    const-string v5, "[copyText storage available"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    if-eq v3, v13, :cond_4d

    const/4 v4, 0x3

    if-ne v3, v4, :cond_34

    goto :goto_4d

    .line 324
    :cond_34
    const/4 v4, 0x5

    if-eq v3, v4, :cond_43

    const/4 v4, 0x7

    if-ne v3, v4, :cond_3b

    goto :goto_43

    .line 328
    :cond_3b
    const-string v4, "MtkGsmSMSDispatcher"

    const-string v5, "[copyText invalid status, default is deliver pdu"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    return v13

    .line 325
    :cond_43
    :goto_43
    const/4 v0, 0x0

    .line 326
    const-string v4, "MtkGsmSMSDispatcher"

    const-string v5, "[copyText to encode submit pdu"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v15, v0

    goto :goto_56

    .line 322
    :cond_4d
    :goto_4d
    const-string v4, "MtkGsmSMSDispatcher"

    const-string v5, "[copyText to encode deliver pdu"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    const/4 v0, 0x1

    move v15, v0

    .line 333
    .end local v0    # "isDeliverPdu":Z
    .local v15, "isDeliverPdu":Z
    :goto_56
    if-nez v15, :cond_68

    invoke-static/range {p2 .. p2}, Lcom/mediatek/internal/telephony/util/MtkSMSDispatcherUtil;->checkPhoneNumber(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_68

    .line 334
    const-string v0, "MtkGsmSMSDispatcher"

    const-string v4, "[copyText invalid dest address"

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    const/16 v0, 0x8

    return v0

    .line 338
    :cond_68
    const-string v0, "MtkGsmSMSDispatcher"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[copyText msgCount "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    if-le v14, v13, :cond_8a

    .line 340
    const-string v0, "MtkGsmSMSDispatcher"

    const-string v4, "[copyText multi-part message"

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_93

    .line 341
    :cond_8a
    if-ne v14, v13, :cond_251

    .line 342
    const-string v0, "MtkGsmSMSDispatcher"

    const-string v4, "[copyText single-part message"

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    :goto_93
    invoke-static {}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->getNextConcatenatedRef()I

    move-result v0

    and-int/lit16 v11, v0, 0xff

    .line 349
    .local v11, "refNumber":I
    const/4 v0, 0x0

    .line 350
    .local v0, "encoding":I
    new-array v10, v14, [Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    .line 351
    .local v10, "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    const/4 v4, 0x0

    move v9, v0

    .end local v0    # "encoding":I
    .local v4, "i":I
    .local v9, "encoding":I
    :goto_9e
    const/4 v0, 0x0

    if-ge v4, v14, :cond_bf

    .line 352
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5, v0}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->calculateLength(Ljava/lang/CharSequence;Z)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    move-result-object v0

    aput-object v0, v10, v4

    .line 353
    aget-object v0, v10, v4

    iget v0, v0, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    if-eq v9, v0, :cond_bc

    if-eqz v9, :cond_b7

    if-ne v9, v13, :cond_bc

    .line 356
    :cond_b7
    aget-object v0, v10, v4

    iget v0, v0, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    move v9, v0

    .line 351
    :cond_bc
    add-int/lit8 v4, v4, 0x1

    goto :goto_9e

    .line 360
    .end local v4    # "i":I
    :cond_bf
    const/4 v4, 0x0

    move v8, v4

    .local v8, "i":I
    :goto_c1
    if-ge v8, v14, :cond_233

    .line 361
    iget-boolean v4, v1, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mSuccess:Z

    if-nez v4, :cond_cf

    .line 362
    const-string v0, "MtkGsmSMSDispatcher"

    const-string v4, "[copyText Exception happened when copy message"

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    return v13

    .line 365
    :cond_cf
    const/4 v4, -0x1

    .line 366
    .local v4, "singleShiftId":I
    const/4 v5, -0x1

    .line 367
    .local v5, "lockingShiftId":I
    aget-object v6, v10, v8

    iget v7, v6, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->shiftLangId:I

    .line 368
    .local v7, "language":I
    move v6, v9

    .line 370
    .local v6, "encoding_method":I
    if-ne v9, v13, :cond_130

    .line 371
    const-string v0, "MtkGsmSMSDispatcher"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v4

    .end local v4    # "singleShiftId":I
    .local v16, "singleShiftId":I
    const-string v4, "Detail: "

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v13, " ted"

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v13, v10, v8

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    aget-object v0, v10, v8

    iget-boolean v0, v0, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useLockingShift:Z

    if-eqz v0, :cond_114

    aget-object v0, v10, v8

    iget-boolean v0, v0, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useSingleShift:Z

    if-eqz v0, :cond_114

    .line 373
    move v4, v7

    .line 374
    .end local v16    # "singleShiftId":I
    .restart local v4    # "singleShiftId":I
    move v5, v7

    .line 375
    const/16 v6, 0xd

    move/from16 v16, v4

    move v13, v5

    move/from16 v17, v6

    goto :goto_135

    .line 376
    .end local v4    # "singleShiftId":I
    .restart local v16    # "singleShiftId":I
    :cond_114
    aget-object v0, v10, v8

    iget-boolean v0, v0, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useLockingShift:Z

    if-eqz v0, :cond_121

    .line 377
    move v5, v7

    .line 378
    const/16 v6, 0xc

    move v13, v5

    move/from16 v17, v6

    goto :goto_135

    .line 379
    :cond_121
    aget-object v0, v10, v8

    iget-boolean v0, v0, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->useSingleShift:Z

    if-eqz v0, :cond_132

    .line 380
    move v4, v7

    .line 381
    .end local v16    # "singleShiftId":I
    .restart local v4    # "singleShiftId":I
    const/16 v6, 0xb

    move/from16 v16, v4

    move v13, v5

    move/from16 v17, v6

    goto :goto_135

    .line 370
    :cond_130
    move/from16 v16, v4

    .line 385
    .end local v4    # "singleShiftId":I
    .restart local v16    # "singleShiftId":I
    :cond_132
    move v13, v5

    move/from16 v17, v6

    .end local v5    # "lockingShiftId":I
    .end local v6    # "encoding_method":I
    .local v13, "lockingShiftId":I
    .local v17, "encoding_method":I
    :goto_135
    const/4 v0, 0x0

    .line 386
    .local v0, "smsHeader":[B
    const/4 v4, 0x1

    if-le v14, v4, :cond_155

    .line 387
    const-string v4, "MtkGsmSMSDispatcher"

    const-string v5, "[copyText get pdu header for multi-part message"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    add-int/lit8 v6, v8, 0x1

    const/4 v4, -0x1

    move v5, v11

    move/from16 v18, v7

    .end local v7    # "language":I
    .local v18, "language":I
    move v7, v14

    move/from16 v19, v8

    .end local v8    # "i":I
    .local v19, "i":I
    move/from16 v8, v16

    move/from16 v20, v9

    .end local v9    # "encoding":I
    .local v20, "encoding":I
    move v9, v13

    invoke-static/range {v4 .. v9}, Lcom/mediatek/internal/telephony/MtkSmsHeader;->getSubmitPduHeaderWithLang(IIIIII)[B

    move-result-object v0

    move-object/from16 v21, v0

    goto :goto_15d

    .line 386
    .end local v18    # "language":I
    .end local v19    # "i":I
    .end local v20    # "encoding":I
    .restart local v7    # "language":I
    .restart local v8    # "i":I
    .restart local v9    # "encoding":I
    :cond_155
    move/from16 v18, v7

    move/from16 v19, v8

    move/from16 v20, v9

    .end local v7    # "language":I
    .end local v8    # "i":I
    .end local v9    # "encoding":I
    .restart local v18    # "language":I
    .restart local v19    # "i":I
    .restart local v20    # "encoding":I
    move-object/from16 v21, v0

    .line 393
    .end local v0    # "smsHeader":[B
    .local v21, "smsHeader":[B
    :goto_15d
    const/16 v0, 0x6a

    if-eqz v15, :cond_1c1

    .line 394
    nop

    .line 395
    move/from16 v8, v19

    .end local v19    # "i":I
    .restart local v8    # "i":I
    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/lang/String;

    .line 394
    move-object v4, v12

    move-object/from16 v5, p2

    move-object/from16 v7, v21

    move/from16 v19, v13

    move v13, v8

    .end local v8    # "i":I
    .local v13, "i":I
    .local v19, "lockingShiftId":I
    move-wide/from16 v8, p5

    move-object/from16 v22, v10

    .end local v10    # "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .local v22, "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    move/from16 v10, v20

    move/from16 v23, v11

    .end local v11    # "refNumber":I
    .local v23, "refNumber":I
    move/from16 v11, v18

    invoke-static/range {v4 .. v11}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getDeliverPduWithLang(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BJII)Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;

    move-result-object v4

    .line 397
    .local v4, "pdu":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;
    if-eqz v4, :cond_1c0

    .line 398
    const-string v5, "MtkGsmSMSDispatcher"

    const-string v6, "[copyText write deliver pdu into SIM"

    invoke-static {v5, v6}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    iget-object v5, v1, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v6, v4, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;->encodedScAddress:[B

    invoke-static {v6}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v4, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;->encodedMessage:[B

    .line 400
    invoke-static {v7}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v7

    .line 401
    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 399
    invoke-interface {v5, v3, v6, v7, v0}, Lcom/android/internal/telephony/CommandsInterface;->writeSmsToSim(ILjava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 403
    iget-object v5, v1, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 405
    :try_start_1a2
    const-string v0, "MtkGsmSMSDispatcher"

    const-string v6, "[copyText wait until the message be wrote in SIM"

    invoke-static {v0, v6}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    iget-object v0, v1, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1ae
    .catch Ljava/lang/InterruptedException; {:try_start_1a2 .. :try_end_1ae} :catch_1b3
    .catchall {:try_start_1a2 .. :try_end_1ae} :catchall_1b1

    .line 410
    nop

    .line 411
    :try_start_1af
    monitor-exit v5

    goto :goto_1c0

    :catchall_1b1
    move-exception v0

    goto :goto_1be

    .line 407
    :catch_1b3
    move-exception v0

    .line 408
    .local v0, "e":Ljava/lang/InterruptedException;
    const-string v6, "MtkGsmSMSDispatcher"

    const-string v7, "Fail to copy text message into SIM"

    invoke-static {v6, v7}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    monitor-exit v5

    const/4 v5, 0x1

    return v5

    .line 411
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_1be
    monitor-exit v5
    :try_end_1bf
    .catchall {:try_start_1af .. :try_end_1bf} :catchall_1b1

    throw v0

    .line 413
    .end local v4    # "pdu":Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage$DeliverPdu;
    :cond_1c0
    :goto_1c0
    goto :goto_220

    .line 414
    .end local v22    # "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .end local v23    # "refNumber":I
    .restart local v10    # "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .restart local v11    # "refNumber":I
    .local v13, "lockingShiftId":I
    .local v19, "i":I
    :cond_1c1
    move-object/from16 v22, v10

    move/from16 v23, v11

    move/from16 v24, v19

    move/from16 v19, v13

    move/from16 v13, v24

    .line 415
    .end local v10    # "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .end local v11    # "refNumber":I
    .local v13, "i":I
    .local v19, "lockingShiftId":I
    .restart local v22    # "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .restart local v23    # "refNumber":I
    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/lang/String;

    .line 414
    const/4 v7, 0x0

    const/4 v11, -0x1

    move-object v4, v12

    move-object/from16 v5, p2

    move-object/from16 v8, v21

    move/from16 v9, v17

    move/from16 v10, v18

    invoke-static/range {v4 .. v11}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getSubmitPduWithLang(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIII)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    move-result-object v4

    .line 418
    .local v4, "pdu":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    if-eqz v4, :cond_220

    .line 419
    const-string v5, "MtkGsmSMSDispatcher"

    const-string v6, "[copyText write submit pdu into SIM"

    invoke-static {v5, v6}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    iget-object v5, v1, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v6, v4, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;->encodedScAddress:[B

    invoke-static {v6}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v4, Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;->encodedMessage:[B

    .line 421
    invoke-static {v7}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v7

    .line 422
    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 420
    invoke-interface {v5, v3, v6, v7, v0}, Lcom/android/internal/telephony/CommandsInterface;->writeSmsToSim(ILjava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 424
    iget-object v5, v1, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 426
    :try_start_202
    const-string v0, "MtkGsmSMSDispatcher"

    const-string v6, "[copyText wait until the message be wrote in SIM"

    invoke-static {v0, v6}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    iget-object v0, v1, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_20e
    .catch Ljava/lang/InterruptedException; {:try_start_202 .. :try_end_20e} :catch_213
    .catchall {:try_start_202 .. :try_end_20e} :catchall_211

    .line 431
    nop

    .line 432
    :try_start_20f
    monitor-exit v5

    goto :goto_220

    :catchall_211
    move-exception v0

    goto :goto_21e

    .line 428
    :catch_213
    move-exception v0

    .line 429
    .restart local v0    # "e":Ljava/lang/InterruptedException;
    const-string v6, "MtkGsmSMSDispatcher"

    const-string v7, "fail to copy text message into SIM"

    invoke-static {v6, v7}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    monitor-exit v5

    const/4 v5, 0x1

    return v5

    .line 432
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_21e
    monitor-exit v5
    :try_end_21f
    .catchall {:try_start_20f .. :try_end_21f} :catchall_211

    throw v0

    .line 436
    .end local v4    # "pdu":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    :cond_220
    :goto_220
    const-string v0, "MtkGsmSMSDispatcher"

    const-string v4, "[copyText thread is waked up"

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    .end local v16    # "singleShiftId":I
    .end local v17    # "encoding_method":I
    .end local v18    # "language":I
    .end local v19    # "lockingShiftId":I
    .end local v21    # "smsHeader":[B
    add-int/lit8 v8, v13, 0x1

    move/from16 v9, v20

    move-object/from16 v10, v22

    move/from16 v11, v23

    const/4 v0, 0x0

    const/4 v13, 0x1

    .end local v13    # "i":I
    .restart local v8    # "i":I
    goto/16 :goto_c1

    .end local v20    # "encoding":I
    .end local v22    # "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .end local v23    # "refNumber":I
    .restart local v9    # "encoding":I
    .restart local v10    # "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .restart local v11    # "refNumber":I
    :cond_233
    move v13, v8

    move/from16 v20, v9

    move-object/from16 v22, v10

    move/from16 v23, v11

    .line 439
    .end local v8    # "i":I
    .end local v9    # "encoding":I
    .end local v10    # "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .end local v11    # "refNumber":I
    .restart local v20    # "encoding":I
    .restart local v22    # "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .restart local v23    # "refNumber":I
    iget-boolean v0, v1, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mSuccess:Z

    const/4 v4, 0x1

    if-ne v0, v4, :cond_248

    .line 440
    const-string v0, "MtkGsmSMSDispatcher"

    const-string v4, "[copyText all messages have been copied into SIM"

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    const/4 v0, 0x0

    return v0

    .line 444
    :cond_248
    const-string v0, "MtkGsmSMSDispatcher"

    const-string v4, "[copyText copy failed"

    invoke-static {v0, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    const/4 v4, 0x1

    return v4

    .line 344
    .end local v20    # "encoding":I
    .end local v22    # "details":[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .end local v23    # "refNumber":I
    :cond_251
    move v4, v13

    const-string v0, "MtkGsmSMSDispatcher"

    const-string v5, "[copyText invalid message count"

    invoke-static {v0, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    return v4
.end method

.method protected blacklist getNewSubmitPduTracker(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/SmsHeader;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;ZLjava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/net/Uri;Ljava/lang/String;IZIJI)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .registers 43
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destinationAddress"    # Ljava/lang/String;
    .param p3, "scAddress"    # Ljava/lang/String;
    .param p4, "message"    # Ljava/lang/String;
    .param p5, "smsHeader"    # Lcom/android/internal/telephony/SmsHeader;
    .param p6, "encoding"    # I
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p9, "lastPart"    # Z
    .param p10, "unsentPartCount"    # Ljava/util/concurrent/atomic/AtomicInteger;
    .param p11, "anyPartFailed"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p12, "messageUri"    # Landroid/net/Uri;
    .param p13, "fullMessageText"    # Ljava/lang/String;
    .param p14, "priority"    # I
    .param p15, "expectMore"    # Z
    .param p16, "validityPeriod"    # I
    .param p17, "messageId"    # J
    .param p19, "messageRef"    # I

    .line 229
    move-object/from16 v15, p5

    sget-boolean v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->ENG:Z

    const-string v1, "MtkGsmSMSDispatcher"

    if-eqz v0, :cond_d

    .line 230
    const-string v0, "getNewSubmitPduTracker w/ validity"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    :cond_d
    const/4 v0, 0x1

    const/4 v2, 0x0

    if-eqz p8, :cond_13

    move v6, v0

    goto :goto_14

    :cond_13
    move v6, v2

    .line 233
    :goto_14
    invoke-static/range {p5 .. p5}, Lcom/android/internal/telephony/SmsHeader;->toByteArray(Lcom/android/internal/telephony/SmsHeader;)[B

    move-result-object v7

    iget v9, v15, Lcom/android/internal/telephony/SmsHeader;->languageTable:I

    iget v10, v15, Lcom/android/internal/telephony/SmsHeader;->languageShiftTable:I

    .line 232
    move-object/from16 v3, p3

    move-object/from16 v4, p2

    move-object/from16 v5, p4

    move/from16 v8, p6

    move/from16 v11, p16

    invoke-static/range {v3 .. v11}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIIII)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    move-result-object v14

    .line 236
    .local v14, "pdu":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    if-eqz v14, :cond_72

    .line 237
    move-object/from16 v11, p0

    move-object/from16 v10, p2

    move-object/from16 v9, p3

    move-object/from16 v8, p4

    invoke-virtual {v11, v10, v9, v8, v14}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->getSmsTrackerMap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;)Ljava/util/HashMap;

    move-result-object v21

    .line 239
    .local v21, "map":Ljava/util/HashMap;
    nop

    .line 240
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->getFormat()Ljava/lang/String;

    move-result-object v5

    if-eqz p9, :cond_45

    if-eqz p15, :cond_42

    goto :goto_45

    :cond_42
    move/from16 v17, v2

    goto :goto_47

    :cond_45
    :goto_45
    move/from16 v17, v0

    .line 239
    :goto_47
    const/4 v12, 0x1

    const/4 v13, 0x1

    const/16 v16, 0x0

    const/16 v20, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v21

    move-object/from16 v3, p7

    move-object/from16 v4, p8

    move-object/from16 v6, p10

    move-object/from16 v7, p11

    move-object/from16 v8, p12

    move-object/from16 v9, p5

    move/from16 v10, v17

    move-object/from16 v11, p13

    move-object/from16 v22, v14

    .end local v14    # "pdu":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .local v22, "pdu":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    move/from16 v14, p14

    move/from16 v15, p16

    move-wide/from16 v17, p17

    move/from16 v19, p19

    invoke-virtual/range {v0 .. v20}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->getSmsTracker(Ljava/lang/String;Ljava/util/HashMap;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/net/Uri;Lcom/android/internal/telephony/SmsHeader;ZLjava/lang/String;ZZIIZJIZ)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    move-result-object v0

    return-object v0

    .line 245
    .end local v21    # "map":Ljava/util/HashMap;
    .end local v22    # "pdu":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    .restart local v14    # "pdu":Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;
    :cond_72
    const-string v0, "GsmSMSDispatcher.getNewSubmitPduTracker(): getSubmitPdu() returned null"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    const/4 v0, 0x0

    return-object v0
.end method

.method protected blacklist getSmsTracker(Ljava/lang/String;Ljava/util/HashMap;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/net/Uri;Lcom/android/internal/telephony/SmsHeader;ZLjava/lang/String;ZZZJI)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    .registers 39
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p3, "sentIntent"    # Landroid/app/PendingIntent;
    .param p4, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p5, "format"    # Ljava/lang/String;
    .param p6, "unsentPartCount"    # Ljava/util/concurrent/atomic/AtomicInteger;
    .param p7, "anyPartFailed"    # Ljava/util/concurrent/atomic/AtomicBoolean;
    .param p8, "messageUri"    # Landroid/net/Uri;
    .param p9, "smsHeader"    # Lcom/android/internal/telephony/SmsHeader;
    .param p10, "isExpectMore"    # Z
    .param p11, "fullMessageText"    # Ljava/lang/String;
    .param p12, "isText"    # Z
    .param p13, "persistMessage"    # Z
    .param p14, "isForVvm"    # Z
    .param p15, "messageId"    # J
    .param p17, "messageRef"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/app/PendingIntent;",
            "Landroid/app/PendingIntent;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            "Landroid/net/Uri;",
            "Lcom/android/internal/telephony/SmsHeader;",
            "Z",
            "Ljava/lang/String;",
            "ZZZJI)",
            "Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;"
        }
    .end annotation

    .local p2, "data":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Object;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move/from16 v10, p10

    move-object/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v16, p14

    move-wide/from16 v17, p15

    move/from16 v19, p17

    .line 636
    const/4 v15, -0x1

    const/16 v20, 0x0

    const/4 v14, -0x1

    invoke-super/range {v0 .. v20}, Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;->getSmsTracker(Ljava/lang/String;Ljava/util/HashMap;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/net/Uri;Lcom/android/internal/telephony/SmsHeader;ZLjava/lang/String;ZZIIZJIZ)Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    move-result-object v0

    .line 640
    .local v0, "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    return-object v0
.end method

.method public blacklist handleIccFull()V
    .registers 2

    .line 533
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mGsmInboundSmsHandler:Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;

    iget-object v0, v0, Lcom/android/internal/telephony/gsm/GsmInboundSmsHandler;->mStorageMonitor:Lcom/android/internal/telephony/SmsStorageMonitor;

    invoke-virtual {v0}, Lcom/android/internal/telephony/SmsStorageMonitor;->handleIccFull()V

    .line 534
    return-void
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 176
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    sparse-switch v0, :sswitch_data_aa

    .line 216
    invoke-super {p0, p1}, Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_a9

    .line 191
    :sswitch_b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 192
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 193
    :try_start_12
    iget-object v3, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const/4 v4, 0x1

    if-nez v3, :cond_19

    move v3, v4

    goto :goto_1a

    :cond_19
    move v3, v1

    :goto_1a
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mSuccess:Z

    .line 195
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mSuccess:Z

    if-ne v3, v4, :cond_2d

    .line 196
    const-string v1, "MtkGsmSMSDispatcher"

    const-string v3, "[copyText success to copy one"

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    iget v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->messageCountNeedCopy:I

    sub-int/2addr v1, v4

    iput v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->messageCountNeedCopy:I

    goto :goto_36

    .line 199
    :cond_2d
    const-string v3, "MtkGsmSMSDispatcher"

    const-string v4, "[copyText fail to copy one"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iput v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->messageCountNeedCopy:I

    .line 203
    :goto_36
    iget-object v1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 204
    monitor-exit v2

    .line 205
    goto :goto_a9

    .line 204
    :catchall_3d
    move-exception v1

    monitor-exit v2
    :try_end_3f
    .catchall {:try_start_12 .. :try_end_3f} :catchall_3d

    throw v1

    .line 208
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :sswitch_40
    const-string v0, "MtkGsmSMSDispatcher"

    const-string v2, "EVENT_SEND_SMS_AFTER_SET_LOC"

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    .line 210
    .local v0, "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    array-length v2, v0

    :goto_4c
    if-ge v1, v2, :cond_5d

    aget-object v3, v0, v1

    .line 211
    .local v3, "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    const-string v4, "MtkGsmSMSDispatcher"

    const-string v5, "send sms after seconds"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->sendSms(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V

    .line 210
    .end local v3    # "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    add-int/lit8 v1, v1, 0x1

    goto :goto_4c

    .line 214
    :cond_5d
    goto :goto_a9

    .line 178
    .end local v0    # "trackers":[Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    :sswitch_5e
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->getUiccControllerPhoneId(Landroid/os/Message;)Ljava/lang/Integer;

    move-result-object v0

    .line 179
    .local v0, "phoneId":Ljava/lang/Integer;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    if-eq v1, v2, :cond_87

    .line 180
    const-string v1, "MtkGsmSMSDispatcher"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Wrong phone id event coming, PhoneId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    goto :goto_a9

    .line 183
    :cond_87
    const-string v1, "MtkGsmSMSDispatcher"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT_ICC_CHANGED, PhoneId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " match exactly."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->onUpdateIccAvailability()V

    .line 186
    nop

    .line 218
    .end local v0    # "phoneId":Ljava/lang/Integer;
    :goto_a9
    return-void

    :sswitch_data_aa
    .sparse-switch
        0xf -> :sswitch_5e
        0x1e -> :sswitch_40
        0x6a -> :sswitch_b
    .end sparse-switch
.end method

.method public blacklist handleQueryCbActivation(Landroid/os/AsyncResult;)V
    .registers 9
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 543
    const/4 v0, 0x0

    .line 545
    .local v0, "result":Ljava/lang/Boolean;
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const-string v2, "MtkGsmSMSDispatcher"

    if-nez v1, :cond_66

    .line 546
    iget-object v1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    .line 549
    .local v1, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_19

    .line 550
    new-instance v3, Ljava/lang/Boolean;

    invoke-direct {v3, v4}, Ljava/lang/Boolean;-><init>(Z)V

    move-object v0, v3

    goto :goto_66

    .line 552
    :cond_19
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;

    .line 553
    .local v3, "cbConfig":Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cbConfig: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getFromCodeScheme()I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_5f

    .line 556
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getToCodeScheme()I

    move-result v5

    if-ne v5, v6, :cond_5f

    .line 557
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getFromServiceId()I

    move-result v5

    if-ne v5, v6, :cond_5f

    .line 558
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->getToServiceId()I

    move-result v5

    if-ne v5, v6, :cond_5f

    .line 559
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;->isSelected()Z

    move-result v5

    if-nez v5, :cond_5f

    .line 561
    new-instance v5, Ljava/lang/Boolean;

    invoke-direct {v5, v4}, Ljava/lang/Boolean;-><init>(Z)V

    move-object v0, v5

    goto :goto_66

    .line 563
    :cond_5f
    new-instance v4, Ljava/lang/Boolean;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Ljava/lang/Boolean;-><init>(Z)V

    move-object v0, v4

    .line 568
    .end local v1    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;>;"
    .end local v3    # "cbConfig":Lcom/android/internal/telephony/gsm/SmsBroadcastConfigInfo;
    :cond_66
    :goto_66
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "queryCbActivation: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    iget-object v1, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    iget-object v2, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v1, v0, v2}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 570
    iget-object v1, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Landroid/os/Message;

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 571
    return-void
.end method

.method public blacklist isSmsReady()Z
    .registers 3

    .line 588
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mSmsDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;

    .line 590
    .local v0, "pSmsDispatcherctrl":Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkSmsDispatchersController;->isSmsReady()Z

    move-result v1

    return v1
.end method

.method protected blacklist onSendData(Ljava/lang/String;Ljava/lang/String;I[BZI)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    .registers 14
    .param p1, "scAddr"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "destPort"    # I
    .param p4, "data"    # [B
    .param p5, "statusReportRequested"    # Z
    .param p6, "messageRef"    # I

    .line 288
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mOriginalPort:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_14

    .line 289
    invoke-super/range {p0 .. p6}, Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;->onSendData(Ljava/lang/String;Ljava/lang/String;I[BZI)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v0

    return-object v0

    .line 292
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mOriginalPort:Ljava/lang/ThreadLocal;

    .line 293
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 292
    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v5, p4

    move v6, p5

    invoke-static/range {v1 .. v6}, Lcom/mediatek/internal/telephony/gsm/MtkSmsMessage;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;II[BZ)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist onSendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;)I
    .registers 22
    .param p1, "destAddr"    # Ljava/lang/String;
    .param p2, "scAddr"    # Ljava/lang/String;
    .param p6, "messageUri"    # Landroid/net/Uri;
    .param p7, "callingPkg"    # Ljava/lang/String;
    .param p8, "persistMessage"    # Z
    .param p9, "priority"    # I
    .param p10, "expectMore"    # Z
    .param p11, "validityPeriod"    # I
    .param p12, "encodingForParts"    # [Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "ZIZI[",
            "Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;",
            ")I"
        }
    .end annotation

    .line 504
    .local p3, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local p4, "sentIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    .local p5, "deliveryIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    move-object v0, p0

    iget-object v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 505
    .local v1, "encodingType":I
    const-string v2, "MtkGsmSMSDispatcher"

    if-nez v1, :cond_2d

    .line 506
    invoke-super/range {p0 .. p12}, Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;->onSendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI[Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;)I

    move-result v1

    .line 509
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onSendMultipartText encoding = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v5, p3

    goto :goto_74

    .line 511
    :cond_2d
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 512
    .local v3, "msgCount":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_32
    if-ge v4, v3, :cond_73

    .line 513
    nop

    .line 514
    move-object v5, p3

    invoke-virtual {p3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    .line 513
    const/4 v7, 0x0

    invoke-static {v7, v6, v7}, Lcom/android/internal/telephony/util/SMSDispatcherUtil;->calculateLength(ZLjava/lang/CharSequence;Z)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    move-result-object v6

    .line 515
    .local v6, "details":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    iget v7, v6, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    if-eq v1, v7, :cond_6e

    if-eqz v1, :cond_4a

    const/4 v7, 0x1

    if-ne v1, v7, :cond_6e

    .line 518
    :cond_4a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[enc conflict between details["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v6, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "] and encoding "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    iput v1, v6, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->codeUnitSize:I

    .line 522
    :cond_6e
    aput-object v6, p12, v4

    .line 512
    .end local v6    # "details":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    add-int/lit8 v4, v4, 0x1

    goto :goto_32

    :cond_73
    move-object v5, p3

    .line 525
    .end local v3    # "msgCount":I
    .end local v4    # "i":I
    :goto_74
    return v1
.end method

.method protected blacklist onSendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/net/Uri;Ljava/lang/String;ZIZII)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;
    .registers 26
    .param p1, "scAddr"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "text"    # Ljava/lang/String;
    .param p4, "statusReportRequested"    # Z
    .param p5, "messageUri"    # Landroid/net/Uri;
    .param p6, "callingPkg"    # Ljava/lang/String;
    .param p7, "persistMessage"    # Z
    .param p8, "priority"    # I
    .param p9, "expectMore"    # Z
    .param p10, "validityPeriod"    # I
    .param p11, "messageRef"    # I

    .line 473
    move-object v0, p0

    iget-object v1, v0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 474
    .local v1, "encodingType":I
    if-nez v1, :cond_14

    .line 475
    invoke-super/range {p0 .. p11}, Lcom/android/internal/telephony/gsm/GsmSMSDispatcher;->onSendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/net/Uri;Ljava/lang/String;ZIZII)Lcom/android/internal/telephony/SmsMessageBase$SubmitPduBase;

    move-result-object v2

    return-object v2

    .line 479
    :cond_14
    const/4 v2, 0x0

    move-object/from16 v12, p3

    invoke-static {v2, v12, v2}, Lcom/android/internal/telephony/util/SMSDispatcherUtil;->calculateLength(ZLjava/lang/CharSequence;Z)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    move-result-object v13

    .line 480
    .local v13, "details":Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;
    iget v8, v13, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageTable:I

    iget v9, v13, Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;->languageShiftTable:I

    const/4 v6, 0x0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move v7, v1

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-static/range {v2 .. v11}, Lcom/android/internal/telephony/gsm/SmsMessage;->getSubmitPdu(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z[BIIIII)Lcom/android/internal/telephony/gsm/SmsMessage$SubmitPdu;

    move-result-object v2

    return-object v2
.end method

.method public blacklist sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;)V
    .registers 19
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "destAddr"    # Ljava/lang/String;
    .param p3, "scAddr"    # Ljava/lang/String;
    .param p4, "destPort"    # I
    .param p5, "originalPort"    # I
    .param p6, "data"    # [B
    .param p7, "sentIntent"    # Landroid/app/PendingIntent;
    .param p8, "deliveryIntent"    # Landroid/app/PendingIntent;

    .line 276
    move-object v9, p0

    const-string v0, "MtkGsmSMSDispatcher"

    const-string v1, "MtkGsmSmsDispatcher.sendData: enter"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    iget-object v0, v9, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mOriginalPort:Ljava/lang/ThreadLocal;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 279
    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    invoke-virtual/range {v0 .. v8}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->sendData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[BLandroid/app/PendingIntent;Landroid/app/PendingIntent;Z)V

    .line 281
    iget-object v0, v9, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mOriginalPort:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 282
    return-void
.end method

.method public blacklist sendMultipartTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;ILjava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZI)V
    .registers 29
    .param p1, "destAddr"    # Ljava/lang/String;
    .param p2, "scAddr"    # Ljava/lang/String;
    .param p4, "encodingType"    # I
    .param p7, "messageUri"    # Landroid/net/Uri;
    .param p8, "callingPkg"    # Ljava/lang/String;
    .param p9, "persistMessage"    # Z
    .param p10, "priority"    # I
    .param p11, "expectMore"    # Z
    .param p12, "validityPeriod"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "ZIZI)V"
        }
    .end annotation

    .line 491
    .local p3, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local p5, "sentIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    .local p6, "deliveryIntents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/PendingIntent;>;"
    move-object/from16 v14, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendMultipartTextWithEncodingType encoding = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v15, p4

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmSMSDispatcher"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    iget-object v0, v14, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 493
    const-wide/16 v12, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    move/from16 v11, p12

    invoke-virtual/range {v0 .. v13}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->sendMultipartText(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/net/Uri;Ljava/lang/String;ZIZIJ)V

    .line 495
    iget-object v0, v14, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 496
    return-void
.end method

.method public blacklist sendRawPdu([Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V
    .registers 12
    .param p1, "trackers"    # [Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    .line 644
    const/4 v0, 0x0

    .line 645
    .local v0, "error":I
    const/4 v1, 0x0

    .line 646
    .local v1, "appInfo":Landroid/content/pm/PackageInfo;
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mSmsSendDisabled:Z

    const-string v3, "MtkGsmSMSDispatcher"

    const/4 v4, 0x0

    if-eqz v2, :cond_10

    .line 647
    const-string v2, "Device does not support sending sms."

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    const/4 v0, 0x4

    goto :goto_6e

    .line 650
    :cond_10
    array-length v2, p1

    move v5, v4

    :goto_12
    if-ge v5, v2, :cond_2c

    aget-object v6, p1, v5

    .line 651
    .local v6, "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    invoke-virtual {v6}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->getData()Ljava/util/HashMap;

    move-result-object v7

    const-string v8, "pdu"

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_29

    .line 652
    const-string v2, "Empty PDU"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    const/4 v0, 0x3

    .line 654
    goto :goto_2c

    .line 650
    .end local v6    # "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    :cond_29
    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    .line 658
    :cond_2c
    :goto_2c
    if-nez v0, :cond_6e

    .line 659
    aget-object v2, p1, v4

    iget v2, v2, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mUserId:I

    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 660
    .local v2, "userHandle":Landroid/os/UserHandle;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mContext:Landroid/content/Context;

    invoke-virtual {v5, v2, v4}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 664
    .local v5, "pm":Landroid/content/pm/PackageManager;
    :try_start_40
    aget-object v6, p1, v4

    .line 666
    invoke-virtual {v6}, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->getAppPackageName()Ljava/lang/String;

    move-result-object v6

    .line 665
    const/16 v7, 0x40

    invoke-virtual {v5, v6, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3
    :try_end_4c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_40 .. :try_end_4c} :catch_4e

    move-object v1, v3

    .line 673
    goto :goto_6e

    .line 668
    :catch_4e
    move-exception v6

    .line 669
    .local v6, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Can\'t get calling app package info: refusing to send SMS "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 671
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->getMultiTrackermessageId([Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)J

    move-result-wide v8

    .line 670
    invoke-static {v8, v9}, Lcom/android/internal/telephony/SmsController;->formatCrossStackMessageId(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 669
    invoke-static {v3, v7}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    const/4 v0, 0x1

    .line 677
    .end local v2    # "userHandle":Landroid/os/UserHandle;
    .end local v5    # "pm":Landroid/content/pm/PackageManager;
    .end local v6    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_6e
    :goto_6e
    if-eqz v0, :cond_75

    .line 678
    const/4 v2, -0x1

    invoke-virtual {p0, p1, v0, v2}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->handleSmsTrackersFailure([Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;II)V

    .line 679
    return-void

    .line 685
    :cond_75
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->checkDestination([Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)Z

    move-result v2

    if-eqz v2, :cond_f3

    .line 687
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mSmsDispatchersController:Lcom/android/internal/telephony/SmsDispatchersController;

    .line 688
    invoke-virtual {v2}, Lcom/android/internal/telephony/SmsDispatchersController;->getUsageMonitor()Lcom/android/internal/telephony/SmsUsageMonitor;

    move-result-object v2

    iget-object v3, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    array-length v5, p1

    .line 689
    invoke-virtual {v2, v3, v5}, Lcom/android/internal/telephony/SmsUsageMonitor;->check(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_93

    .line 690
    const/4 v2, 0x4

    invoke-virtual {p0, v2, p1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->sendMessage(Landroid/os/Message;)Z

    .line 691
    return-void

    .line 694
    :cond_93
    const/4 v2, 0x0

    .line 695
    .local v2, "supportT911Location":Z
    const/4 v3, 0x0

    .line 696
    .local v3, "requestLocation":Z
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getInstance()Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    move-result-object v5

    if-eqz v5, :cond_d9

    .line 697
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getInstance()Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 698
    invoke-virtual {v6}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->isSupportT911Location(I)Z

    move-result v2

    .line 699
    if-eqz v2, :cond_d9

    .line 700
    iget-object v5, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    aget-object v6, p1, v4

    iget-object v6, v6, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDestAddress:Ljava/lang/String;

    .line 701
    invoke-virtual {v5, v6}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v5

    .line 702
    .local v5, "isEmergencyNumber":Z
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getInstance()Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 703
    invoke-virtual {v7}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v7

    aget-object v8, p1, v4

    iget-object v8, v8, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDestAddress:Ljava/lang/String;

    invoke-virtual {v6, v7, v8}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->isTestEmergencyNumber(ILjava/lang/String;)Z

    move-result v6

    .line 704
    .local v6, "isTestEmergencyNumber":Z
    if-nez v5, :cond_cb

    if-eqz v6, :cond_d9

    .line 705
    :cond_cb
    invoke-static {}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getInstance()Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    move-result-object v7

    iget-object v8, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v8}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->requestLocation(I)V

    .line 706
    const/4 v3, 0x1

    .line 711
    .end local v5    # "isEmergencyNumber":Z
    .end local v6    # "isTestEmergencyNumber":Z
    :cond_d9
    if-eqz v3, :cond_e7

    .line 712
    const/16 v5, 0x1e

    invoke-virtual {p0, v5, p1}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    const-wide/16 v6, 0x1388

    invoke-virtual {p0, v5, v6, v7}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_f3

    .line 715
    :cond_e7
    array-length v5, p1

    move v6, v4

    :goto_e9
    if-ge v6, v5, :cond_f3

    aget-object v7, p1, v6

    .line 716
    .local v7, "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    invoke-virtual {p0, v7}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->sendSms(Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;)V

    .line 715
    .end local v7    # "tracker":Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;
    add-int/lit8 v6, v6, 0x1

    goto :goto_e9

    .line 721
    .end local v2    # "supportT911Location":Z
    .end local v3    # "requestLocation":Z
    :cond_f3
    :goto_f3
    iget-object v2, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    aget-object v3, p1, v4

    iget-object v3, v3, Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;->mDestAddress:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10b

    .line 722
    new-instance v2, Lcom/android/internal/telephony/AsyncEmergencyContactNotifier;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/android/internal/telephony/AsyncEmergencyContactNotifier;-><init>(Landroid/content/Context;)V

    new-array v3, v4, [Ljava/lang/Void;

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/AsyncEmergencyContactNotifier;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 724
    :cond_10b
    return-void
.end method

.method public blacklist sendTextWithEncodingType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZI)V
    .registers 31
    .param p1, "destAddr"    # Ljava/lang/String;
    .param p2, "scAddr"    # Ljava/lang/String;
    .param p3, "text"    # Ljava/lang/String;
    .param p4, "encodingType"    # I
    .param p5, "sentIntent"    # Landroid/app/PendingIntent;
    .param p6, "deliveryIntent"    # Landroid/app/PendingIntent;
    .param p7, "messageUri"    # Landroid/net/Uri;
    .param p8, "callingPkg"    # Ljava/lang/String;
    .param p9, "persistMessage"    # Z
    .param p10, "priority"    # I
    .param p11, "expectMore"    # Z
    .param p12, "validityPeriod"    # I

    .line 460
    move-object/from16 v15, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendTextWithEncodingType encoding = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v13, p4

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkGsmSMSDispatcher"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    iget-object v0, v15, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 462
    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    move/from16 v11, p12

    move-wide/from16 v13, v16

    invoke-virtual/range {v0 .. v14}, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->sendText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;Landroid/net/Uri;Ljava/lang/String;ZIZIZJ)V

    .line 464
    iget-object v0, v15, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mEncodingType:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 465
    return-void
.end method

.method public blacklist setSmsMemoryStatus(Z)V
    .registers 4
    .param p1, "status"    # Z

    .line 581
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mStorageAvailable:Z

    if-eq p1, v0, :cond_c

    .line 582
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mStorageAvailable:Z

    .line 583
    iget-object v0, p0, Lcom/mediatek/internal/telephony/gsm/MtkGsmSMSDispatcher;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lcom/android/internal/telephony/CommandsInterface;->reportSmsMemoryStatus(ZLandroid/os/Message;)V

    .line 585
    :cond_c
    return-void
.end method
