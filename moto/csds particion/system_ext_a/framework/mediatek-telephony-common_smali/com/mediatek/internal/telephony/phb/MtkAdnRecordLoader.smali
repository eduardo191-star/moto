.class public Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
.super Lcom/android/internal/telephony/uicc/AdnRecordLoader;
.source "MtkAdnRecordLoader.java"


# static fields
.field private static blacklist ADN_FILE_SIZE:I = 0x0

.field static final blacklist EVENT_PHB_LOAD_ALL_DONE:I = 0x68

.field static final blacklist EVENT_PHB_LOAD_DONE:I = 0x67

.field static final blacklist EVENT_PHB_QUERY_STAUTS:I = 0x69

.field static final blacklist EVENT_UPDATE_PHB_RECORD_DONE:I = 0x65

.field static final blacklist EVENT_VERIFY_PIN2:I = 0x66

.field static final blacklist LOG_TAG:Ljava/lang/String; = "MtkRecordLoader"


# instance fields
.field private blacklist mAdns:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 66
    const/16 v0, 0xfa

    sput v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->ADN_FILE_SIZE:I

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/uicc/IccFileHandler;)V
    .registers 2
    .param p1, "fh"    # Lcom/android/internal/telephony/uicc/IccFileHandler;

    .line 80
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/AdnRecordLoader;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;)V

    .line 81
    return-void
.end method

.method private blacklist canUseGsm7Bit(Ljava/lang/String;)Z
    .registers 4
    .param p1, "alphaId"    # Ljava/lang/String;

    .line 488
    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/android/internal/telephony/GsmAlphabet;->countGsmSeptets(Ljava/lang/CharSequence;Z)Lcom/android/internal/telephony/GsmAlphabet$TextEncodingDetails;

    move-result-object v1

    if-eqz v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private blacklist encodeATUCS(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p1, "input"    # Ljava/lang/String;

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 497
    .local v0, "output":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2b

    .line 498
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 499
    .local v2, "hexInt":Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_15
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x4

    if-ge v3, v4, :cond_25

    .line 500
    const-string v4, "0"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 499
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 502
    .end local v3    # "j":I
    :cond_25
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 497
    .end local v2    # "hexInt":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 505
    .end local v1    # "i":I
    :cond_2b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private blacklist getAdnRecordFromPhbEntry(Lcom/mediatek/internal/telephony/phb/PhbEntry;)Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .registers 9
    .param p1, "entry"    # Lcom/mediatek/internal/telephony/phb/PhbEntry;

    .line 603
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Parse Adn entry :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkRecordLoader"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    iget-object v0, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->alphaId:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 607
    .local v0, "ba":[B
    const/4 v2, 0x0

    if-nez v0, :cond_27

    .line 608
    const-string v3, "entry.alphaId is null"

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    return-object v2

    .line 613
    :cond_27
    :try_start_27
    new-instance v3, Ljava/lang/String;

    iget-object v4, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->alphaId:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    const-string v5, "utf-16be"

    const/4 v6, 0x0

    invoke-direct {v3, v0, v6, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_37
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_27 .. :try_end_37} :catch_6a

    move-object v1, v3

    .line 618
    .local v1, "alphaId":Ljava/lang/String;
    nop

    .line 622
    iget v2, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->ton:I

    const/16 v3, 0x91

    if-ne v2, v3, :cond_46

    .line 623
    iget-object v2, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkPhoneNumberUtils;->prependPlusToNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .local v2, "number":Ljava/lang/String;
    goto :goto_48

    .line 625
    .end local v2    # "number":Ljava/lang/String;
    :cond_46
    iget-object v2, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    .line 629
    .restart local v2    # "number":Ljava/lang/String;
    :goto_48
    const/16 v3, 0x3f

    const/16 v4, 0x4e

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    .line 631
    const/16 v3, 0x70

    const/16 v4, 0x2c

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    .line 633
    const/16 v3, 0x77

    const/16 v4, 0x3b

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    .line 635
    new-instance v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    iget v5, p1, Lcom/mediatek/internal/telephony/phb/PhbEntry;->index:I

    invoke-direct {v3, v4, v5, v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    return-object v3

    .line 614
    .end local v1    # "alphaId":Ljava/lang/String;
    .end local v2    # "number":Ljava/lang/String;
    :catch_6a
    move-exception v3

    .line 615
    .local v3, "ex":Ljava/io/UnsupportedEncodingException;
    const-string v4, "implausible UnsupportedEncodingException"

    invoke-static {v1, v4, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 617
    return-object v2
.end method

.method private blacklist getPhbStorageType(I)I
    .registers 3
    .param p1, "ef"    # I

    .line 509
    const/4 v0, -0x1

    .line 510
    .local v0, "type":I
    packed-switch p1, :pswitch_data_8

    goto :goto_7

    .line 512
    :pswitch_5
    const/4 v0, 0x0

    .line 513
    nop

    .line 523
    :goto_7
    return v0

    :pswitch_data_8
    .packed-switch 0x6f3a
        :pswitch_5
    .end packed-switch
.end method

.method private blacklist readEntryFromModem(I[I)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "readInfo"    # [I

    .line 580
    array-length v0, p2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1e

    .line 581
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "readEntryToModem, invalid paramters:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkRecordLoader"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    return-void

    .line 592
    :cond_1e
    const/4 v0, 0x0

    aget v1, p2, v0

    add-int/lit8 v1, v1, 0xa

    add-int/lit8 v1, v1, -0x1

    .line 593
    .local v1, "eIndex":I
    const/4 v2, 0x2

    aget v3, p2, v2

    if-le v1, v3, :cond_2c

    .line 594
    aget v1, p2, v2

    .line 597
    :cond_2c
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    iget-object v2, v2, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    aget v0, p2, v0

    .line 598
    const/16 v3, 0x68

    invoke-virtual {p0, v3, p2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 597
    invoke-virtual {v2, p1, v0, v1, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->readPhbEntry(IIILandroid/os/Message;)V

    .line 599
    return-void
.end method

.method private blacklist updatePhb(Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)V
    .registers 6
    .param p1, "adn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p2, "type"    # I

    .line 479
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPin2:Ljava/lang/String;

    if-eqz v0, :cond_14

    .line 480
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    iget-object v0, v0, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPin2:Ljava/lang/String;

    const/16 v2, 0x66

    invoke-virtual {p0, v2, p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/android/internal/telephony/CommandsInterface;->supplyIccPin2(Ljava/lang/String;Landroid/os/Message;)V

    goto :goto_17

    .line 482
    :cond_14
    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->writeEntryToModem(Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)V

    .line 485
    :goto_17
    return-void
.end method

.method private blacklist writeEntryToModem(Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)V
    .registers 10
    .param p1, "adn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p2, "type"    # I

    .line 527
    const/16 v0, 0x81

    .line 528
    .local v0, "ton":I
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getNumber()Ljava/lang/String;

    move-result-object v1

    .line 529
    .local v1, "number":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAlphaTag()Ljava/lang/String;

    move-result-object v2

    .line 532
    .local v2, "alphaId":Ljava/lang/String;
    const/16 v3, 0x2b

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, -0x1

    const-string v6, ""

    if-eq v4, v5, :cond_2e

    .line 533
    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    if-eq v4, v3, :cond_26

    .line 535
    const-string v3, "MtkRecordLoader"

    const-string v4, "There are multiple \'+\' in number"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 537
    :cond_26
    const/16 v0, 0x91

    .line 539
    const-string v3, "+"

    invoke-virtual {v1, v3, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 542
    :cond_2e
    const/16 v3, 0x4e

    const/16 v4, 0x3f

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 544
    const/16 v3, 0x2c

    const/16 v4, 0x70

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 546
    const/16 v3, 0x3b

    const/16 v4, 0x77

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 555
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->encodeATUCS(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 557
    new-instance v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;

    invoke-direct {v3}, Lcom/mediatek/internal/telephony/phb/PhbEntry;-><init>()V

    .line 558
    .local v3, "entry":Lcom/mediatek/internal/telephony/phb/PhbEntry;
    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6e

    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6e

    const/16 v4, 0x81

    if-eq v0, v4, :cond_60

    goto :goto_6e

    .line 566
    :cond_60
    iput p2, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->type:I

    .line 567
    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mRecordNumber:I

    iput v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->index:I

    .line 568
    const/4 v4, 0x0

    iput-object v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    .line 569
    iput v0, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->ton:I

    .line 570
    iput-object v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->alphaId:Ljava/lang/String;

    goto :goto_7a

    .line 560
    :cond_6e
    :goto_6e
    iput p2, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->type:I

    .line 561
    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mRecordNumber:I

    iput v4, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->index:I

    .line 562
    iput-object v1, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    .line 563
    iput v0, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->ton:I

    .line 564
    iput-object v2, v3, Lcom/mediatek/internal/telephony/phb/PhbEntry;->alphaId:Ljava/lang/String;

    .line 573
    :goto_7a
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    iget-object v4, v4, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v4, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 574
    const/16 v5, 0x65

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    .line 573
    invoke-virtual {v4, v3, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->writePhbEntry(Lcom/mediatek/internal/telephony/phb/PhbEntry;Landroid/os/Message;)V

    .line 576
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 21
    .param p1, "msg"    # Landroid/os/Message;

    .line 169
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "MtkRecordLoader"

    const/4 v4, 0x0

    :try_start_7
    iget v0, v2, Landroid/os/Message;->what:I
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_9} :catch_336

    const/4 v5, 0x3

    const-string v6, "load failed"

    const-string v7, ""

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    sparse-switch v0, :sswitch_data_3a4

    goto/16 :goto_313

    .line 377
    :sswitch_16
    :try_start_16
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 378
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v6, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v6, [I

    .line 380
    .local v6, "info":[I
    iget-object v11, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v11, :cond_5a

    .line 385
    iget v11, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    invoke-direct {v1, v11}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->getPhbStorageType(I)I

    move-result v11

    .line 386
    .local v11, "type":I
    new-array v5, v5, [I

    .line 387
    .local v5, "readInfo":[I
    aput v10, v5, v9

    .line 388
    aget v9, v6, v9

    aput v9, v5, v10

    .line 389
    aget v9, v6, v10

    aput v9, v5, v8

    .line 391
    new-instance v9, Ljava/util/ArrayList;

    aget v12, v5, v8

    invoke-direct {v9, v12}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mAdns:Ljava/util/ArrayList;

    .line 392
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_3e
    aget v12, v5, v8

    if-ge v9, v12, :cond_53

    .line 394
    new-instance v12, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    iget v13, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    add-int/lit8 v14, v9, 0x1

    invoke-direct {v12, v13, v14, v7, v7}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 395
    .local v12, "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    iget-object v13, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mAdns:Ljava/util/ArrayList;

    invoke-virtual {v13, v9, v12}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 392
    add-int/lit8 v9, v9, 0x1

    goto :goto_3e

    .line 398
    .end local v9    # "i":I
    .end local v12    # "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :cond_53
    invoke-direct {v1, v11, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->readEntryFromModem(I[I)V

    .line 399
    iput v10, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    .line 400
    goto/16 :goto_313

    .line 381
    .end local v5    # "readInfo":[I
    .end local v11    # "type":I
    :cond_5a
    new-instance v5, Ljava/lang/RuntimeException;

    const-string v7, "PHB Query Info Error"

    iget-object v8, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {v5, v7, v8}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v5

    .line 403
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v6    # "info":[I
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :sswitch_64
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 404
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v5, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v5, [I

    .line 405
    .restart local v5    # "readInfo":[I
    iget-object v6, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v6, [Lcom/mediatek/internal/telephony/phb/PhbEntry;

    .line 407
    .local v6, "entries":[Lcom/mediatek/internal/telephony/phb/PhbEntry;
    iget-object v7, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v7, :cond_e3

    .line 412
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_75
    array-length v11, v6

    if-ge v7, v11, :cond_9c

    .line 413
    aget-object v11, v6, v7

    invoke-direct {v1, v11}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->getAdnRecordFromPhbEntry(Lcom/mediatek/internal/telephony/phb/PhbEntry;)Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    move-result-object v11

    .line 414
    .local v11, "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    if-eqz v11, :cond_90

    .line 415
    iget-object v12, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mAdns:Ljava/util/ArrayList;

    iget v13, v11, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mRecordNumber:I

    sub-int/2addr v13, v10

    invoke-virtual {v12, v13, v11}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 416
    aget v12, v5, v10

    sub-int/2addr v12, v10

    aput v12, v5, v10

    .line 412
    add-int/lit8 v7, v7, 0x1

    goto :goto_75

    .line 420
    :cond_90
    new-instance v9, Ljava/lang/RuntimeException;

    const-string v10, "getAdnRecordFromPhbEntry return null"

    .line 422
    invoke-static {v8}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object v8

    invoke-direct {v9, v10, v8}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v9

    .line 426
    .end local v7    # "i":I
    .end local v11    # "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :cond_9c
    aget v7, v5, v9

    add-int/lit8 v7, v7, 0xa

    aput v7, v5, v9

    .line 428
    aget v7, v5, v10

    if-ltz v7, :cond_c4

    .line 435
    aget v7, v5, v10

    if-eqz v7, :cond_bc

    aget v7, v5, v9

    aget v8, v5, v8

    if-lt v7, v8, :cond_b1

    goto :goto_bc

    .line 440
    :cond_b1
    iget v7, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    invoke-direct {v1, v7}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->getPhbStorageType(I)I

    move-result v7

    .line 441
    .local v7, "type":I
    invoke-direct {v1, v7, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->readEntryFromModem(I[I)V

    .line 443
    goto/16 :goto_313

    .line 437
    .end local v7    # "type":I
    :cond_bc
    :goto_bc
    iget-object v7, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mAdns:Ljava/util/ArrayList;

    iput-object v7, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mResult:Ljava/lang/Object;

    .line 438
    iput v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    goto/16 :goto_313

    .line 429
    :cond_c4
    new-instance v7, Ljava/lang/RuntimeException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "the read entries is not sync with query status: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    aget v10, v5, v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 431
    invoke-static {v8}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object v8

    invoke-direct {v7, v9, v8}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v7

    .line 408
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :cond_e3
    new-instance v7, Ljava/lang/RuntimeException;

    const-string v8, "PHB Read Entries Error"

    iget-object v9, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {v7, v8, v9}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v7

    .line 356
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v5    # "readInfo":[I
    .end local v6    # "entries":[Lcom/mediatek/internal/telephony/phb/PhbEntry;
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :sswitch_ed
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 357
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v5, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v5, [Lcom/mediatek/internal/telephony/phb/PhbEntry;

    .line 359
    .local v5, "entries":[Lcom/mediatek/internal/telephony/phb/PhbEntry;
    iget-object v6, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v6, :cond_105

    .line 364
    aget-object v6, v5, v9

    invoke-direct {v1, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->getAdnRecordFromPhbEntry(Lcom/mediatek/internal/telephony/phb/PhbEntry;)Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    move-result-object v6

    .line 365
    .local v6, "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    iput-object v6, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mResult:Ljava/lang/Object;

    .line 366
    iput v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    .line 368
    goto/16 :goto_313

    .line 360
    .end local v6    # "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :cond_105
    new-instance v6, Ljava/lang/RuntimeException;

    const-string v7, "PHB Read an entry Error"

    iget-object v8, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {v6, v7, v8}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v6

    .line 343
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v5    # "entries":[Lcom/mediatek/internal/telephony/phb/PhbEntry;
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :sswitch_10f
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 344
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v5, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v5, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 346
    .local v5, "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    iget-object v6, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v6, :cond_128

    .line 351
    iget v6, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    invoke-direct {v1, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->getPhbStorageType(I)I

    move-result v6

    invoke-direct {v1, v5, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->writeEntryToModem(Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)V

    .line 352
    iput v10, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    .line 353
    goto/16 :goto_313

    .line 347
    :cond_128
    new-instance v6, Ljava/lang/RuntimeException;

    const-string v7, "PHB Verify PIN2 error"

    iget-object v8, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {v6, v7, v8}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v6

    .line 333
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v5    # "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :sswitch_132
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 334
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v5, :cond_140

    .line 338
    iput v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    .line 339
    iput-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mResult:Ljava/lang/Object;

    .line 340
    goto/16 :goto_313

    .line 335
    :cond_140
    new-instance v5, Ljava/lang/RuntimeException;

    const-string v6, "update PHB EF record failed"

    iget-object v7, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {v5, v6, v7}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v5

    .line 228
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :sswitch_14a
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 229
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    const/4 v5, 0x0

    .line 230
    .local v5, "iccException":Lcom/android/internal/telephony/uicc/IccException;
    iget-object v6, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v6, Lcom/android/internal/telephony/uicc/IccIoResult;

    .line 231
    .local v6, "result":Lcom/android/internal/telephony/uicc/IccIoResult;
    iget-object v7, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v7, :cond_16c

    .line 235
    invoke-virtual {v6}, Lcom/android/internal/telephony/uicc/IccIoResult;->getException()Lcom/android/internal/telephony/uicc/IccException;

    move-result-object v7

    move-object v5, v7

    .line 236
    if-nez v5, :cond_164

    .line 241
    iput v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    .line 242
    iput-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mResult:Ljava/lang/Object;

    .line 243
    goto/16 :goto_313

    .line 237
    :cond_164
    new-instance v7, Ljava/lang/RuntimeException;

    const-string v8, "update EF adn record failed for sw"

    invoke-direct {v7, v8, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v7

    .line 232
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :cond_16c
    new-instance v7, Ljava/lang/RuntimeException;

    const-string v8, "update EF adn record failed"

    iget-object v9, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {v7, v8, v9}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v7

    .line 171
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v5    # "iccException":Lcom/android/internal/telephony/uicc/IccException;
    .end local v6    # "result":Lcom/android/internal/telephony/uicc/IccIoResult;
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :sswitch_176
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 172
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v6, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v6, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 174
    .local v6, "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    iget-object v7, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v7, :cond_21f

    .line 179
    iget-object v7, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v7, [I

    .line 185
    .local v7, "recordSize":[I
    iget v11, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mRecordNumber:I

    .line 186
    .local v11, "recordIndex":I
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[AdnRecordLoader] recordIndex :"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v3, v12}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    array-length v12, v7

    if-ne v12, v5, :cond_215

    aget v5, v7, v8

    if-gt v11, v5, :cond_215

    .line 192
    const-string v5, "[AdnRecordLoader] EVENT_EF_LINEAR_RECORD_SIZE_DONE safe "

    invoke-static {v3, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    const/4 v5, 0x1

    .line 195
    .local v5, "errorNum":I
    const-string v8, "in EVENT_EF_LINEAR_RECORD_SIZE_DONE,call adn.buildAdnString"

    invoke-static {v3, v8}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    aget v8, v7, v9

    invoke-virtual {v6, v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->buildAdnString(I)[B

    move-result-object v8

    .line 198
    .local v8, "data":[B
    if-nez v8, :cond_1f8

    .line 199
    const-string v10, "data is null"

    invoke-static {v3, v10}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    invoke-virtual {v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getErrorNumber()I

    move-result v10

    move v5, v10

    .line 201
    const/4 v10, -0x1

    if-eq v5, v10, :cond_1ea

    .line 205
    const/4 v10, -0x2

    if-eq v5, v10, :cond_1dc

    .line 209
    const/16 v10, -0xf

    if-eq v5, v10, :cond_1d2

    .line 215
    iput v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    .line 216
    iput-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mResult:Ljava/lang/Object;

    .line 217
    goto/16 :goto_313

    .line 211
    :cond_1d2
    new-instance v9, Ljava/lang/RuntimeException;

    const-string v10, "wrong ADN format"

    iget-object v12, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {v9, v10, v12}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v9

    .line 206
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :cond_1dc
    new-instance v9, Ljava/lang/RuntimeException;

    const-string v10, "data is null and TEXT_STRING_TOO_LONG"

    .line 207
    const/16 v12, 0x1f6

    invoke-static {v12}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object v12

    invoke-direct {v9, v10, v12}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v9

    .line 202
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :cond_1ea
    new-instance v9, Ljava/lang/RuntimeException;

    const-string v10, "data is null and DIAL_STRING_TOO_LONG"

    .line 203
    const/16 v12, 0x1f5

    invoke-static {v12}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object v12

    invoke-direct {v9, v10, v12}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v9

    .line 221
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :cond_1f8
    iget-object v12, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    iget v13, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    iget v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    invoke-virtual {v1, v9}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->getEFPath(I)Ljava/lang/String;

    move-result-object v14

    iget-object v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPin2:Ljava/lang/String;

    .line 222
    const/4 v15, 0x5

    invoke-virtual {v1, v15}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->obtainMessage(I)Landroid/os/Message;

    move-result-object v18

    .line 221
    move v15, v11

    move-object/from16 v16, v8

    move-object/from16 v17, v9

    invoke-virtual/range {v12 .. v18}, Lcom/android/internal/telephony/uicc/IccFileHandler;->updateEFLinearFixed(ILjava/lang/String;I[BLjava/lang/String;Landroid/os/Message;)V

    .line 224
    iput v10, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    .line 226
    goto/16 :goto_313

    .line 189
    .end local v5    # "errorNum":I
    .end local v8    # "data":[B
    :cond_215
    new-instance v5, Ljava/lang/RuntimeException;

    const-string v8, "get wrong EF record size format"

    iget-object v9, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {v5, v8, v9}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v5

    .line 175
    .end local v7    # "recordSize":[I
    .end local v11    # "recordIndex":I
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :cond_21f
    new-instance v5, Ljava/lang/RuntimeException;

    const-string v7, "get EF record size failed"

    iget-object v8, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {v5, v7, v8}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v5

    .line 303
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v6    # "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :sswitch_229
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 304
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v5, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v5, Ljava/util/ArrayList;

    .line 306
    .local v5, "datas":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[B>;"
    iget-object v7, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v7, :cond_27e

    .line 310
    new-instance v6, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v6, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mAdns:Ljava/util/ArrayList;

    .line 311
    iget-object v6, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mAdns:Ljava/util/ArrayList;

    iput-object v6, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mResult:Ljava/lang/Object;

    .line 312
    iput v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    .line 314
    const/4 v6, 0x0

    .local v6, "i":I
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    .local v7, "s":I
    :goto_24b
    if-ge v6, v7, :cond_27c

    .line 315
    new-instance v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    iget v11, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    add-int/lit8 v12, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    invoke-direct {v9, v11, v12, v13}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(II[B)V

    .line 316
    .local v9, "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    iget-object v11, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mAdns:Ljava/util/ArrayList;

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 318
    invoke-virtual {v9}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->hasExtendedRecord()Z

    move-result v11

    if-eqz v11, :cond_279

    .line 323
    iget v11, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    add-int/2addr v11, v10

    iput v11, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    .line 325
    iget-object v11, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    iget v12, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mExtensionEF:I

    iget v13, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mExtRecord:I

    .line 327
    invoke-virtual {v1, v8, v9}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v14

    .line 325
    invoke-virtual {v11, v12, v13, v14}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFLinearFixed(IILandroid/os/Message;)V

    .line 314
    :cond_279
    add-int/lit8 v6, v6, 0x1

    goto :goto_24b

    .line 330
    .end local v6    # "i":I
    .end local v7    # "s":I
    .end local v9    # "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :cond_27c
    goto/16 :goto_313

    .line 307
    :cond_27e
    new-instance v7, Ljava/lang/RuntimeException;

    iget-object v8, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {v7, v6, v8}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v7

    .line 276
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v5    # "datas":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[B>;"
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :sswitch_286
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 277
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v5, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v5, [B

    .line 278
    .local v5, "data":[B
    iget-object v6, v0, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v6, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 280
    .local v6, "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    iget-object v8, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v8, :cond_2d0

    .line 281
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ADN extension EF: 0x"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mExtensionEF:I

    .line 282
    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v6, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mExtRecord:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 284
    invoke-static {v5}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 281
    invoke-static {v3, v7}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    invoke-virtual {v6, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->appendExtRecord([B)V

    goto :goto_2d8

    .line 293
    :cond_2d0
    const-string v8, "Failed to read ext record. Clear the number now."

    invoke-static {v3, v8}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    invoke-virtual {v6, v7}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setNumber(Ljava/lang/String;)V

    .line 297
    :goto_2d8
    iget v7, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    sub-int/2addr v7, v10

    iput v7, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    .line 300
    goto :goto_313

    .line 245
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v5    # "data":[B
    .end local v6    # "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :sswitch_2de
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 246
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v5, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v5, [B

    .line 248
    .restart local v5    # "data":[B
    iget-object v7, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v7, :cond_30b

    .line 259
    new-instance v6, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    iget v7, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    iget v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mRecordNumber:I

    invoke-direct {v6, v7, v9, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(II[B)V

    .line 260
    .restart local v6    # "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    iput-object v6, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mResult:Ljava/lang/Object;

    .line 262
    invoke-virtual {v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->hasExtendedRecord()Z

    move-result v7

    if-eqz v7, :cond_313

    .line 267
    iput v10, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    .line 269
    iget-object v7, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    iget v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mExtensionEF:I

    iget v10, v6, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mExtRecord:I

    .line 271
    invoke-virtual {v1, v8, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    .line 269
    invoke-virtual {v7, v9, v10, v8}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFLinearFixed(IILandroid/os/Message;)V

    goto :goto_313

    .line 249
    .end local v6    # "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :cond_30b
    new-instance v7, Ljava/lang/RuntimeException;

    iget-object v8, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-direct {v7, v6, v8}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .end local p1    # "msg":Landroid/os/Message;
    throw v7
    :try_end_313
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_313} :catch_336

    .line 465
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v5    # "data":[B
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;
    .restart local p1    # "msg":Landroid/os/Message;
    :cond_313
    :goto_313
    nop

    .line 467
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    if-eqz v0, :cond_335

    iget v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPendingExtLoads:I

    if-nez v0, :cond_335

    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_335

    .line 468
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    invoke-static {v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v0

    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mResult:Ljava/lang/Object;

    iput-object v3, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    .line 471
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 472
    iput-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    .line 474
    :cond_335
    return-void

    .line 448
    :catch_336
    move-exception v0

    .line 449
    .local v0, "exc":Ljava/lang/RuntimeException;
    iget-object v5, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    if-eqz v5, :cond_3a3

    iget-object v5, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    invoke-virtual {v5}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v5

    if-eqz v5, :cond_3a3

    .line 450
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleMessage RuntimeException: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v5

    if-nez v5, :cond_390

    .line 453
    const-string v5, "handleMessage Null RuntimeException"

    invoke-static {v3, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    invoke-static {v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v3

    new-instance v5, Lcom/android/internal/telephony/CommandException;

    sget-object v6, Lcom/android/internal/telephony/CommandException$Error;->GENERIC_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v5, v6}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    iput-object v5, v3, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    goto :goto_39c

    .line 457
    :cond_390
    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    invoke-static {v3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v5

    iput-object v5, v3, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 459
    :goto_39c
    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    invoke-virtual {v3}, Landroid/os/Message;->sendToTarget()V

    .line 462
    iput-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    .line 464
    :cond_3a3
    return-void

    :sswitch_data_3a4
    .sparse-switch
        0x1 -> :sswitch_2de
        0x2 -> :sswitch_286
        0x3 -> :sswitch_229
        0x4 -> :sswitch_176
        0x5 -> :sswitch_14a
        0x65 -> :sswitch_132
        0x66 -> :sswitch_10f
        0x67 -> :sswitch_ed
        0x68 -> :sswitch_64
        0x69 -> :sswitch_16
    .end sparse-switch
.end method

.method public blacklist loadAllFromEF(IILandroid/os/Message;)V
    .registers 7
    .param p1, "ef"    # I
    .param p2, "extensionEF"    # I
    .param p3, "response"    # Landroid/os/Message;

    .line 112
    const-string v0, "MtkRecordLoader"

    const-string v1, "Usim :loadEFLinearFixedAll"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->getPhbStorageType(I)I

    move-result v0

    .line 114
    .local v0, "type":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_24

    .line 115
    iput p1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    .line 116
    iput p2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mExtensionEF:I

    .line 117
    iput-object p3, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    .line 118
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    iget-object v1, v1, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 120
    const/16 v2, 0x69

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 118
    invoke-virtual {v1, v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->queryPhbStorageInfo(ILandroid/os/Message;)V

    goto :goto_27

    .line 122
    :cond_24
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/uicc/AdnRecordLoader;->loadAllFromEF(IILandroid/os/Message;)V

    .line 124
    :goto_27
    return-void
.end method

.method public blacklist loadFromEF(IIILandroid/os/Message;)V
    .registers 8
    .param p1, "ef"    # I
    .param p2, "extensionEF"    # I
    .param p3, "recordNumber"    # I
    .param p4, "response"    # Landroid/os/Message;

    .line 90
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->getPhbStorageType(I)I

    move-result v0

    .line 91
    .local v0, "type":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1f

    .line 92
    iput p1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    .line 93
    iput p2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mExtensionEF:I

    .line 94
    iput p3, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mRecordNumber:I

    .line 95
    iput-object p4, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    .line 96
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    iget-object v1, v1, Lcom/android/internal/telephony/uicc/IccFileHandler;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 98
    const/16 v2, 0x67

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 96
    invoke-virtual {v1, v0, p3, p3, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->readPhbEntry(IIILandroid/os/Message;)V

    goto :goto_22

    .line 100
    :cond_1f
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/uicc/AdnRecordLoader;->loadFromEF(IIILandroid/os/Message;)V

    .line 102
    :goto_22
    return-void
.end method

.method public blacklist updateEF(Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;IIILjava/lang/String;Landroid/os/Message;)V
    .registers 11
    .param p1, "adn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p2, "ef"    # I
    .param p3, "extensionEF"    # I
    .param p4, "recordNumber"    # I
    .param p5, "pin2"    # Ljava/lang/String;
    .param p6, "response"    # Landroid/os/Message;

    .line 141
    iput p2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mEf:I

    .line 142
    iput p3, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mExtensionEF:I

    .line 143
    iput p4, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mRecordNumber:I

    .line 144
    iput-object p6, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mUserResponse:Landroid/os/Message;

    .line 145
    iput-object p5, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mPin2:Ljava/lang/String;

    .line 147
    invoke-direct {p0, p2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->getPhbStorageType(I)I

    move-result v0

    .line 148
    .local v0, "type":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_15

    .line 149
    invoke-direct {p0, p1, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->updatePhb(Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)V

    goto :goto_23

    .line 151
    :cond_15
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->getEFPath(I)Ljava/lang/String;

    move-result-object v2

    .line 152
    const/4 v3, 0x4

    invoke-virtual {p0, v3, p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 151
    invoke-virtual {v1, p2, v2, v3}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFLinearRecordSize(ILjava/lang/String;Landroid/os/Message;)V

    .line 154
    :goto_23
    return-void
.end method
