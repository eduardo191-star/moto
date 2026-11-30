.class public abstract Lcom/android/internal/telephony/uicc/IccFileHandler;
.super Landroid/os/Handler;
.source "IccFileHandler.java"

# interfaces
.implements Lcom/android/internal/telephony/uicc/IccConstants;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;
    }
.end annotation


# static fields
.field protected static final blacklist COMMAND_GET_RESPONSE:I = 0xc0

.field protected static final blacklist COMMAND_READ_BINARY:I = 0xb0

.field protected static final blacklist COMMAND_READ_RECORD:I = 0xb2

.field protected static final blacklist COMMAND_SEEK:I = 0xa2

.field protected static final blacklist COMMAND_UPDATE_BINARY:I = 0xd6

.field protected static final blacklist COMMAND_UPDATE_RECORD:I = 0xdc

.field protected static final blacklist EF_TYPE_CYCLIC:I = 0x3

.field protected static final blacklist EF_TYPE_LINEAR_FIXED:I = 0x1

.field protected static final blacklist EF_TYPE_TRANSPARENT:I = 0x0

.field protected static final blacklist EVENT_GET_BINARY_SIZE_DONE:I = 0x4

.field protected static final blacklist EVENT_GET_EF_LINEAR_RECORD_SIZE_DONE:I = 0x8

.field protected static final blacklist EVENT_GET_EF_TRANSPARENT_SIZE_DONE:I = 0xc

.field protected static final blacklist EVENT_GET_RECORD_SIZE_DONE:I = 0x6

.field protected static final blacklist EVENT_GET_RECORD_SIZE_IMG_DONE:I = 0xb

.field protected static final blacklist EVENT_READ_BINARY_DONE:I = 0x5

.field protected static final blacklist EVENT_READ_ICON_DONE:I = 0xa

.field protected static final blacklist EVENT_READ_IMG_DONE:I = 0x9

.field protected static final blacklist EVENT_READ_RECORD_DONE:I = 0x7

.field protected static final blacklist GET_RESPONSE_EF_IMG_SIZE_BYTES:I = 0xa

.field protected static final blacklist GET_RESPONSE_EF_SIZE_BYTES:I = 0xf

.field protected static final blacklist READ_RECORD_MODE_ABSOLUTE:I = 0x4

.field protected static final blacklist RESPONSE_DATA_ACCESS_CONDITION_1:I = 0x8

.field protected static final blacklist RESPONSE_DATA_ACCESS_CONDITION_2:I = 0x9

.field protected static final blacklist RESPONSE_DATA_ACCESS_CONDITION_3:I = 0xa

.field protected static final blacklist RESPONSE_DATA_FILE_ID_1:I = 0x4

.field protected static final blacklist RESPONSE_DATA_FILE_ID_2:I = 0x5

.field protected static final blacklist RESPONSE_DATA_FILE_SIZE_1:I = 0x2

.field protected static final blacklist RESPONSE_DATA_FILE_SIZE_2:I = 0x3

.field protected static final blacklist RESPONSE_DATA_FILE_STATUS:I = 0xb

.field protected static final blacklist RESPONSE_DATA_FILE_TYPE:I = 0x6

.field protected static final blacklist RESPONSE_DATA_LENGTH:I = 0xc

.field protected static final blacklist RESPONSE_DATA_RECORD_LENGTH:I = 0xe

.field protected static final blacklist RESPONSE_DATA_RFU_1:I = 0x0

.field protected static final blacklist RESPONSE_DATA_RFU_2:I = 0x1

.field protected static final blacklist RESPONSE_DATA_RFU_3:I = 0x7

.field protected static final blacklist RESPONSE_DATA_STRUCTURE:I = 0xd

.field protected static final blacklist TYPE_DF:I = 0x2

.field protected static final blacklist TYPE_EF:I = 0x4

.field protected static final blacklist TYPE_MF:I = 0x1

.field protected static final blacklist TYPE_RFU:I


# instance fields
.field protected final greylist-max-r mAid:Ljava/lang/String;
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation
.end field

.field public final greylist-max-r mCi:Lcom/android/internal/telephony/CommandsInterface;
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation
.end field

.field protected final greylist-max-r mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 168
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    const/4 v0, 0x0

    .line 169
    iput-object v0, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 170
    iput-object v0, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    .line 171
    iput-object p1, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    return-void
.end method

.method protected constructor blacklist <init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Ljava/lang/String;Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 4

    .line 161
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 162
    iput-object p1, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 163
    iput-object p2, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    .line 164
    iput-object p3, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    return-void
.end method

.method private static blacklist getDataFileSize([B)I
    .registers 3

    const/4 v0, 0x2

    .line 730
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    add-int/2addr v0, p0

    return v0
.end method


# virtual methods
.method public blacklist addIccIoResult(Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;Lcom/android/internal/telephony/uicc/IccIoResult;)V
    .registers 3

    .line 801
    iget-object p0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->results:Ljava/util/ArrayList;

    iget-object p2, p2, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 802
    iget p0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordNum:I

    add-int/lit8 p0, p0, 0x1

    iput p0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordNum:I

    return-void
.end method

.method public blacklist continueIoRequest(Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public blacklist createDummyRecordsAndSendResult(Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;Lcom/android/internal/telephony/uicc/IccIoResult;Landroid/os/Message;)V
    .registers 4

    .line 0
    return-void
.end method

.method public blacklist dispose()V
    .registers 1

    .line 0
    return-void
.end method

.method protected blacklist getCommonIccEFPath(I)Ljava/lang/String;
    .registers 2

    const/16 p0, 0x2f05

    if-eq p1, p0, :cond_2e

    const/16 p0, 0x2fe2

    if-eq p1, p0, :cond_2e

    const/16 p0, 0x4f20

    if-eq p1, p0, :cond_2b

    const/16 p0, 0x4f30

    if-eq p1, p0, :cond_28

    const/16 p0, 0x6f40

    if-eq p1, p0, :cond_25

    const/16 p0, 0x6fe5

    if-eq p1, p0, :cond_25

    const/16 p0, 0x6f3a

    if-eq p1, p0, :cond_25

    const/16 p0, 0x6f3b

    if-eq p1, p0, :cond_25

    packed-switch p1, :pswitch_data_32

    const/4 p0, 0x0

    return-object p0

    .line 704
    :cond_25
    :pswitch_25
    const-string p0, "3F007F10"

    return-object p0

    .line 711
    :cond_28
    const-string p0, "3F007F105F3A"

    return-object p0

    .line 713
    :cond_2b
    const-string p0, "3F007F105F50"

    return-object p0

    .line 708
    :cond_2e
    const-string p0, "3F00"

    return-object p0

    nop

    :pswitch_data_32
    .packed-switch 0x6f49
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
    .end packed-switch
.end method

.method public greylist-max-r getEFLinearRecordSize(ILandroid/os/Message;)V
    .registers 4
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 270
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFLinearRecordSize(ILjava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public greylist-max-r getEFLinearRecordSize(ILjava/lang/String;Landroid/os/Message;)V
    .registers 15
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    if-nez p2, :cond_6

    .line 251
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object p2

    :cond_6
    move-object v3, p2

    .line 252
    new-instance p2, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;

    invoke-direct {p2, p1, v3, p3}, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;-><init>(ILjava/lang/String;Landroid/os/Message;)V

    const/16 p3, 0x8

    .line 253
    invoke-virtual {p0, p3, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v10

    .line 255
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/16 v1, 0xc0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xf

    const/4 v7, 0x0

    move v2, p1

    invoke-interface/range {v0 .. v10}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method protected abstract greylist-max-r getEFPath(I)Ljava/lang/String;
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation
.end method

.method public blacklist getEFTransparentRecordSize(ILandroid/os/Message;)V
    .registers 16

    const/16 v0, 0xc

    const/4 v1, 0x0

    .line 281
    invoke-virtual {p0, v0, p1, v1, p2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v12

    .line 282
    iget-object v2, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 285
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v5

    const/4 v10, 0x0

    iget-object v11, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/16 v3, 0xc0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xf

    const/4 v9, 0x0

    move v4, p1

    .line 282
    invoke-interface/range {v2 .. v12}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public blacklist getEfid(Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;)I
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 155
    iget p0, p1, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mEfid:I

    return p0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 25

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const/4 v2, 0x0

    .line 493
    :try_start_5
    iget v3, v0, Landroid/os/Message;->what:I

    const/4 v4, 0x7

    const/16 v5, 0xe

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/16 v8, 0xd

    const/4 v9, 0x6

    const/4 v10, 0x4

    packed-switch v3, :pswitch_data_20c

    goto/16 :goto_20a

    .line 651
    :pswitch_15
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/os/AsyncResult;

    .line 652
    iget-object v4, v3, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v4, Landroid/os/Message;
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_1e} :catch_52

    .line 653
    :try_start_1e
    iget-object v3, v3, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/android/internal/telephony/uicc/IccIoResult;

    .line 655
    check-cast v0, Landroid/os/AsyncResult;

    invoke-virtual {v1, v4, v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->processException(Landroid/os/Message;Landroid/os/AsyncResult;)Z

    move-result v0

    if-eqz v0, :cond_2c

    goto/16 :goto_20a

    .line 659
    :cond_2c
    iget-object v0, v3, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    .line 663
    aget-byte v3, v0, v9

    if-ne v10, v3, :cond_4c

    .line 667
    aget-byte v3, v0, v8

    if-nez v3, :cond_46

    .line 671
    invoke-static {v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getDataFileSize([B)I

    move-result v0

    .line 672
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v4, v0, v2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto/16 :goto_20a

    :catch_43
    move-exception v0

    goto/16 :goto_1f0

    .line 668
    :cond_46
    new-instance v0, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;

    invoke-direct {v0}, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;-><init>()V

    throw v0

    .line 664
    :cond_4c
    new-instance v0, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;

    invoke-direct {v0}, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;-><init>()V

    throw v0
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_52} :catch_43

    :catch_52
    move-exception v0

    move-object v4, v2

    goto/16 :goto_1f0

    .line 495
    :pswitch_56
    :try_start_56
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/os/AsyncResult;

    .line 496
    iget-object v4, v3, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v4, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;

    .line 497
    iget-object v3, v3, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/android/internal/telephony/uicc/IccIoResult;

    .line 498
    iget-object v4, v4, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mOnLoaded:Landroid/os/Message;
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_65} :catch_52

    .line 500
    :try_start_65
    check-cast v0, Landroid/os/AsyncResult;

    invoke-virtual {v1, v4, v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->processException(Landroid/os/Message;Landroid/os/AsyncResult;)Z

    move-result v0

    if-eqz v0, :cond_6f

    goto/16 :goto_20a

    .line 504
    :cond_6f
    iget-object v0, v3, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    .line 506
    aget-byte v3, v0, v9

    if-ne v10, v3, :cond_93

    aget-byte v3, v0, v8

    if-ne v7, v3, :cond_93

    const/4 v3, 0x3

    .line 511
    new-array v3, v3, [I

    .line 512
    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    aput v5, v3, v6

    .line 513
    invoke-static {v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getDataFileSize([B)I

    move-result v0

    aput v0, v3, v7

    .line 514
    aget v5, v3, v6

    div-int/2addr v0, v5

    const/4 v5, 0x2

    aput v0, v3, v5

    .line 516
    invoke-virtual {v1, v4, v3, v2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto/16 :goto_20a

    .line 508
    :cond_93
    new-instance v0, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;

    invoke-direct {v0}, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;-><init>()V

    throw v0
    :try_end_99
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_99} :catch_43

    .line 598
    :pswitch_99
    :try_start_99
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/os/AsyncResult;

    .line 599
    iget-object v5, v3, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v5, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;

    .line 600
    iget-object v3, v3, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/android/internal/telephony/uicc/IccIoResult;

    .line 601
    iget-object v6, v5, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mOnLoaded:Landroid/os/Message;
    :try_end_a8
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_a8} :catch_52

    .line 602
    :try_start_a8
    iget-object v7, v5, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mPath:Ljava/lang/String;

    .line 604
    check-cast v0, Landroid/os/AsyncResult;

    invoke-virtual {v1, v6, v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->processException(Landroid/os/Message;Landroid/os/AsyncResult;)Z

    move-result v0

    if-eqz v0, :cond_b4

    goto/16 :goto_20a

    .line 608
    :cond_b4
    iget-boolean v0, v5, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mLoadAll:Z

    if-nez v0, :cond_c3

    .line 609
    iget-object v0, v3, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    invoke-virtual {v1, v6, v0, v2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto/16 :goto_20a

    :catch_bf
    move-exception v0

    move-object v4, v6

    goto/16 :goto_1f0

    .line 612
    :cond_c3
    invoke-virtual {v1, v5, v3}, Lcom/android/internal/telephony/uicc/IccFileHandler;->addIccIoResult(Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;Lcom/android/internal/telephony/uicc/IccIoResult;)V

    .line 613
    invoke-virtual {v1, v5}, Lcom/android/internal/telephony/uicc/IccFileHandler;->continueIoRequest(Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;)Z

    move-result v0

    if-eqz v0, :cond_fd

    .line 615
    iget v0, v5, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordNum:I

    iget v3, v5, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mCountRecords:I

    if-le v0, v3, :cond_d9

    .line 616
    iget-object v0, v5, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->results:Ljava/util/ArrayList;

    invoke-virtual {v1, v6, v0, v2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto/16 :goto_20a

    :cond_d9
    if-nez v7, :cond_e1

    .line 619
    iget v0, v5, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mEfid:I

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v7

    :cond_e1
    move-object v11, v7

    .line 622
    iget-object v8, v1, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget v10, v5, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mEfid:I

    iget v12, v5, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordNum:I

    iget v14, v5, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordSize:I

    iget-object v0, v1, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    .line 626
    invoke-virtual {v1, v4, v5}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v18

    const/16 v9, 0xb2

    const/4 v13, 0x4

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v17, v0

    .line 622
    invoke-interface/range {v8 .. v18}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    goto/16 :goto_20a

    .line 630
    :cond_fd
    invoke-virtual {v1, v5, v3, v6}, Lcom/android/internal/telephony/uicc/IccFileHandler;->createDummyRecordsAndSendResult(Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;Lcom/android/internal/telephony/uicc/IccIoResult;Landroid/os/Message;)V
    :try_end_100
    .catch Ljava/lang/Exception; {:try_start_a8 .. :try_end_100} :catch_bf

    goto/16 :goto_20a

    .line 521
    :pswitch_102
    :try_start_102
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/os/AsyncResult;

    .line 522
    iget-object v6, v3, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;

    .line 523
    iget-object v3, v3, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/android/internal/telephony/uicc/IccIoResult;

    .line 524
    iget-object v11, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mOnLoaded:Landroid/os/Message;
    :try_end_111
    .catch Ljava/lang/Exception; {:try_start_102 .. :try_end_111} :catch_52

    .line 526
    :try_start_111
    check-cast v0, Landroid/os/AsyncResult;

    invoke-virtual {v1, v11, v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->processException(Landroid/os/Message;Landroid/os/AsyncResult;)Z

    move-result v0

    if-eqz v0, :cond_124

    .line 527
    const-string v0, "exception caught from EVENT_GET_RECORD_SIZE"

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loge(Ljava/lang/String;)V

    goto/16 :goto_20a

    :catch_120
    move-exception v0

    move-object v4, v11

    goto/16 :goto_1f0

    .line 531
    :cond_124
    iget-object v0, v3, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    .line 532
    iget-object v3, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mPath:Ljava/lang/String;

    .line 534
    aget-byte v9, v0, v9

    if-ne v10, v9, :cond_17c

    .line 538
    aget-byte v8, v0, v8

    if-ne v7, v8, :cond_176

    .line 542
    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    iput v5, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordSize:I

    .line 544
    invoke-static {v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getDataFileSize([B)I

    move-result v0

    .line 546
    iget v5, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordSize:I

    div-int/2addr v0, v5

    iput v0, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mCountRecords:I

    .line 548
    iget-boolean v0, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mLoadAll:Z

    if-eqz v0, :cond_14c

    .line 549
    new-instance v0, Ljava/util/ArrayList;

    iget v5, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mCountRecords:I

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->results:Ljava/util/ArrayList;

    :cond_14c
    if-nez v3, :cond_154

    .line 553
    iget v0, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mEfid:I

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v3

    :cond_154
    move-object v15, v3

    .line 555
    iget-object v12, v1, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget v14, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mEfid:I

    iget v0, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordNum:I

    iget v3, v6, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;->mRecordSize:I

    iget-object v5, v1, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    .line 559
    invoke-virtual {v1, v4, v6}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v22

    const/16 v13, 0xb2

    const/16 v17, 0x4

    const/16 v19, 0x0

    const/16 v20, 0x0

    move/from16 v16, v0

    move/from16 v18, v3

    move-object/from16 v21, v5

    .line 555
    invoke-interface/range {v12 .. v22}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    goto/16 :goto_20a

    .line 539
    :cond_176
    new-instance v0, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;

    invoke-direct {v0}, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;-><init>()V

    throw v0

    .line 535
    :cond_17c
    new-instance v0, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;

    invoke-direct {v0}, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;-><init>()V

    throw v0
    :try_end_182
    .catch Ljava/lang/Exception; {:try_start_111 .. :try_end_182} :catch_120

    .line 639
    :pswitch_182
    :try_start_182
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/os/AsyncResult;

    .line 640
    iget-object v4, v3, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v4, Landroid/os/Message;
    :try_end_18b
    .catch Ljava/lang/Exception; {:try_start_182 .. :try_end_18b} :catch_52

    .line 641
    :try_start_18b
    iget-object v3, v3, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/android/internal/telephony/uicc/IccIoResult;

    .line 643
    check-cast v0, Landroid/os/AsyncResult;

    invoke-virtual {v1, v4, v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->processException(Landroid/os/Message;Landroid/os/AsyncResult;)Z

    move-result v0

    if-eqz v0, :cond_199

    goto/16 :goto_20a

    .line 647
    :cond_199
    iget-object v0, v3, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    invoke-virtual {v1, v4, v0, v2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V
    :try_end_19e
    .catch Ljava/lang/Exception; {:try_start_18b .. :try_end_19e} :catch_43

    goto :goto_20a

    .line 562
    :pswitch_19f
    :try_start_19f
    iget-object v3, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v4, v3

    check-cast v4, Landroid/os/AsyncResult;

    .line 563
    iget-object v5, v4, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v5, Landroid/os/Message;
    :try_end_1a8
    .catch Ljava/lang/Exception; {:try_start_19f .. :try_end_1a8} :catch_52

    .line 564
    :try_start_1a8
    iget-object v4, v4, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v4, Lcom/android/internal/telephony/uicc/IccIoResult;

    .line 566
    check-cast v3, Landroid/os/AsyncResult;

    invoke-virtual {v1, v5, v3}, Lcom/android/internal/telephony/uicc/IccFileHandler;->processException(Landroid/os/Message;Landroid/os/AsyncResult;)Z

    move-result v3

    if-eqz v3, :cond_1b5

    goto :goto_20a

    .line 570
    :cond_1b5
    iget-object v3, v4, Lcom/android/internal/telephony/uicc/IccIoResult;->payload:[B

    .line 572
    iget v13, v0, Landroid/os/Message;->arg1:I

    .line 579
    aget-byte v0, v3, v9

    if-ne v10, v0, :cond_1ea

    .line 583
    aget-byte v0, v3, v8

    if-nez v0, :cond_1e4

    .line 587
    invoke-static {v3}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getDataFileSize([B)I

    move-result v17

    .line 589
    iget-object v11, v1, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {v1, v13}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v14

    iget-object v0, v1, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/4 v3, 0x5

    .line 591
    invoke-virtual {v1, v3, v13, v6, v5}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v21

    const/16 v12, 0xb0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v20, v0

    .line 589
    invoke-interface/range {v11 .. v21}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    goto :goto_20a

    :catch_1e1
    move-exception v0

    move-object v4, v5

    goto :goto_1f0

    .line 584
    :cond_1e4
    new-instance v0, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;

    invoke-direct {v0}, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;-><init>()V

    throw v0

    .line 580
    :cond_1ea
    new-instance v0, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;

    invoke-direct {v0}, Lcom/android/internal/telephony/uicc/IccFileTypeMismatch;-><init>()V

    throw v0
    :try_end_1f0
    .catch Ljava/lang/Exception; {:try_start_1a8 .. :try_end_1f0} :catch_1e1

    :goto_1f0
    if-eqz v4, :cond_1f6

    .line 677
    invoke-virtual {v1, v4, v2, v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto :goto_20a

    .line 679
    :cond_1f6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "uncaught exception"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loge(Ljava/lang/String;)V

    :goto_20a
    return-void

    nop

    :pswitch_data_20c
    .packed-switch 0x4
        :pswitch_19f
        :pswitch_182
        :pswitch_102
        :pswitch_99
        :pswitch_56
        :pswitch_99
        :pswitch_182
        :pswitch_102
        :pswitch_15
    .end packed-switch
.end method

.method public blacklist loadEFImgLinearFixed(ILandroid/os/Message;)V
    .registers 16

    .line 226
    new-instance v0, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;

    const/16 v1, 0x4f20

    invoke-direct {v0, v1, p1, p2}, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;-><init>(IILandroid/os/Message;)V

    const/16 p2, 0xb

    invoke-virtual {p0, p2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v12

    .line 230
    iget-object v2, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 231
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v5

    const/4 v10, 0x0

    iget-object v11, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/16 v3, 0xc0

    const/16 v4, 0x4f20

    const/4 v7, 0x4

    const/16 v8, 0xf

    const/4 v9, 0x0

    move v6, p1

    .line 230
    invoke-interface/range {v2 .. v12}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public blacklist loadEFImgTransparent(IIIILandroid/os/Message;)V
    .registers 18

    move-object v0, p0

    move v2, p1

    const/16 v1, 0xa

    const/4 v3, 0x0

    move-object/from16 v4, p5

    .line 375
    invoke-virtual {p0, v1, p1, v3, v4}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v10

    .line 378
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IccFileHandler: loadEFImgTransparent fileid = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " filePath = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x4f20

    .line 379
    invoke-virtual {p0, v3}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " highOffset = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v4, p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " lowOffset = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v5, p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " length = "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v6, p4

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 378
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->logd(Ljava/lang/String;)V

    .line 388
    iget-object v1, v0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {p0, v3}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v3

    const/4 v8, 0x0

    iget-object v9, v0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/16 v7, 0xb0

    const/4 v11, 0x0

    move-object v0, v1

    move v1, v7

    move-object v7, v11

    invoke-interface/range {v0 .. v10}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public greylist-max-r loadEFLinearFixed(IILandroid/os/Message;)V
    .registers 5
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 213
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFLinearFixed(ILjava/lang/String;ILandroid/os/Message;)V

    return-void
.end method

.method public greylist-max-r loadEFLinearFixed(ILjava/lang/String;ILandroid/os/Message;)V
    .registers 16
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    if-nez p2, :cond_6

    .line 192
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object p2

    :cond_6
    move-object v3, p2

    .line 193
    new-instance p2, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;

    invoke-direct {p2, p1, p3, v3, p4}, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;-><init>(IILjava/lang/String;Landroid/os/Message;)V

    const/4 p3, 0x6

    .line 194
    invoke-virtual {p0, p3, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v10

    .line 197
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/16 v1, 0xc0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xf

    const/4 v7, 0x0

    move v2, p1

    invoke-interface/range {v0 .. v10}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public blacklist loadEFLinearFixedAll(IILandroid/os/Message;)V
    .registers 4

    .line 740
    new-instance p1, Lcom/android/internal/telephony/uicc/IccException;

    const-string p2, "Default loadEFLinearFixedAll exception."

    invoke-direct {p1, p2}, Lcom/android/internal/telephony/uicc/IccException;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p3, p2, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public greylist-max-r loadEFLinearFixedAll(ILandroid/os/Message;)V
    .registers 4
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 325
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFLinearFixedAll(ILjava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public blacklist loadEFLinearFixedAll(ILandroid/os/Message;Z)V
    .registers 4

    .line 736
    new-instance p1, Lcom/android/internal/telephony/uicc/IccException;

    const-string p3, "Default loadEFLinearFixedAll exception."

    invoke-direct {p1, p3}, Lcom/android/internal/telephony/uicc/IccException;-><init>(Ljava/lang/String;)V

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p3, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public greylist-max-r loadEFLinearFixedAll(ILjava/lang/String;Landroid/os/Message;)V
    .registers 15
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    if-nez p2, :cond_6

    .line 306
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object p2

    :cond_6
    move-object v3, p2

    .line 307
    new-instance p2, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;

    invoke-direct {p2, p1, v3, p3}, Lcom/android/internal/telephony/uicc/IccFileHandler$LoadLinearFixedContext;-><init>(ILjava/lang/String;Landroid/os/Message;)V

    const/4 p3, 0x6

    invoke-virtual {p0, p3, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v10

    .line 310
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/16 v1, 0xc0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xf

    const/4 v7, 0x0

    move v2, p1

    invoke-interface/range {v0 .. v10}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public blacklist loadEFTransparent(IILandroid/os/Message;)V
    .registers 18

    move-object v0, p0

    const/4 v1, 0x5

    const/4 v2, 0x0

    move v5, p1

    move-object/from16 v3, p3

    .line 356
    invoke-virtual {p0, v1, p1, v2, v3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v13

    .line 359
    iget-object v3, v0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v6

    const/4 v11, 0x0

    iget-object v12, v0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/16 v4, 0xb0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    move/from16 v9, p2

    invoke-interface/range {v3 .. v13}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public greylist loadEFTransparent(ILandroid/os/Message;)V
    .registers 16
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    const/4 v0, 0x4

    const/4 v1, 0x0

    .line 338
    invoke-virtual {p0, v0, p1, v1, p2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v12

    .line 341
    iget-object v2, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v5

    const/4 v10, 0x0

    iget-object v11, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/16 v3, 0xc0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xf

    const/4 v9, 0x0

    move v4, p1

    invoke-interface/range {v2 .. v12}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public blacklist loadEFTransparent(ILjava/lang/String;Landroid/os/Message;)V
    .registers 4

    .line 754
    new-instance p1, Lcom/android/internal/telephony/uicc/IccException;

    const-string p2, "Default loadEFTransparent exception."

    invoke-direct {p1, p2}, Lcom/android/internal/telephony/uicc/IccException;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p3, p2, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected abstract blacklist logd(Ljava/lang/String;)V
.end method

.method protected abstract blacklist loge(Ljava/lang/String;)V
.end method

.method protected blacklist processException(Landroid/os/Message;Landroid/os/AsyncResult;)Z
    .registers 6

    .line 462
    iget-object v0, p2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/uicc/IccIoResult;

    .line 463
    iget-object p2, p2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p2, :cond_e

    .line 464
    invoke-virtual {p0, p1, v2, p2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto :goto_19

    .line 467
    :cond_e
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/IccIoResult;->getException()Lcom/android/internal/telephony/uicc/IccException;

    move-result-object p2

    if-eqz p2, :cond_18

    .line 469
    invoke-virtual {p0, p1, v2, p2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    return v1
.end method

.method public blacklist readEFLinearFixed(IIILandroid/os/Message;)V
    .registers 5

    .line 780
    new-instance p1, Lcom/android/internal/telephony/uicc/IccException;

    const-string p2, "Default readEFLinearFixed exception."

    invoke-direct {p1, p2}, Lcom/android/internal/telephony/uicc/IccException;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p4, p2, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public blacklist selectEFFile(ILandroid/os/Message;)V
    .registers 4

    .line 791
    new-instance p1, Lcom/android/internal/telephony/uicc/IccException;

    const-string v0, "Default selectEFFile exception."

    invoke-direct {p1, v0}, Lcom/android/internal/telephony/uicc/IccException;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method protected blacklist sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 452
    :cond_3
    invoke-static {p1, p2, p3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 454
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public greylist-max-r updateEFLinearFixed(II[BLjava/lang/String;Landroid/os/Message;)V
    .registers 17
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    move-object v0, p0

    .line 423
    iget-object v1, v0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v3

    move-object v2, p3

    array-length v6, v2

    .line 425
    invoke-static {p3}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v7

    iget-object v9, v0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/16 v2, 0xdc

    const/4 v5, 0x4

    move-object v0, v1

    move v1, v2

    move v2, p1

    move v4, p2

    move-object v8, p4

    move-object/from16 v10, p5

    .line 423
    invoke-interface/range {v0 .. v10}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public greylist-max-r updateEFLinearFixed(ILjava/lang/String;I[BLjava/lang/String;Landroid/os/Message;)V
    .registers 20
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    move-object v0, p0

    if-nez p2, :cond_9

    .line 405
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    goto :goto_a

    :cond_9
    move-object v5, p2

    .line 406
    :goto_a
    iget-object v2, v0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    move-object/from16 v1, p4

    array-length v8, v1

    .line 408
    invoke-static/range {p4 .. p4}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v9

    iget-object v11, v0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/16 v3, 0xdc

    const/4 v7, 0x4

    move v4, p1

    move/from16 v6, p3

    move-object/from16 v10, p5

    move-object/from16 v12, p6

    .line 406
    invoke-interface/range {v2 .. v12}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method

.method public blacklist updateEFTransparent(ILjava/lang/String;[BLandroid/os/Message;)V
    .registers 5

    .line 765
    new-instance p1, Lcom/android/internal/telephony/uicc/IccException;

    const-string p2, "Default updateEFTransparent exception."

    invoke-direct {p1, p2}, Lcom/android/internal/telephony/uicc/IccException;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p4, p2, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->sendResult(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public greylist-max-r updateEFTransparent(I[BLandroid/os/Message;)V
    .registers 15
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
        maxTargetSdk = 0x1e
        trackingBug = 0xa2d2051L
    .end annotation

    .line 435
    iget-object v0, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFPath(I)Ljava/lang/String;

    move-result-object v3

    array-length v6, p2

    .line 437
    invoke-static {p2}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mAid:Ljava/lang/String;

    const/16 v1, 0xd6

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v2, p1

    move-object v10, p3

    .line 435
    invoke-interface/range {v0 .. v10}, Lcom/android/internal/telephony/CommandsInterface;->iccIOForApp(IILjava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    return-void
.end method
