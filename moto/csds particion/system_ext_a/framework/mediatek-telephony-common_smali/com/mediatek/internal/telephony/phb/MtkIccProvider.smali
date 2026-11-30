.class public Lcom/mediatek/internal/telephony/phb/MtkIccProvider;
.super Ljava/lang/Object;
.source "MtkIccProvider.java"

# interfaces
.implements Lcom/android/internal/telephony/IccInternalInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/phb/MtkIccProvider$PhbReadyRunnable;
    }
.end annotation


# static fields
.field private static final blacklist ADDRESS_BOOK_COLUMN_NAMES:[Ljava/lang/String;

.field private static final blacklist ADDRESS_SUPPORT_AAS:I = 0x8

.field private static final blacklist ADDRESS_SUPPORT_SNE:I = 0x9

.field protected static final blacklist ADN:I = 0x1

.field protected static final blacklist ADN_ALL:I = 0x9

.field protected static final blacklist ADN_SUB:I = 0x2

.field private static final blacklist DBG:Z

.field protected static final blacklist FDN:I = 0x3

.field protected static final blacklist FDN_SUB:I = 0x4

.field protected static final blacklist SDN:I = 0x5

.field protected static final blacklist SDN_SUB:I = 0x6

.field protected static final blacklist STR_ANR:Ljava/lang/String; = "anr"

.field protected static final blacklist STR_EMAILS:Ljava/lang/String; = "emails"

.field protected static final blacklist STR_INDEX:Ljava/lang/String; = "index"

.field protected static final blacklist STR_NUMBER:Ljava/lang/String; = "number"

.field protected static final blacklist STR_PIN2:Ljava/lang/String; = "pin2"

.field protected static final blacklist STR_TAG:Ljava/lang/String; = "tag"

.field private static final blacklist TAG:Ljava/lang/String; = "MtkIccProvider"

.field protected static final blacklist UPB:I = 0x7

.field protected static final blacklist UPB_SUB:I = 0x8

.field private static blacklist URL_MATCHER:Landroid/content/UriMatcher;


# instance fields
.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mPhbReadyRunnable:Ljava/lang/Runnable;

.field private blacklist mPhbStateChangedIntentReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmPhbReadyRunnable(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->mPhbReadyRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPhbReadyRunnable(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;Ljava/lang/Runnable;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->mPhbReadyRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mloadFromEf(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;II)Landroid/database/MatrixCursor;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadFromEf(II)Landroid/database/MatrixCursor;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 10

    .line 73
    const-string v0, "ro.build.type"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    .line 75
    const-string v8, "aas"

    const-string v9, "sne"

    const-string v1, "index"

    const-string v2, "name"

    const-string v3, "number"

    const-string v4, "emails"

    const-string v5, "additionalNumber"

    const-string v6, "groupIds"

    const-string v7, "_id"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->ADDRESS_BOOK_COLUMN_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/UriMatcher;Landroid/content/Context;)V
    .registers 6
    .param p1, "URL_MATCHER"    # Landroid/content/UriMatcher;
    .param p2, "context"    # Landroid/content/Context;

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1034
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$1;-><init>(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->mPhbStateChangedIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MtkIccProvider URL_MATCHER "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 112
    const-string v0, "pbr"

    const/4 v1, 0x7

    const-string v2, "icc"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 113
    const-string v0, "pbr/subId/#"

    const/16 v1, 0x8

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 114
    sput-object p1, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->URL_MATCHER:Landroid/content/UriMatcher;

    .line 115
    iput-object p2, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->mContext:Landroid/content/Context;

    .line 117
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 118
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "mediatek.intent.action.PHB_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 119
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->mPhbStateChangedIntentReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {p2, v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 122
    return-void
.end method

.method private blacklist addIccRecordToEf(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)I
    .registers 21
    .param p1, "efType"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "number"    # Ljava/lang/String;
    .param p4, "emails"    # [Ljava/lang/String;
    .param p5, "pin2"    # Ljava/lang/String;
    .param p6, "subId"    # I

    .line 638
    move-object v1, p0

    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_68

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addIccRecordToEf: efType=0x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 639
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", name="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 640
    move-object/from16 v10, p2

    invoke-direct {p0, v10}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", number="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v11, p3

    invoke-direct {p0, v11}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", emails="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 641
    if-nez p4, :cond_49

    const-string v2, "null"

    goto :goto_50

    :cond_49
    const/4 v2, 0x0

    aget-object v2, p4, v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_50
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", subscription="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v12, p6

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 638
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_6e

    :cond_68
    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move/from16 v12, p6

    .line 644
    :goto_6e
    const/4 v13, 0x0

    .line 647
    .local v13, "result":I
    :try_start_6f
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v0

    .line 648
    .local v0, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v0, :cond_88

    .line 649
    const-string v5, ""

    const-string v6, ""

    move-object v2, v0

    move/from16 v3, p6

    move v4, p1

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p5

    invoke-interface/range {v2 .. v9}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateAdnRecordsInEfBySearchWithError(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2
    :try_end_87
    .catch Landroid/os/RemoteException; {:try_start_6f .. :try_end_87} :catch_96
    .catch Ljava/lang/SecurityException; {:try_start_6f .. :try_end_87} :catch_89

    move v13, v2

    .line 656
    .end local v0    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_88
    :goto_88
    goto :goto_a3

    .line 654
    :catch_89
    move-exception v0

    .line 655
    .local v0, "ex":Ljava/lang/SecurityException;
    sget-boolean v2, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v2, :cond_a3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_a3

    .line 652
    .end local v0    # "ex":Ljava/lang/SecurityException;
    :catch_96
    move-exception v0

    .line 653
    .local v0, "ex":Landroid/os/RemoteException;
    sget-boolean v2, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v2, :cond_88

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_88

    .line 657
    .end local v0    # "ex":Landroid/os/RemoteException;
    :cond_a3
    :goto_a3
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_bd

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addIccRecordToEf: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 658
    :cond_bd
    return v13
.end method

.method private blacklist addUsimRecordToEf(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 27
    .param p1, "efType"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "number"    # Ljava/lang/String;
    .param p4, "strAnr"    # Ljava/lang/String;
    .param p5, "strEmail"    # Ljava/lang/String;
    .param p6, "strGas"    # Ljava/lang/String;
    .param p7, "subId"    # I

    .line 664
    move-object/from16 v1, p0

    move-object/from16 v2, p5

    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_6b

    .line 665
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "addUSIMRecordToEf: efType="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v15, p1

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", name="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v14, p2

    invoke-direct {v1, v14}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", number="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 666
    move-object/from16 v13, p3

    invoke-direct {v1, v13}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", anr ="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v12, p4

    invoke-direct {v1, v12}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", emails="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 667
    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", subId="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v11, p7

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 665
    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_75

    .line 664
    :cond_6b
    move/from16 v15, p1

    move-object/from16 v14, p2

    move-object/from16 v13, p3

    move-object/from16 v12, p4

    move/from16 v11, p7

    .line 669
    :goto_75
    const/16 v16, 0x0

    .line 671
    .local v16, "result":I
    const/4 v0, 0x0

    .line 672
    .local v0, "emails":[Ljava/lang/String;
    if-eqz v2, :cond_8b

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8b

    .line 673
    const/4 v3, 0x1

    new-array v0, v3, [Ljava/lang/String;

    .line 674
    const/4 v3, 0x0

    aput-object v2, v0, v3

    move-object/from16 v17, v0

    goto :goto_8d

    .line 678
    :cond_8b
    move-object/from16 v17, v0

    .end local v0    # "emails":[Ljava/lang/String;
    .local v17, "emails":[Ljava/lang/String;
    :goto_8d
    :try_start_8d
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v0

    .line 680
    .local v0, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v0, :cond_b2

    .line 681
    const-string v6, ""

    const-string v7, ""

    const-string v8, ""

    const/4 v10, 0x0

    const/16 v18, 0x0

    const/4 v9, 0x0

    move-object v3, v0

    move/from16 v4, p7

    move/from16 v5, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move-object/from16 v14, v18

    move-object/from16 v15, v17

    invoke-interface/range {v3 .. v15}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateUsimPBRecordsInEfBySearchWithError(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3
    :try_end_b0
    .catch Landroid/os/RemoteException; {:try_start_8d .. :try_end_b0} :catch_be
    .catch Ljava/lang/SecurityException; {:try_start_8d .. :try_end_b0} :catch_b5

    move/from16 v16, v3

    .line 688
    .end local v0    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_b2
    move/from16 v0, v16

    goto :goto_c9

    .line 686
    :catch_b5
    move-exception v0

    .line 687
    .local v0, "ex":Ljava/lang/SecurityException;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_c7

    .line 684
    .end local v0    # "ex":Ljava/lang/SecurityException;
    :catch_be
    move-exception v0

    .line 685
    .local v0, "ex":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 688
    .end local v0    # "ex":Landroid/os/RemoteException;
    nop

    .line 689
    :goto_c7
    move/from16 v0, v16

    .end local v16    # "result":I
    .local v0, "result":I
    :goto_c9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "addUsimRecordToEf: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 690
    return v0
.end method

.method private blacklist deleteIccRecordFromEf(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)I
    .registers 22
    .param p1, "efType"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "number"    # Ljava/lang/String;
    .param p4, "emails"    # [Ljava/lang/String;
    .param p5, "pin2"    # Ljava/lang/String;
    .param p6, "subId"    # I

    .line 816
    move-object v1, p0

    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_62

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteIccRecordFromEf: efType=0x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 817
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", name="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 818
    move-object/from16 v10, p2

    invoke-direct {p0, v10}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", number="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v11, p3

    invoke-direct {p0, v11}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", pin2="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 819
    move-object/from16 v12, p5

    invoke-direct {p0, v12}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", subscription="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v13, p6

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 816
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_6a

    :cond_62
    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p5

    move/from16 v13, p6

    .line 821
    :goto_6a
    const/4 v14, 0x0

    .line 824
    .local v14, "result":I
    :try_start_6b
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v0

    .line 825
    .local v0, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v0, :cond_85

    .line 826
    const-string v7, ""

    const-string v8, ""

    move-object v2, v0

    move/from16 v3, p6

    move/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v9, p5

    invoke-interface/range {v2 .. v9}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateAdnRecordsInEfBySearchWithError(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2
    :try_end_84
    .catch Landroid/os/RemoteException; {:try_start_6b .. :try_end_84} :catch_93
    .catch Ljava/lang/SecurityException; {:try_start_6b .. :try_end_84} :catch_86

    move v14, v2

    .line 833
    .end local v0    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_85
    :goto_85
    goto :goto_a0

    .line 831
    :catch_86
    move-exception v0

    .line 832
    .local v0, "ex":Ljava/lang/SecurityException;
    sget-boolean v2, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v2, :cond_a0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_a0

    .line 829
    .end local v0    # "ex":Ljava/lang/SecurityException;
    :catch_93
    move-exception v0

    .line 830
    .local v0, "ex":Landroid/os/RemoteException;
    sget-boolean v2, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v2, :cond_85

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_85

    .line 834
    .end local v0    # "ex":Landroid/os/RemoteException;
    :cond_a0
    :goto_a0
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_ba

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteIccRecordFromEf: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 835
    :cond_ba
    return v14
.end method

.method private blacklist deleteIccRecordFromEfByIndex(IILjava/lang/String;I)I
    .registers 14
    .param p1, "efType"    # I
    .param p2, "nIndex"    # I
    .param p3, "pin2"    # Ljava/lang/String;
    .param p4, "subId"    # I

    .line 839
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_32

    .line 840
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deleteIccRecordFromEfByIndex: efType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pin2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 841
    invoke-direct {p0, p3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 840
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 843
    :cond_32
    const/4 v0, 0x0

    .line 846
    .local v0, "result":I
    :try_start_33
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v1

    .line 848
    .local v1, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v1, :cond_47

    .line 849
    const-string v5, ""

    const-string v6, ""

    .line 850
    move-object v2, v1

    move v3, p4

    move v4, p1

    move v7, p2

    move-object v8, p3

    invoke-interface/range {v2 .. v8}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateAdnRecordsInEfByIndexWithError(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)I

    move-result v2
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_46} :catch_51
    .catch Ljava/lang/SecurityException; {:try_start_33 .. :try_end_46} :catch_48

    move v0, v2

    .line 856
    .end local v1    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_47
    :goto_47
    goto :goto_5a

    .line 854
    :catch_48
    move-exception v1

    .line 855
    .local v1, "ex":Ljava/lang/SecurityException;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_5a

    .line 852
    .end local v1    # "ex":Ljava/lang/SecurityException;
    :catch_51
    move-exception v1

    .line 853
    .local v1, "ex":Landroid/os/RemoteException;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .end local v1    # "ex":Landroid/os/RemoteException;
    goto :goto_47

    .line 857
    :goto_5a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteIccRecordFromEfByIndex: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 858
    return v0
.end method

.method private blacklist deleteUsimRecordFromEf(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)I
    .registers 25
    .param p1, "efType"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "number"    # Ljava/lang/String;
    .param p4, "emails"    # [Ljava/lang/String;
    .param p5, "subId"    # I

    .line 863
    move-object/from16 v1, p0

    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_3f

    .line 864
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteUsimRecordFromEf: efType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v15, p1

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", name="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 865
    move-object/from16 v14, p2

    invoke-direct {v1, v14}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", number="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v13, p3

    invoke-direct {v1, v13}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 864
    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_45

    .line 863
    :cond_3f
    move/from16 v15, p1

    move-object/from16 v14, p2

    move-object/from16 v13, p3

    .line 867
    :goto_45
    const/16 v16, 0x0

    .line 870
    .local v16, "result":I
    :try_start_47
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v0

    .line 872
    .local v0, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v0, :cond_6e

    .line 873
    const-string v7, ""

    const-string v10, ""

    const-string v11, ""

    const-string v12, ""

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, v0

    move/from16 v3, p5

    move/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v13, v17

    move-object/from16 v14, v18

    invoke-interface/range {v2 .. v14}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateUsimPBRecordsInEfBySearchWithError(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2
    :try_end_6c
    .catch Landroid/os/RemoteException; {:try_start_47 .. :try_end_6c} :catch_7a
    .catch Ljava/lang/SecurityException; {:try_start_47 .. :try_end_6c} :catch_71

    move/from16 v16, v2

    .line 880
    .end local v0    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_6e
    move/from16 v0, v16

    goto :goto_85

    .line 878
    :catch_71
    move-exception v0

    .line 879
    .local v0, "ex":Ljava/lang/SecurityException;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_83

    .line 876
    .end local v0    # "ex":Ljava/lang/SecurityException;
    :catch_7a
    move-exception v0

    .line 877
    .local v0, "ex":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 880
    .end local v0    # "ex":Landroid/os/RemoteException;
    nop

    .line 881
    :goto_83
    move/from16 v0, v16

    .end local v16    # "result":I
    .local v0, "result":I
    :goto_85
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "deleteUsimRecordFromEf: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 882
    return v0
.end method

.method private blacklist deleteUsimRecordFromEfByIndex(III)I
    .registers 15
    .param p1, "efType"    # I
    .param p2, "nIndex"    # I
    .param p3, "subId"    # I

    .line 886
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_24

    .line 887
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deleteUsimRecordFromEfByIndex: efType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 889
    :cond_24
    const/4 v0, 0x0

    .line 892
    .local v0, "result":I
    :try_start_25
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v1

    .line 894
    .local v1, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v1, :cond_3c

    .line 895
    const-string v5, ""

    const-string v6, ""

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, v1

    move v3, p3

    move v4, p1

    move v10, p2

    invoke-interface/range {v2 .. v10}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateUsimPBRecordsInEfByIndexWithError(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)I

    move-result v2
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_3b} :catch_46
    .catch Ljava/lang/SecurityException; {:try_start_25 .. :try_end_3b} :catch_3d

    move v0, v2

    .line 902
    .end local v1    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_3c
    :goto_3c
    goto :goto_4f

    .line 900
    :catch_3d
    move-exception v1

    .line 901
    .local v1, "ex":Ljava/lang/SecurityException;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_4f

    .line 898
    .end local v1    # "ex":Ljava/lang/SecurityException;
    :catch_46
    move-exception v1

    .line 899
    .local v1, "ex":Landroid/os/RemoteException;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .end local v1    # "ex":Landroid/os/RemoteException;
    goto :goto_3c

    .line 903
    :goto_4f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteUsimRecordFromEfByIndex: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 904
    return v0
.end method

.method private blacklist getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    .registers 2

    .line 963
    nop

    .line 964
    const-string v0, "mtksimphonebook"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 963
    invoke-static {v0}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v0

    .line 966
    .local v0, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    return-object v0
.end method

.method private blacklist getMaskString(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "str"    # Ljava/lang/String;

    .line 1025
    if-nez p1, :cond_5

    .line 1026
    const-string v0, "null"

    return-object v0

    .line 1027
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_2b

    .line 1028
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    shr-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "xxxxx"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1030
    :cond_2b
    const-string v0, "xx"

    return-object v0
.end method

.method private blacklist getRequestSubId(Landroid/net/Uri;)I
    .registers 6
    .param p1, "url"    # Landroid/net/Uri;

    .line 969
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getRequestSubId url: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 972
    :cond_1a
    :try_start_1a
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_22
    .catch Ljava/lang/NumberFormatException; {:try_start_1a .. :try_end_22} :catch_23

    return v0

    .line 973
    :catch_23
    move-exception v0

    .line 974
    .local v0, "ex":Ljava/lang/NumberFormatException;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown URL "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private blacklist loadAllSimContacts(I)Landroid/database/Cursor;
    .registers 11
    .param p1, "efType"    # I

    .line 167
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    .line 168
    .local v0, "subscriptionManager":Landroid/telephony/SubscriptionManager;
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionIdList()[I

    move-result-object v1

    .line 169
    .local v1, "subIdList":[I
    array-length v2, v1

    new-array v2, v2, [Landroid/database/Cursor;

    .line 171
    .local v2, "result":[Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 172
    .local v3, "i":I
    array-length v4, v1

    const/4 v5, 0x0

    :goto_10
    if-ge v5, v4, :cond_38

    aget v6, v1, v5

    .line 173
    .local v6, "subId":I
    add-int/lit8 v7, v3, 0x1

    .end local v3    # "i":I
    .local v7, "i":I
    invoke-direct {p0, p1, v6}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadFromEf(II)Landroid/database/MatrixCursor;

    move-result-object v8

    aput-object v8, v2, v3

    .line 174
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "loadAllSimContacts: subId="

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v8, "MtkIccProvider"

    invoke-static {v8, v3}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    .end local v6    # "subId":I
    add-int/lit8 v5, v5, 0x1

    move v3, v7

    goto :goto_10

    .line 177
    .end local v7    # "i":I
    .restart local v3    # "i":I
    :cond_38
    new-instance v4, Landroid/database/MergeCursor;

    invoke-direct {v4, v2}, Landroid/database/MergeCursor;-><init>([Landroid/database/Cursor;)V

    return-object v4
.end method

.method private blacklist loadFromEf(II)Landroid/database/MatrixCursor;
    .registers 8
    .param p1, "efType"    # I
    .param p2, "subId"    # I

    .line 181
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_2e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "loadFromEf: efType=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 182
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", subscription="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 181
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 184
    :cond_2e
    const/4 v0, 0x0

    .line 186
    .local v0, "adnRecords":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    :try_start_2f
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v1

    .line 187
    .local v1, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v1, :cond_3a

    .line 188
    invoke-interface {v1, p2, p1}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->getAdnRecordsInEfForSubscriber(II)Ljava/util/List;

    move-result-object v2
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_39} :catch_48
    .catch Ljava/lang/SecurityException; {:try_start_2f .. :try_end_39} :catch_3b

    move-object v0, v2

    .line 194
    .end local v1    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_3a
    :goto_3a
    goto :goto_55

    .line 192
    :catch_3b
    move-exception v1

    .line 193
    .local v1, "ex":Ljava/lang/SecurityException;
    sget-boolean v2, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v2, :cond_55

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_55

    .line 190
    .end local v1    # "ex":Ljava/lang/SecurityException;
    :catch_48
    move-exception v1

    .line 191
    .local v1, "ex":Landroid/os/RemoteException;
    sget-boolean v2, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v2, :cond_3a

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_3a

    .line 196
    .end local v1    # "ex":Landroid/os/RemoteException;
    :cond_55
    :goto_55
    if-eqz v0, :cond_a2

    .line 198
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 199
    .local v1, "N":I
    new-instance v2, Landroid/database/MatrixCursor;

    sget-object v3, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->ADDRESS_BOOK_COLUMN_NAMES:[Ljava/lang/String;

    invoke-direct {v2, v3, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V

    .line 200
    .local v2, "cursor":Landroid/database/MatrixCursor;
    sget-boolean v3, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v3, :cond_7c

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "adnRecords.size="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 201
    :cond_7c
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_7d
    if-ge v3, v1, :cond_8b

    .line 202
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    invoke-direct {p0, v4, v2, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadRecord(Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;Landroid/database/MatrixCursor;I)V

    .line 201
    add-int/lit8 v3, v3, 0x1

    goto :goto_7d

    .line 204
    .end local v3    # "i":I
    :cond_8b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "query success, size = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 205
    return-object v2

    .line 208
    .end local v1    # "N":I
    .end local v2    # "cursor":Landroid/database/MatrixCursor;
    :cond_a2
    const-string v1, "MtkIccProvider"

    const-string v2, "Cannot load ADN records"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    new-instance v1, Landroid/database/MatrixCursor;

    sget-object v2, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->ADDRESS_BOOK_COLUMN_NAMES:[Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object v1
.end method

.method private blacklist loadRecord(Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;Landroid/database/MatrixCursor;I)V
    .registers 19
    .param p1, "record"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p2, "cursor"    # Landroid/database/MatrixCursor;
    .param p3, "id"    # I

    .line 914
    sget-object v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->ADDRESS_BOOK_COLUMN_NAMES:[Ljava/lang/String;

    array-length v0, v0

    .line 915
    .local v0, "len":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9c

    .line 916
    new-array v1, v0, [Ljava/lang/Object;

    .line 917
    .local v1, "contact":[Ljava/lang/Object;
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAlphaTag()Ljava/lang/String;

    move-result-object v2

    .line 918
    .local v2, "alphaTag":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getNumber()Ljava/lang/String;

    move-result-object v3

    .line 919
    .local v3, "number":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getEmails()[Ljava/lang/String;

    move-result-object v4

    .line 920
    .local v4, "emails":[Ljava/lang/String;
    const/4 v5, 0x0

    .line 921
    .local v5, "anr":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getGrpIds()Ljava/lang/String;

    move-result-object v6

    .line 922
    .local v6, "grpIds":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getRecId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    .line 924
    .local v7, "index":Ljava/lang/String;
    const/16 v8, 0x8

    if-lt v0, v8, :cond_33

    .line 925
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAasIndex()I

    move-result v9

    .line 926
    .local v9, "aasIndex":I
    const/4 v10, 0x7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v1, v10

    .line 928
    .end local v9    # "aasIndex":I
    :cond_33
    const/16 v9, 0x9

    if-lt v0, v9, :cond_3d

    .line 929
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getSne()Ljava/lang/String;

    move-result-object v9

    .line 930
    .local v9, "sne":Ljava/lang/String;
    aput-object v9, v1, v8

    .line 932
    .end local v9    # "sne":Ljava/lang/String;
    :cond_3d
    sget-boolean v8, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v8, :cond_5b

    .line 933
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "loadRecord: record:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-object/from16 v9, p1

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move-object v10, p0

    invoke-direct {p0, v8}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_5e

    .line 932
    :cond_5b
    move-object v10, p0

    move-object/from16 v9, p1

    .line 935
    :goto_5e
    const/4 v8, 0x0

    aput-object v7, v1, v8

    .line 936
    const/4 v11, 0x1

    aput-object v2, v1, v11

    .line 937
    const/4 v11, 0x2

    aput-object v3, v1, v11

    .line 939
    if-eqz v4, :cond_85

    .line 940
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 941
    .local v11, "emailString":Ljava/lang/StringBuilder;
    array-length v12, v4

    :goto_6f
    if-ge v8, v12, :cond_7e

    aget-object v13, v4, v8

    .line 942
    .local v13, "email":Ljava/lang/String;
    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 943
    const-string v14, ","

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 941
    .end local v13    # "email":Ljava/lang/String;
    add-int/lit8 v8, v8, 0x1

    goto :goto_6f

    .line 945
    :cond_7e
    const/4 v8, 0x3

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v1, v8

    .line 947
    .end local v11    # "emailString":Ljava/lang/StringBuilder;
    :cond_85
    const/4 v8, 0x4

    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAdditionalNumber()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v1, v8

    .line 948
    const/4 v8, 0x5

    aput-object v6, v1, v8

    .line 949
    const/4 v8, 0x6

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v1, v8

    .line 950
    move-object/from16 v8, p2

    invoke-virtual {v8, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_a1

    .line 915
    .end local v1    # "contact":[Ljava/lang/Object;
    .end local v2    # "alphaTag":Ljava/lang/String;
    .end local v3    # "number":Ljava/lang/String;
    .end local v4    # "emails":[Ljava/lang/String;
    .end local v5    # "anr":Ljava/lang/String;
    .end local v6    # "grpIds":Ljava/lang/String;
    .end local v7    # "index":Ljava/lang/String;
    :cond_9c
    move-object v10, p0

    move-object/from16 v9, p1

    move-object/from16 v8, p2

    .line 952
    :goto_a1
    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "msg"    # Ljava/lang/String;

    .line 955
    const-string v0, "MtkIccProvider"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 956
    return-void
.end method

.method private blacklist logi(Ljava/lang/String;)V
    .registers 3
    .param p1, "msg"    # Ljava/lang/String;

    .line 959
    const-string v0, "MtkIccProvider"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 960
    return-void
.end method

.method private blacklist normalizeValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p1, "inVal"    # Ljava/lang/String;

    .line 368
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 370
    .local v0, "len":I
    if-nez v0, :cond_10

    .line 371
    sget-boolean v1, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v1, :cond_f

    const-string v1, "len of input String is 0"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 372
    :cond_f
    return-object p1

    .line 374
    :cond_10
    move-object v1, p1

    .line 376
    .local v1, "retVal":Ljava/lang/String;
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x27

    if-ne v2, v3, :cond_29

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v3, :cond_29

    .line 377
    add-int/lit8 v2, v0, -0x1

    const/4 v3, 0x1

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 380
    :cond_29
    return-object v1
.end method

.method private blacklist updateIccRecordInEf(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 24
    .param p1, "efType"    # I
    .param p2, "oldName"    # Ljava/lang/String;
    .param p3, "oldNumber"    # Ljava/lang/String;
    .param p4, "newName"    # Ljava/lang/String;
    .param p5, "newNumber"    # Ljava/lang/String;
    .param p6, "pin2"    # Ljava/lang/String;
    .param p7, "subId"    # I

    .line 695
    move-object/from16 v1, p0

    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_73

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateIccRecordInEf: efType=0x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 696
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", oldname="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 697
    move-object/from16 v10, p2

    invoke-direct {v1, v10}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", oldnumber="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v11, p3

    invoke-direct {v1, v11}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", newname="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 698
    move-object/from16 v12, p4

    invoke-direct {v1, v12}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", newnumber="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v13, p5

    invoke-direct {v1, v13}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", subscription="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v14, p7

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 695
    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_7d

    :cond_73
    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p4

    move-object/from16 v13, p5

    move/from16 v14, p7

    .line 701
    :goto_7d
    const/4 v15, 0x0

    .line 704
    .local v15, "result":I
    :try_start_7e
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v0

    .line 705
    .local v0, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v0, :cond_98

    .line 706
    move-object v2, v0

    move/from16 v3, p7

    move/from16 v4, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    invoke-interface/range {v2 .. v9}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateAdnRecordsInEfBySearchWithError(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2
    :try_end_97
    .catch Landroid/os/RemoteException; {:try_start_7e .. :try_end_97} :catch_a6
    .catch Ljava/lang/SecurityException; {:try_start_7e .. :try_end_97} :catch_99

    move v15, v2

    .line 713
    .end local v0    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_98
    :goto_98
    goto :goto_b3

    .line 711
    :catch_99
    move-exception v0

    .line 712
    .local v0, "ex":Ljava/lang/SecurityException;
    sget-boolean v2, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v2, :cond_b3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_b3

    .line 709
    .end local v0    # "ex":Ljava/lang/SecurityException;
    :catch_a6
    move-exception v0

    .line 710
    .local v0, "ex":Landroid/os/RemoteException;
    sget-boolean v2, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v2, :cond_98

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_98

    .line 714
    .end local v0    # "ex":Landroid/os/RemoteException;
    :cond_b3
    :goto_b3
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_cd

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateIccRecordInEf: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 715
    :cond_cd
    return v15
.end method

.method private blacklist updateIccRecordInEfByIndex(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 16
    .param p1, "efType"    # I
    .param p2, "nIndex"    # I
    .param p3, "newName"    # Ljava/lang/String;
    .param p4, "newNumber"    # Ljava/lang/String;
    .param p5, "pin2"    # Ljava/lang/String;
    .param p6, "subId"    # I

    .line 720
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_40

    .line 721
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateIccRecordInEfByIndex: efType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", newname="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 722
    invoke-direct {p0, p3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", newnumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 723
    invoke-direct {p0, p4}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 721
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 725
    :cond_40
    const/4 v0, 0x0

    .line 728
    .local v0, "result":I
    :try_start_41
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v1

    .line 730
    .local v1, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v1, :cond_53

    .line 731
    move-object v2, v1

    move v3, p6

    move v4, p1

    move-object v5, p3

    move-object v6, p4

    move v7, p2

    move-object v8, p5

    invoke-interface/range {v2 .. v8}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateAdnRecordsInEfByIndexWithError(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)I

    move-result v2
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_52} :catch_5d
    .catch Ljava/lang/SecurityException; {:try_start_41 .. :try_end_52} :catch_54

    move v0, v2

    .line 738
    .end local v1    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_53
    :goto_53
    goto :goto_66

    .line 736
    :catch_54
    move-exception v1

    .line 737
    .local v1, "ex":Ljava/lang/SecurityException;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_66

    .line 734
    .end local v1    # "ex":Ljava/lang/SecurityException;
    :catch_5d
    move-exception v1

    .line 735
    .local v1, "ex":Landroid/os/RemoteException;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .end local v1    # "ex":Landroid/os/RemoteException;
    goto :goto_53

    .line 739
    :goto_66
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateIccRecordInEfByIndex: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 740
    return v0
.end method

.method private blacklist updateUsimPBRecordsByIndexWithError(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;II)I
    .registers 8
    .param p1, "efType"    # I
    .param p2, "newAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p3, "index"    # I
    .param p4, "subId"    # I

    .line 1003
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_2e

    .line 1004
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateUsimPBRecordsByIndexWithError subId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",index:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",newAdn:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 1007
    :cond_2e
    const/4 v0, 0x0

    .line 1010
    .local v0, "result":I
    :try_start_2f
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v1

    .line 1012
    .local v1, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v1, :cond_3a

    .line 1013
    invoke-interface {v1, p4, p1, p2, p3}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateUsimPBRecordsByIndexWithError(IILcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)I

    move-result v2
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_39} :catch_44
    .catch Ljava/lang/SecurityException; {:try_start_2f .. :try_end_39} :catch_3b

    move v0, v2

    .line 1019
    .end local v1    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_3a
    :goto_3a
    goto :goto_4d

    .line 1017
    :catch_3b
    move-exception v1

    .line 1018
    .local v1, "ex":Ljava/lang/SecurityException;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_4d

    .line 1015
    .end local v1    # "ex":Ljava/lang/SecurityException;
    :catch_44
    move-exception v1

    .line 1016
    .local v1, "ex":Landroid/os/RemoteException;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .end local v1    # "ex":Landroid/os/RemoteException;
    goto :goto_3a

    .line 1020
    :goto_4d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateUsimPBRecordsByIndexWithError: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 1021
    return v0
.end method

.method private blacklist updateUsimPBRecordsBySearchWithError(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)I
    .registers 8
    .param p1, "efType"    # I
    .param p2, "oldAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p3, "newAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p4, "subId"    # I

    .line 980
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_2e

    .line 981
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateUsimPBRecordsBySearchWithError subId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",oldAdn:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",newAdn:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 984
    :cond_2e
    const/4 v0, 0x0

    .line 987
    .local v0, "result":I
    :try_start_2f
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v1

    .line 989
    .local v1, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v1, :cond_3a

    .line 990
    invoke-interface {v1, p4, p1, p2, p3}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateUsimPBRecordsBySearchWithError(IILcom/mediatek/internal/telephony/phb/MtkAdnRecord;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;)I

    move-result v2
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_39} :catch_44
    .catch Ljava/lang/SecurityException; {:try_start_2f .. :try_end_39} :catch_3b

    move v0, v2

    .line 996
    .end local v1    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_3a
    :goto_3a
    goto :goto_4d

    .line 994
    :catch_3b
    move-exception v1

    .line 995
    .local v1, "ex":Ljava/lang/SecurityException;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_4d

    .line 992
    .end local v1    # "ex":Ljava/lang/SecurityException;
    :catch_44
    move-exception v1

    .line 993
    .local v1, "ex":Landroid/os/RemoteException;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .end local v1    # "ex":Landroid/os/RemoteException;
    goto :goto_3a

    .line 997
    :goto_4d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateUsimPBRecordsBySearchWithError: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 998
    return v0
.end method

.method private blacklist updateUsimRecordInEf(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 29
    .param p1, "efType"    # I
    .param p2, "oldName"    # Ljava/lang/String;
    .param p3, "oldNumber"    # Ljava/lang/String;
    .param p4, "newName"    # Ljava/lang/String;
    .param p5, "newNumber"    # Ljava/lang/String;
    .param p6, "strAnr"    # Ljava/lang/String;
    .param p7, "strEmail"    # Ljava/lang/String;
    .param p8, "subId"    # I

    .line 746
    move-object/from16 v1, p0

    move-object/from16 v2, p7

    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_7f

    .line 747
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateUsimRecordInEf: efType="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v15, p1

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", oldname="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 748
    move-object/from16 v14, p2

    invoke-direct {v1, v14}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", oldnumber="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 749
    move-object/from16 v13, p3

    invoke-direct {v1, v13}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", newname="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 750
    move-object/from16 v12, p4

    invoke-direct {v1, v12}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", newnumber="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 751
    move-object/from16 v11, p5

    invoke-direct {v1, v11}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", anr ="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 752
    move-object/from16 v10, p6

    invoke-direct {v1, v10}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", emails="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 753
    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 747
    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_8b

    .line 746
    :cond_7f
    move/from16 v15, p1

    move-object/from16 v14, p2

    move-object/from16 v13, p3

    move-object/from16 v12, p4

    move-object/from16 v11, p5

    move-object/from16 v10, p6

    .line 755
    :goto_8b
    const/16 v16, 0x0

    .line 757
    .local v16, "result":I
    const/4 v0, 0x0

    .line 758
    .local v0, "emails":[Ljava/lang/String;
    if-eqz v2, :cond_99

    .line 759
    const/4 v3, 0x1

    new-array v0, v3, [Ljava/lang/String;

    .line 760
    const/4 v3, 0x0

    aput-object v2, v0, v3

    move-object/from16 v17, v0

    goto :goto_9b

    .line 758
    :cond_99
    move-object/from16 v17, v0

    .line 764
    .end local v0    # "emails":[Ljava/lang/String;
    .local v17, "emails":[Ljava/lang/String;
    :goto_9b
    :try_start_9b
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v0

    .line 766
    .local v0, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v0, :cond_c3

    .line 767
    const-string v8, ""

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v9, 0x0

    move-object v3, v0

    move/from16 v4, p8

    move/from16 v5, p1

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v10, v18

    move-object/from16 v11, p4

    move-object/from16 v12, p5

    move-object/from16 v13, p6

    move-object/from16 v14, v19

    move-object/from16 v15, v17

    invoke-interface/range {v3 .. v15}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateUsimPBRecordsInEfBySearchWithError(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3
    :try_end_c1
    .catch Landroid/os/RemoteException; {:try_start_9b .. :try_end_c1} :catch_cf
    .catch Ljava/lang/SecurityException; {:try_start_9b .. :try_end_c1} :catch_c6

    move/from16 v16, v3

    .line 775
    .end local v0    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_c3
    move/from16 v0, v16

    goto :goto_da

    .line 773
    :catch_c6
    move-exception v0

    .line 774
    .local v0, "ex":Ljava/lang/SecurityException;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_d8

    .line 771
    .end local v0    # "ex":Ljava/lang/SecurityException;
    :catch_cf
    move-exception v0

    .line 772
    .local v0, "ex":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 775
    .end local v0    # "ex":Landroid/os/RemoteException;
    nop

    .line 776
    :goto_d8
    move/from16 v0, v16

    .end local v16    # "result":I
    .local v0, "result":I
    :goto_da
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateUsimRecordInEf: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 777
    return v0
.end method

.method private blacklist updateUsimRecordInEfByIndex(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .registers 26
    .param p1, "efType"    # I
    .param p2, "nIndex"    # I
    .param p3, "newName"    # Ljava/lang/String;
    .param p4, "newNumber"    # Ljava/lang/String;
    .param p5, "strAnr"    # Ljava/lang/String;
    .param p6, "strEmail"    # Ljava/lang/String;
    .param p7, "subId"    # I

    .line 784
    move-object/from16 v1, p0

    move-object/from16 v2, p6

    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v0, :cond_6b

    .line 785
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateUsimRecordInEfByIndex: efType="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v12, p1

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", Index="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v13, p2

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", newname="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 786
    move-object/from16 v14, p3

    invoke-direct {v1, v14}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", newnumber="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 787
    move-object/from16 v15, p4

    invoke-direct {v1, v15}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", anr ="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 788
    move-object/from16 v11, p5

    invoke-direct {v1, v11}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", emails="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 785
    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_75

    .line 784
    :cond_6b
    move/from16 v12, p1

    move/from16 v13, p2

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    move-object/from16 v11, p5

    .line 790
    :goto_75
    const/16 v16, 0x0

    .line 792
    .local v16, "result":I
    const/4 v0, 0x0

    .line 793
    .local v0, "emails":[Ljava/lang/String;
    if-eqz v2, :cond_83

    .line 794
    const/4 v3, 0x1

    new-array v0, v3, [Ljava/lang/String;

    .line 795
    const/4 v3, 0x0

    aput-object v2, v0, v3

    move-object/from16 v17, v0

    goto :goto_85

    .line 793
    :cond_83
    move-object/from16 v17, v0

    .line 799
    .end local v0    # "emails":[Ljava/lang/String;
    .local v17, "emails":[Ljava/lang/String;
    :goto_85
    :try_start_85
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getIccPhbService()Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;

    move-result-object v0

    .line 801
    .local v0, "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    if-eqz v0, :cond_a1

    .line 802
    const/4 v9, 0x0

    move-object v3, v0

    move/from16 v4, p7

    move/from16 v5, p1

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v10, v17

    move/from16 v11, p2

    invoke-interface/range {v3 .. v11}, Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;->updateUsimPBRecordsInEfByIndexWithError(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)I

    move-result v3
    :try_end_9f
    .catch Landroid/os/RemoteException; {:try_start_85 .. :try_end_9f} :catch_ad
    .catch Ljava/lang/SecurityException; {:try_start_85 .. :try_end_9f} :catch_a4

    move/from16 v16, v3

    .line 809
    .end local v0    # "iccIpb":Lcom/mediatek/internal/telephony/phb/IMtkIccPhoneBook;
    :cond_a1
    move/from16 v0, v16

    goto :goto_b8

    .line 807
    :catch_a4
    move-exception v0

    .line 808
    .local v0, "ex":Ljava/lang/SecurityException;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_b6

    .line 805
    .end local v0    # "ex":Ljava/lang/SecurityException;
    :catch_ad
    move-exception v0

    .line 806
    .local v0, "ex":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 809
    .end local v0    # "ex":Landroid/os/RemoteException;
    nop

    .line 810
    :goto_b6
    move/from16 v0, v16

    .end local v16    # "result":I
    .local v0, "result":I
    :goto_b8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateUsimRecordInEfByIndex: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 811
    return v0
.end method


# virtual methods
.method public blacklist delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 26
    .param p1, "url"    # Landroid/net/Uri;
    .param p2, "where"    # Ljava/lang/String;
    .param p3, "whereArgs"    # [Ljava/lang/String;

    .line 388
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "delete "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 389
    sget-object v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->URL_MATCHER:Landroid/content/UriMatcher;

    invoke-virtual {v0, v8}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v9

    .line 390
    .local v9, "match":I
    packed-switch v9, :pswitch_data_1e0

    .line 421
    :pswitch_23
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot insert into URL: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 417
    :pswitch_3c
    const/16 v0, 0x4f30

    .line 418
    .local v0, "efType":I
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v1

    .line 419
    .local v1, "subId":I
    move v10, v0

    move v11, v1

    goto :goto_71

    .line 412
    .end local v0    # "efType":I
    .end local v1    # "subId":I
    :pswitch_45
    const/16 v0, 0x4f30

    .line 413
    .restart local v0    # "efType":I
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v1

    .line 414
    .restart local v1    # "subId":I
    move v10, v0

    move v11, v1

    goto :goto_71

    .line 407
    .end local v0    # "efType":I
    .end local v1    # "subId":I
    :pswitch_4e
    const/16 v0, 0x6f3b

    .line 408
    .restart local v0    # "efType":I
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v1

    .line 409
    .restart local v1    # "subId":I
    move v10, v0

    move v11, v1

    goto :goto_71

    .line 402
    .end local v0    # "efType":I
    .end local v1    # "subId":I
    :pswitch_57
    const/16 v0, 0x6f3b

    .line 403
    .restart local v0    # "efType":I
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v1

    .line 404
    .restart local v1    # "subId":I
    move v10, v0

    move v11, v1

    goto :goto_71

    .line 397
    .end local v0    # "efType":I
    .end local v1    # "subId":I
    :pswitch_60
    const/16 v0, 0x6f3a

    .line 398
    .restart local v0    # "efType":I
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v1

    .line 399
    .restart local v1    # "subId":I
    move v10, v0

    move v11, v1

    goto :goto_71

    .line 392
    .end local v0    # "efType":I
    .end local v1    # "subId":I
    :pswitch_69
    const/16 v0, 0x6f3a

    .line 393
    .restart local v0    # "efType":I
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v1

    .line 394
    .restart local v1    # "subId":I
    move v10, v0

    move v11, v1

    .line 426
    .end local v0    # "efType":I
    .end local v1    # "subId":I
    .local v10, "efType":I
    .local v11, "subId":I
    :goto_71
    const-string v0, ""

    .line 427
    .local v0, "tag":Ljava/lang/String;
    const-string v1, ""

    .line 428
    .local v1, "number":Ljava/lang/String;
    const/4 v2, 0x0

    .line 429
    .local v2, "emails":[Ljava/lang/String;
    const/4 v3, 0x0

    .line 430
    .local v3, "pin2":Ljava/lang/String;
    const/4 v4, -0x1

    .line 432
    .local v4, "nIndex":I
    const-string v5, " AND "

    move-object/from16 v12, p2

    invoke-virtual {v12, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 433
    .local v13, "tokens":[Ljava/lang/String;
    array-length v5, v13

    move-object v14, v0

    move-object v15, v1

    move-object/from16 v16, v2

    move-object v6, v3

    move v0, v5

    move v5, v4

    .line 435
    .end local v1    # "number":Ljava/lang/String;
    .end local v2    # "emails":[Ljava/lang/String;
    .end local v3    # "pin2":Ljava/lang/String;
    .end local v4    # "nIndex":I
    .local v0, "n":I
    .local v5, "nIndex":I
    .local v6, "pin2":Ljava/lang/String;
    .local v14, "tag":Ljava/lang/String;
    .local v15, "number":Ljava/lang/String;
    .local v16, "emails":[Ljava/lang/String;
    :goto_88
    const/4 v1, -0x1

    add-int/lit8 v17, v0, -0x1

    .end local v0    # "n":I
    .local v17, "n":I
    const/4 v0, 0x0

    if-ltz v17, :cond_10c

    .line 436
    aget-object v2, v13, v17

    .line 437
    .local v2, "param":Ljava/lang/String;
    const/16 v3, 0x3d

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 438
    .local v3, "index":I
    if-ne v3, v1, :cond_b3

    .line 439
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "resolve: bad whereClause parameter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkIccProvider"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    move/from16 v0, v17

    goto :goto_88

    .line 444
    :cond_b3
    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 445
    .local v0, "key":Ljava/lang/String;
    add-int/lit8 v1, v3, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 454
    .local v1, "val":Ljava/lang/String;
    const-string v4, "index"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d3

    .line 455
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    move v5, v4

    .end local v5    # "nIndex":I
    .restart local v4    # "nIndex":I
    goto :goto_108

    .line 456
    .end local v4    # "nIndex":I
    .restart local v5    # "nIndex":I
    :cond_d3
    const-string v4, "tag"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e1

    .line 457
    invoke-direct {v7, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->normalizeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v14, v4

    .end local v14    # "tag":Ljava/lang/String;
    .local v4, "tag":Ljava/lang/String;
    goto :goto_108

    .line 458
    .end local v4    # "tag":Ljava/lang/String;
    .restart local v14    # "tag":Ljava/lang/String;
    :cond_e1
    const-string v4, "number"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_ef

    .line 459
    invoke-direct {v7, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->normalizeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v15, v4

    .end local v15    # "number":Ljava/lang/String;
    .local v4, "number":Ljava/lang/String;
    goto :goto_108

    .line 460
    .end local v4    # "number":Ljava/lang/String;
    .restart local v15    # "number":Ljava/lang/String;
    :cond_ef
    const-string v4, "emails"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_fb

    .line 462
    const/4 v4, 0x0

    move-object/from16 v16, v4

    .end local v16    # "emails":[Ljava/lang/String;
    .local v4, "emails":[Ljava/lang/String;
    goto :goto_108

    .line 463
    .end local v4    # "emails":[Ljava/lang/String;
    .restart local v16    # "emails":[Ljava/lang/String;
    :cond_fb
    const-string v4, "pin2"

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_108

    .line 464
    invoke-direct {v7, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->normalizeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v6, v4

    .line 466
    .end local v0    # "key":Ljava/lang/String;
    .end local v1    # "val":Ljava/lang/String;
    .end local v2    # "param":Ljava/lang/String;
    .end local v3    # "index":I
    :cond_108
    :goto_108
    move/from16 v0, v17

    goto/16 :goto_88

    .line 467
    :cond_10c
    const/16 v18, 0x0

    .line 468
    .local v18, "result":I
    const-string v4, "delete result = "

    const/4 v1, 0x7

    const/16 v2, 0x8

    if-lez v5, :cond_158

    .line 469
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "delete index is "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 470
    if-eq v1, v9, :cond_13a

    if-ne v2, v9, :cond_130

    goto :goto_13a

    .line 474
    :cond_130
    const-string v0, "deleteIccRecordFromEfByIndex "

    invoke-direct {v7, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 475
    invoke-direct {v7, v10, v5, v6, v11}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->deleteIccRecordFromEfByIndex(IILjava/lang/String;I)I

    move-result v0

    .end local v18    # "result":I
    .local v0, "result":I
    goto :goto_143

    .line 471
    .end local v0    # "result":I
    .restart local v18    # "result":I
    :cond_13a
    :goto_13a
    const-string v0, "deleteUsimRecordFromEfByIndex "

    invoke-direct {v7, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 472
    invoke-direct {v7, v10, v5, v11}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->deleteUsimRecordFromEfByIndex(III)I

    move-result v0

    .line 477
    .end local v18    # "result":I
    .restart local v0    # "result":I
    :goto_143
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 478
    return v0

    .line 481
    .end local v0    # "result":I
    .restart local v18    # "result":I
    :cond_158
    const/16 v3, 0x6f3b

    if-ne v10, v3, :cond_164

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_164

    .line 482
    const/4 v0, -0x5

    return v0

    .line 486
    :cond_164
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_171

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_171

    .line 487
    return v0

    .line 490
    :cond_171
    if-eq v1, v9, :cond_197

    if-ne v2, v9, :cond_17d

    move/from16 v20, v5

    move-object/from16 v21, v6

    move/from16 v19, v9

    move-object v9, v4

    goto :goto_19e

    .line 500
    :cond_17d
    const-string v0, "deleteIccRecordFromEf "

    invoke-direct {v7, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 501
    move-object/from16 v0, p0

    move v1, v10

    move-object v2, v14

    move-object v3, v15

    move/from16 v19, v9

    move-object v9, v4

    .end local v9    # "match":I
    .local v19, "match":I
    move-object/from16 v4, v16

    move/from16 v20, v5

    .end local v5    # "nIndex":I
    .local v20, "nIndex":I
    move-object v5, v6

    move-object/from16 v21, v6

    .end local v6    # "pin2":Ljava/lang/String;
    .local v21, "pin2":Ljava/lang/String;
    move v6, v11

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->deleteIccRecordFromEf(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .end local v18    # "result":I
    .restart local v0    # "result":I
    goto :goto_1ca

    .line 490
    .end local v0    # "result":I
    .end local v19    # "match":I
    .end local v20    # "nIndex":I
    .end local v21    # "pin2":Ljava/lang/String;
    .restart local v5    # "nIndex":I
    .restart local v6    # "pin2":Ljava/lang/String;
    .restart local v9    # "match":I
    .restart local v18    # "result":I
    :cond_197
    move/from16 v20, v5

    move-object/from16 v21, v6

    move/from16 v19, v9

    move-object v9, v4

    .line 491
    .end local v5    # "nIndex":I
    .end local v6    # "pin2":Ljava/lang/String;
    .end local v9    # "match":I
    .restart local v19    # "match":I
    .restart local v20    # "nIndex":I
    .restart local v21    # "pin2":Ljava/lang/String;
    :goto_19e
    sget-object v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->ADDRESS_BOOK_COLUMN_NAMES:[Ljava/lang/String;

    array-length v0, v0

    if-lt v0, v2, :cond_1b9

    .line 492
    const-string v0, "updateUsimPBRecordsBySearchWithError "

    invoke-direct {v7, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 493
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    const-string v1, ""

    invoke-direct {v0, v14, v15, v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    invoke-direct {v2, v1, v1, v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v7, v10, v0, v2, v11}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->updateUsimPBRecordsBySearchWithError(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)I

    move-result v0

    .end local v18    # "result":I
    .restart local v0    # "result":I
    goto :goto_1ca

    .line 496
    .end local v0    # "result":I
    .restart local v18    # "result":I
    :cond_1b9
    const-string v0, "deleteUsimRecordFromEf "

    invoke-direct {v7, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 497
    move-object/from16 v0, p0

    move v1, v10

    move-object v2, v14

    move-object v3, v15

    move-object/from16 v4, v16

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->deleteUsimRecordFromEf(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)I

    move-result v0

    .line 504
    .end local v18    # "result":I
    .restart local v0    # "result":I
    :goto_1ca
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 505
    return v0

    nop

    :pswitch_data_1e0
    .packed-switch 0x1
        :pswitch_69
        :pswitch_60
        :pswitch_57
        :pswitch_4e
        :pswitch_23
        :pswitch_23
        :pswitch_45
        :pswitch_3c
    .end packed-switch
.end method

.method public blacklist insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 25
    .param p1, "url"    # Landroid/net/Uri;
    .param p2, "initialValues"    # Landroid/content/ContentValues;

    .line 216
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    const/4 v0, 0x0

    .line 219
    .local v0, "pin2":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insert "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v8, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 220
    sget-object v1, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->URL_MATCHER:Landroid/content/UriMatcher;

    invoke-virtual {v1, v9}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v11

    .line 221
    .local v11, "match":I
    const-string v12, "Cannot insert into URL: "

    const-string v1, "pin2"

    packed-switch v11, :pswitch_data_24a

    .line 255
    :pswitch_2a
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 250
    :pswitch_41
    const/16 v1, 0x4f30

    .line 251
    .local v1, "efType":I
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v2

    .line 252
    .local v2, "subId":I
    move-object v13, v0

    move v14, v1

    move v15, v2

    goto :goto_84

    .line 245
    .end local v1    # "efType":I
    .end local v2    # "subId":I
    :pswitch_4b
    const/16 v1, 0x4f30

    .line 246
    .restart local v1    # "efType":I
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v2

    .line 247
    .restart local v2    # "subId":I
    move-object v13, v0

    move v14, v1

    move v15, v2

    goto :goto_84

    .line 239
    .end local v1    # "efType":I
    .end local v2    # "subId":I
    :pswitch_55
    const/16 v2, 0x6f3b

    .line 240
    .local v2, "efType":I
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v3

    .line 241
    .local v3, "subId":I
    invoke-virtual {v10, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 242
    move-object v13, v0

    move v14, v2

    move v15, v3

    goto :goto_84

    .line 233
    .end local v2    # "efType":I
    .end local v3    # "subId":I
    :pswitch_63
    const/16 v2, 0x6f3b

    .line 234
    .restart local v2    # "efType":I
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v3

    .line 235
    .restart local v3    # "subId":I
    invoke-virtual {v10, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 236
    move-object v13, v0

    move v14, v2

    move v15, v3

    goto :goto_84

    .line 228
    .end local v2    # "efType":I
    .end local v3    # "subId":I
    :pswitch_71
    const/16 v1, 0x6f3a

    .line 229
    .restart local v1    # "efType":I
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v2

    .line 230
    .local v2, "subId":I
    move-object v13, v0

    move v14, v1

    move v15, v2

    goto :goto_84

    .line 223
    .end local v1    # "efType":I
    .end local v2    # "subId":I
    :pswitch_7b
    const/16 v1, 0x6f3a

    .line 224
    .restart local v1    # "efType":I
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v2

    .line 225
    .restart local v2    # "subId":I
    move-object v13, v0

    move v14, v1

    move v15, v2

    .line 259
    .end local v0    # "pin2":Ljava/lang/String;
    .end local v1    # "efType":I
    .end local v2    # "subId":I
    .local v13, "pin2":Ljava/lang/String;
    .local v14, "efType":I
    .local v15, "subId":I
    :goto_84
    const-string v0, "tag"

    invoke-virtual {v10, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 260
    .local v16, "tag":Ljava/lang/String;
    const-string v0, "number"

    invoke-virtual {v10, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 261
    .local v17, "number":Ljava/lang/String;
    const/16 v18, 0x0

    .line 262
    .local v18, "result":I
    const/4 v0, 0x7

    const/16 v1, 0x8

    if-eq v0, v11, :cond_e6

    if-ne v1, v11, :cond_9a

    goto :goto_e6

    .line 313
    :cond_9a
    if-nez v17, :cond_a1

    .line 314
    const-string v17, ""

    move-object/from16 v7, v17

    goto :goto_a3

    .line 313
    :cond_a1
    move-object/from16 v7, v17

    .line 316
    .end local v17    # "number":Ljava/lang/String;
    .local v7, "number":Ljava/lang/String;
    :goto_a3
    if-nez v16, :cond_aa

    .line 317
    const-string v16, ""

    move-object/from16 v6, v16

    goto :goto_ac

    .line 316
    :cond_aa
    move-object/from16 v6, v16

    .line 319
    .end local v16    # "tag":Ljava/lang/String;
    .local v6, "tag":Ljava/lang/String;
    :goto_ac
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addIccRecordToEf:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {v8, v7}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",tag:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {v8, v6}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 320
    const/4 v4, 0x0

    move-object/from16 v0, p0

    move v1, v14

    move-object v2, v6

    move-object v3, v7

    move-object v5, v13

    move-object/from16 v16, v6

    .end local v6    # "tag":Ljava/lang/String;
    .restart local v16    # "tag":Ljava/lang/String;
    move v6, v15

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->addIccRecordToEf(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    move-object/from16 v6, v16

    .end local v18    # "result":I
    .local v0, "result":I
    goto/16 :goto_1e6

    .line 263
    .end local v0    # "result":I
    .end local v7    # "number":Ljava/lang/String;
    .restart local v17    # "number":Ljava/lang/String;
    .restart local v18    # "result":I
    :cond_e6
    :goto_e6
    const-string v0, "gas"

    invoke-virtual {v10, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 264
    .local v7, "strGas":Ljava/lang/String;
    const-string v0, "anr"

    invoke-virtual {v10, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 265
    .local v6, "strAnr":Ljava/lang/String;
    const-string v0, "emails"

    invoke-virtual {v10, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 266
    .local v5, "strEmail":Ljava/lang/String;
    sget-object v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->ADDRESS_BOOK_COLUMN_NAMES:[Ljava/lang/String;

    array-length v0, v0

    if-lt v0, v1, :cond_1c9

    .line 267
    const-string v0, "aas"

    invoke-virtual {v10, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 268
    .local v0, "aasIndex":Ljava/lang/Integer;
    if-nez v17, :cond_10a

    .line 269
    const-string v17, ""

    move-object/from16 v1, v17

    goto :goto_10c

    .line 268
    :cond_10a
    move-object/from16 v1, v17

    .line 271
    .end local v17    # "number":Ljava/lang/String;
    .local v1, "number":Ljava/lang/String;
    :goto_10c
    if-nez v16, :cond_113

    .line 272
    const-string v16, ""

    move-object/from16 v2, v16

    goto :goto_115

    .line 271
    :cond_113
    move-object/from16 v2, v16

    .line 274
    .end local v16    # "tag":Ljava/lang/String;
    .local v2, "tag":Ljava/lang/String;
    :goto_115
    new-instance v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    const/4 v4, 0x0

    invoke-direct {v3, v14, v4, v2, v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 275
    .local v3, "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    invoke-virtual {v3, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAnr(Ljava/lang/String;)V

    .line 276
    const-string v4, "anr2"

    invoke-virtual {v10, v4}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v17

    move-object/from16 v19, v1

    .end local v1    # "number":Ljava/lang/String;
    .local v19, "number":Ljava/lang/String;
    if-eqz v17, :cond_154

    .line 277
    invoke-virtual {v10, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 278
    .local v4, "strAnr2":Ljava/lang/String;
    sget-boolean v17, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v17, :cond_14d

    .line 279
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v2

    .end local v2    # "tag":Ljava/lang/String;
    .local v20, "tag":Ljava/lang/String;
    const-string v2, "insert anr2: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {v8, v4}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v8, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_14f

    .line 278
    .end local v20    # "tag":Ljava/lang/String;
    .restart local v2    # "tag":Ljava/lang/String;
    :cond_14d
    move-object/from16 v20, v2

    .line 281
    .end local v2    # "tag":Ljava/lang/String;
    .restart local v20    # "tag":Ljava/lang/String;
    :goto_14f
    const/4 v1, 0x1

    invoke-virtual {v3, v4, v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAnr(Ljava/lang/String;I)V

    goto :goto_156

    .line 276
    .end local v4    # "strAnr2":Ljava/lang/String;
    .end local v20    # "tag":Ljava/lang/String;
    .restart local v2    # "tag":Ljava/lang/String;
    :cond_154
    move-object/from16 v20, v2

    .line 283
    .end local v2    # "tag":Ljava/lang/String;
    .restart local v20    # "tag":Ljava/lang/String;
    :goto_156
    const-string v1, "anr3"

    invoke-virtual {v10, v1}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_184

    .line 284
    invoke-virtual {v10, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 285
    .local v1, "strAnr3":Ljava/lang/String;
    sget-boolean v2, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v2, :cond_180

    .line 286
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "insert anr3: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {v8, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getMaskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v8, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 288
    :cond_180
    const/4 v2, 0x2

    invoke-virtual {v3, v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAnr(Ljava/lang/String;I)V

    .line 290
    .end local v1    # "strAnr3":Ljava/lang/String;
    :cond_184
    invoke-virtual {v3, v7}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setGrpIds(Ljava/lang/String;)V

    .line 291
    const/4 v1, 0x0

    .line 292
    .local v1, "emails":[Ljava/lang/String;
    const-string v2, ""

    if-eqz v5, :cond_198

    invoke-virtual {v5, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_198

    .line 293
    const/4 v4, 0x1

    new-array v1, v4, [Ljava/lang/String;

    .line 294
    const/4 v4, 0x0

    aput-object v5, v1, v4

    .line 296
    :cond_198
    invoke-virtual {v3, v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setEmails([Ljava/lang/String;)V

    .line 297
    if-eqz v0, :cond_1a4

    .line 298
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAasIndex(I)V

    .line 300
    :cond_1a4
    sget-object v4, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->ADDRESS_BOOK_COLUMN_NAMES:[Ljava/lang/String;

    array-length v4, v4

    move-object/from16 v21, v0

    .end local v0    # "aasIndex":Ljava/lang/Integer;
    .local v21, "aasIndex":Ljava/lang/Integer;
    const/16 v0, 0x9

    if-lt v4, v0, :cond_1b6

    .line 301
    const-string v0, "sne"

    invoke-virtual {v10, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 302
    .local v0, "sne":Ljava/lang/String;
    invoke-virtual {v3, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setSne(Ljava/lang/String;)V

    .line 305
    .end local v0    # "sne":Ljava/lang/String;
    :cond_1b6
    const-string v0, "updateUsimPBRecordsBySearchWithError "

    invoke-direct {v8, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 306
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    invoke-direct {v0, v2, v2, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v8, v14, v0, v3, v15}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->updateUsimPBRecordsBySearchWithError(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)I

    move-result v0

    .line 308
    .end local v1    # "emails":[Ljava/lang/String;
    .end local v3    # "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v18    # "result":I
    .end local v21    # "aasIndex":Ljava/lang/Integer;
    .local v0, "result":I
    move-object/from16 v17, v19

    move-object/from16 v16, v20

    goto :goto_1e2

    .line 309
    .end local v0    # "result":I
    .end local v19    # "number":Ljava/lang/String;
    .end local v20    # "tag":Ljava/lang/String;
    .restart local v16    # "tag":Ljava/lang/String;
    .restart local v17    # "number":Ljava/lang/String;
    .restart local v18    # "result":I
    :cond_1c9
    const-string v0, "addUsimRecordToEf "

    invoke-direct {v8, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 310
    move-object/from16 v0, p0

    move v1, v14

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    move-object v4, v6

    move-object/from16 v19, v5

    .end local v5    # "strEmail":Ljava/lang/String;
    .local v19, "strEmail":Ljava/lang/String;
    move-object/from16 v20, v6

    .end local v6    # "strAnr":Ljava/lang/String;
    .local v20, "strAnr":Ljava/lang/String;
    move-object v6, v7

    move-object/from16 v21, v7

    .end local v7    # "strGas":Ljava/lang/String;
    .local v21, "strGas":Ljava/lang/String;
    move v7, v15

    invoke-direct/range {v0 .. v7}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->addUsimRecordToEf(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 312
    .end local v18    # "result":I
    .end local v19    # "strEmail":Ljava/lang/String;
    .end local v20    # "strAnr":Ljava/lang/String;
    .end local v21    # "strGas":Ljava/lang/String;
    .restart local v0    # "result":I
    :goto_1e2
    move-object/from16 v6, v16

    move-object/from16 v7, v17

    .line 323
    .end local v16    # "tag":Ljava/lang/String;
    .end local v17    # "number":Ljava/lang/String;
    .local v6, "tag":Ljava/lang/String;
    .local v7, "number":Ljava/lang/String;
    :goto_1e6
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "content://icc/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 325
    .local v1, "buf":Ljava/lang/StringBuilder;
    if-gtz v0, :cond_1f8

    .line 326
    const-string v2, "error/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 327
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_239

    .line 329
    :cond_1f8
    packed-switch v11, :pswitch_data_25e

    .line 353
    :pswitch_1fb
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 350
    :pswitch_212
    const-string v2, "pbr/subId/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
    goto :goto_236

    .line 346
    :pswitch_218
    const-string v2, "pbr/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    goto :goto_236

    .line 343
    :pswitch_21e
    const-string v2, "fdn/subId/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    goto :goto_236

    .line 339
    :pswitch_224
    const-string v2, "fdn/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    goto :goto_236

    .line 335
    :pswitch_22a
    const-string v2, "adn/subId/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    goto :goto_236

    .line 331
    :pswitch_230
    const-string v2, "adn/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    nop

    .line 358
    :goto_236
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 361
    :goto_239
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 362
    .local v2, "resultUri":Landroid/net/Uri;
    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v8, v3}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 364
    return-object v2

    nop

    :pswitch_data_24a
    .packed-switch 0x1
        :pswitch_7b
        :pswitch_71
        :pswitch_63
        :pswitch_55
        :pswitch_2a
        :pswitch_2a
        :pswitch_4b
        :pswitch_41
    .end packed-switch

    :pswitch_data_25e
    .packed-switch 0x1
        :pswitch_230
        :pswitch_22a
        :pswitch_224
        :pswitch_21e
        :pswitch_1fb
        :pswitch_1fb
        :pswitch_218
        :pswitch_212
    .end packed-switch
.end method

.method public blacklist query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 11
    .param p1, "url"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sort"    # Ljava/lang/String;

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "query "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 128
    sget-object v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->URL_MATCHER:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    const/16 v1, 0x4f30

    const/16 v2, 0x6f49

    const/16 v3, 0x6f3b

    const/16 v4, 0x6f3a

    packed-switch v0, :pswitch_data_92

    .line 161
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown URL "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 158
    :pswitch_40
    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadAllSimContacts(I)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 155
    :pswitch_45
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v0

    invoke-direct {p0, v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadFromEf(II)Landroid/database/MatrixCursor;

    move-result-object v0

    return-object v0

    .line 151
    :pswitch_4e
    nop

    .line 152
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v0

    .line 151
    invoke-direct {p0, v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadFromEf(II)Landroid/database/MatrixCursor;

    move-result-object v0

    return-object v0

    .line 148
    :pswitch_58
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v0

    invoke-direct {p0, v2, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadFromEf(II)Landroid/database/MatrixCursor;

    move-result-object v0

    return-object v0

    .line 144
    :pswitch_61
    nop

    .line 145
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v0

    .line 144
    invoke-direct {p0, v2, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadFromEf(II)Landroid/database/MatrixCursor;

    move-result-object v0

    return-object v0

    .line 141
    :pswitch_6b
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v0

    invoke-direct {p0, v3, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadFromEf(II)Landroid/database/MatrixCursor;

    move-result-object v0

    return-object v0

    .line 137
    :pswitch_74
    nop

    .line 138
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v0

    .line 137
    invoke-direct {p0, v3, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadFromEf(II)Landroid/database/MatrixCursor;

    move-result-object v0

    return-object v0

    .line 134
    :pswitch_7e
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v0

    invoke-direct {p0, v4, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadFromEf(II)Landroid/database/MatrixCursor;

    move-result-object v0

    return-object v0

    .line 130
    :pswitch_87
    nop

    .line 131
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v0

    .line 130
    invoke-direct {p0, v4, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->loadFromEf(II)Landroid/database/MatrixCursor;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_92
    .packed-switch 0x1
        :pswitch_87
        :pswitch_7e
        :pswitch_74
        :pswitch_6b
        :pswitch_61
        :pswitch_58
        :pswitch_4e
        :pswitch_45
        :pswitch_40
    .end packed-switch
.end method

.method public blacklist update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 32
    .param p1, "url"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "where"    # Ljava/lang/String;
    .param p4, "whereArgs"    # [Ljava/lang/String;

    .line 511
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    const/4 v0, 0x0

    .line 515
    .local v0, "pin2":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "update "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v9, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 516
    sget-object v1, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->URL_MATCHER:Landroid/content/UriMatcher;

    invoke-virtual {v1, v10}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v12

    .line 517
    .local v12, "match":I
    const-string v1, "pin2"

    packed-switch v12, :pswitch_data_262

    .line 551
    :pswitch_28
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown URL "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 546
    :pswitch_41
    const/16 v1, 0x4f30

    .line 547
    .local v1, "efType":I
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v2

    .line 548
    .local v2, "subId":I
    move-object v13, v0

    move v14, v1

    move v15, v2

    goto :goto_84

    .line 541
    .end local v1    # "efType":I
    .end local v2    # "subId":I
    :pswitch_4b
    const/16 v1, 0x4f30

    .line 542
    .restart local v1    # "efType":I
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v2

    .line 543
    .restart local v2    # "subId":I
    move-object v13, v0

    move v14, v1

    move v15, v2

    goto :goto_84

    .line 535
    .end local v1    # "efType":I
    .end local v2    # "subId":I
    :pswitch_55
    const/16 v2, 0x6f3b

    .line 536
    .local v2, "efType":I
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v3

    .line 537
    .local v3, "subId":I
    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 538
    move-object v13, v0

    move v14, v2

    move v15, v3

    goto :goto_84

    .line 529
    .end local v2    # "efType":I
    .end local v3    # "subId":I
    :pswitch_63
    const/16 v2, 0x6f3b

    .line 530
    .restart local v2    # "efType":I
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v3

    .line 531
    .restart local v3    # "subId":I
    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 532
    move-object v13, v0

    move v14, v2

    move v15, v3

    goto :goto_84

    .line 524
    .end local v2    # "efType":I
    .end local v3    # "subId":I
    :pswitch_71
    const/16 v1, 0x6f3a

    .line 525
    .restart local v1    # "efType":I
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->getRequestSubId(Landroid/net/Uri;)I

    move-result v2

    .line 526
    .local v2, "subId":I
    move-object v13, v0

    move v14, v1

    move v15, v2

    goto :goto_84

    .line 519
    .end local v1    # "efType":I
    .end local v2    # "subId":I
    :pswitch_7b
    const/16 v1, 0x6f3a

    .line 520
    .restart local v1    # "efType":I
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result v2

    .line 521
    .restart local v2    # "subId":I
    move-object v13, v0

    move v14, v1

    move v15, v2

    .line 554
    .end local v0    # "pin2":Ljava/lang/String;
    .end local v1    # "efType":I
    .end local v2    # "subId":I
    .local v13, "pin2":Ljava/lang/String;
    .local v14, "efType":I
    .local v15, "subId":I
    :goto_84
    const-string v0, "tag"

    invoke-virtual {v11, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 555
    .local v8, "tag":Ljava/lang/String;
    const-string v0, "number"

    invoke-virtual {v11, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 556
    .local v7, "number":Ljava/lang/String;
    const/16 v16, 0x0

    .line 557
    .local v16, "emails":[Ljava/lang/String;
    const-string v0, "newTag"

    invoke-virtual {v11, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 558
    .local v17, "newTag":Ljava/lang/String;
    const-string v0, "newNumber"

    invoke-virtual {v11, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 559
    .local v18, "newNumber":Ljava/lang/String;
    const-string v0, "index"

    invoke-virtual {v11, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v19

    .line 560
    .local v19, "idInt":Ljava/lang/Integer;
    const/4 v0, 0x0

    .line 561
    .local v0, "index":I
    if-eqz v19, :cond_ad

    .line 562
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v6, v0

    goto :goto_ae

    .line 561
    :cond_ad
    move v6, v0

    .line 564
    .end local v0    # "index":I
    .local v6, "index":I
    :goto_ae
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "update: index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v9, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 565
    const/16 v20, 0x0

    .line 566
    .local v20, "result":I
    const/4 v0, 0x7

    const/16 v1, 0x8

    if-eq v0, v12, :cond_10f

    if-ne v1, v12, :cond_d2

    move v10, v6

    move-object/from16 v21, v13

    move-object v13, v7

    goto :goto_113

    .line 622
    :cond_d2
    if-lez v6, :cond_f1

    .line 623
    const-string v0, "updateIccRecordInEfByIndex"

    invoke-direct {v9, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 624
    move-object/from16 v0, p0

    move v1, v14

    move v2, v6

    move-object/from16 v3, v17

    move-object/from16 v4, v18

    move-object v5, v13

    move v10, v6

    .end local v6    # "index":I
    .local v10, "index":I
    move v6, v15

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->updateIccRecordInEfByIndex(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    move-object/from16 v21, v13

    move-object/from16 v1, v17

    move-object v13, v7

    move-object/from16 v17, v8

    .end local v20    # "result":I
    .local v0, "result":I
    goto/16 :goto_24a

    .line 626
    .end local v0    # "result":I
    .end local v10    # "index":I
    .restart local v6    # "index":I
    .restart local v20    # "result":I
    :cond_f1
    move v10, v6

    .end local v6    # "index":I
    .restart local v10    # "index":I
    const-string v0, "updateIccRecordInEf"

    invoke-direct {v9, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 627
    move-object/from16 v0, p0

    move v1, v14

    move-object v2, v8

    move-object v3, v7

    move-object/from16 v4, v17

    move-object/from16 v5, v18

    move-object v6, v13

    move-object/from16 v21, v13

    move-object v13, v7

    .end local v7    # "number":Ljava/lang/String;
    .local v13, "number":Ljava/lang/String;
    .local v21, "pin2":Ljava/lang/String;
    move v7, v15

    invoke-direct/range {v0 .. v7}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->updateIccRecordInEf(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    move-object/from16 v1, v17

    move-object/from16 v17, v8

    .end local v20    # "result":I
    .restart local v0    # "result":I
    goto/16 :goto_24a

    .line 566
    .end local v0    # "result":I
    .end local v10    # "index":I
    .end local v21    # "pin2":Ljava/lang/String;
    .restart local v6    # "index":I
    .restart local v7    # "number":Ljava/lang/String;
    .local v13, "pin2":Ljava/lang/String;
    .restart local v20    # "result":I
    :cond_10f
    move v10, v6

    move-object/from16 v21, v13

    move-object v13, v7

    .line 567
    .end local v6    # "index":I
    .end local v7    # "number":Ljava/lang/String;
    .restart local v10    # "index":I
    .local v13, "number":Ljava/lang/String;
    .restart local v21    # "pin2":Ljava/lang/String;
    :goto_113
    const-string v0, "newAnr"

    invoke-virtual {v11, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 568
    .local v7, "strAnr":Ljava/lang/String;
    const-string v0, "newEmails"

    invoke-virtual {v11, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 570
    .local v6, "strEmail":Ljava/lang/String;
    const-string v0, "aas"

    invoke-virtual {v11, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v22

    .line 571
    .local v22, "aasIndex":Ljava/lang/Integer;
    const-string v0, "sne"

    invoke-virtual {v11, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 572
    .local v5, "sne":Ljava/lang/String;
    if-nez v18, :cond_132

    .line 573
    const-string v18, ""

    move-object/from16 v4, v18

    goto :goto_134

    .line 572
    :cond_132
    move-object/from16 v4, v18

    .line 575
    .end local v18    # "newNumber":Ljava/lang/String;
    .local v4, "newNumber":Ljava/lang/String;
    :goto_134
    if-nez v17, :cond_13b

    .line 576
    const-string v17, ""

    move-object/from16 v3, v17

    goto :goto_13d

    .line 575
    :cond_13b
    move-object/from16 v3, v17

    .line 578
    .end local v17    # "newTag":Ljava/lang/String;
    .local v3, "newTag":Ljava/lang/String;
    :goto_13d
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    const/4 v2, 0x0

    invoke-direct {v0, v14, v2, v3, v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 579
    .local v0, "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    invoke-virtual {v0, v7}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAnr(Ljava/lang/String;)V

    .line 580
    const-string v1, "newAnr2"

    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v18

    if-eqz v18, :cond_176

    .line 581
    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 582
    .local v1, "strAnr2":Ljava/lang/String;
    sget-boolean v18, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v18, :cond_16f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v24, v3

    .end local v3    # "newTag":Ljava/lang/String;
    .local v24, "newTag":Ljava/lang/String;
    const-string v3, "update newAnr2: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v9, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    goto :goto_171

    .end local v24    # "newTag":Ljava/lang/String;
    .restart local v3    # "newTag":Ljava/lang/String;
    :cond_16f
    move-object/from16 v24, v3

    .line 583
    .end local v3    # "newTag":Ljava/lang/String;
    .restart local v24    # "newTag":Ljava/lang/String;
    :goto_171
    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAnr(Ljava/lang/String;I)V

    goto :goto_178

    .line 580
    .end local v1    # "strAnr2":Ljava/lang/String;
    .end local v24    # "newTag":Ljava/lang/String;
    .restart local v3    # "newTag":Ljava/lang/String;
    :cond_176
    move-object/from16 v24, v3

    .line 585
    .end local v3    # "newTag":Ljava/lang/String;
    .restart local v24    # "newTag":Ljava/lang/String;
    :goto_178
    const-string v1, "newAnr3"

    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a2

    .line 586
    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 587
    .local v1, "strAnr3":Ljava/lang/String;
    sget-boolean v2, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->DBG:Z

    if-eqz v2, :cond_19e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "update newAnr3: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v9, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->log(Ljava/lang/String;)V

    .line 588
    :cond_19e
    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAnr(Ljava/lang/String;I)V

    .line 590
    .end local v1    # "strAnr3":Ljava/lang/String;
    :cond_1a2
    const-string v1, ""

    if-eqz v6, :cond_1b4

    invoke-virtual {v6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b4

    .line 591
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    .line 592
    .end local v16    # "emails":[Ljava/lang/String;
    .local v2, "emails":[Ljava/lang/String;
    const/4 v3, 0x0

    aput-object v6, v2, v3

    move-object v3, v2

    goto :goto_1b6

    .line 594
    .end local v2    # "emails":[Ljava/lang/String;
    .restart local v16    # "emails":[Ljava/lang/String;
    :cond_1b4
    move-object/from16 v3, v16

    .end local v16    # "emails":[Ljava/lang/String;
    .local v3, "emails":[Ljava/lang/String;
    :goto_1b6
    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setEmails([Ljava/lang/String;)V

    .line 595
    if-eqz v22, :cond_1c2

    .line 596
    invoke-virtual/range {v22 .. v22}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAasIndex(I)V

    .line 598
    :cond_1c2
    if-eqz v5, :cond_1c7

    .line 599
    invoke-virtual {v0, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setSne(Ljava/lang/String;)V

    .line 601
    :cond_1c7
    if-lez v10, :cond_206

    .line 602
    sget-object v1, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->ADDRESS_BOOK_COLUMN_NAMES:[Ljava/lang/String;

    array-length v1, v1

    const/16 v2, 0x8

    if-lt v1, v2, :cond_1e4

    .line 603
    const-string v1, "updateUsimPBRecordsByIndexWithError"

    invoke-direct {v9, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 604
    invoke-direct {v9, v14, v0, v10, v15}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->updateUsimPBRecordsByIndexWithError(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;II)I

    move-result v1

    move v0, v1

    move-object/from16 v18, v3

    move-object/from16 v23, v4

    move-object/from16 v17, v8

    move-object/from16 v16, v24

    .end local v20    # "result":I
    .local v1, "result":I
    goto/16 :goto_244

    .line 606
    .end local v1    # "result":I
    .restart local v20    # "result":I
    :cond_1e4
    const-string v1, "updateUsimRecordInEfByIndex"

    invoke-direct {v9, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 607
    move-object v2, v0

    .end local v0    # "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .local v2, "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    move-object/from16 v0, p0

    move v1, v14

    move-object v11, v2

    .end local v2    # "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .local v11, "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    move v2, v10

    move-object/from16 v18, v3

    move-object/from16 v16, v24

    .end local v3    # "emails":[Ljava/lang/String;
    .end local v24    # "newTag":Ljava/lang/String;
    .local v16, "newTag":Ljava/lang/String;
    .local v18, "emails":[Ljava/lang/String;
    move-object/from16 v3, v16

    move-object/from16 v23, v4

    .end local v4    # "newNumber":Ljava/lang/String;
    .local v23, "newNumber":Ljava/lang/String;
    move-object/from16 v24, v5

    .end local v5    # "sne":Ljava/lang/String;
    .local v24, "sne":Ljava/lang/String;
    move-object v5, v7

    move-object/from16 v25, v6

    .end local v6    # "strEmail":Ljava/lang/String;
    .local v25, "strEmail":Ljava/lang/String;
    move-object/from16 v26, v7

    .end local v7    # "strAnr":Ljava/lang/String;
    .local v26, "strAnr":Ljava/lang/String;
    move v7, v15

    invoke-direct/range {v0 .. v7}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->updateUsimRecordInEfByIndex(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    move-object/from16 v17, v8

    .end local v20    # "result":I
    .local v0, "result":I
    goto :goto_244

    .line 611
    .end local v11    # "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v16    # "newTag":Ljava/lang/String;
    .end local v18    # "emails":[Ljava/lang/String;
    .end local v23    # "newNumber":Ljava/lang/String;
    .end local v25    # "strEmail":Ljava/lang/String;
    .end local v26    # "strAnr":Ljava/lang/String;
    .local v0, "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v3    # "emails":[Ljava/lang/String;
    .restart local v4    # "newNumber":Ljava/lang/String;
    .restart local v5    # "sne":Ljava/lang/String;
    .restart local v6    # "strEmail":Ljava/lang/String;
    .restart local v7    # "strAnr":Ljava/lang/String;
    .restart local v20    # "result":I
    .local v24, "newTag":Ljava/lang/String;
    :cond_206
    move-object v11, v0

    move-object/from16 v18, v3

    move-object/from16 v23, v4

    move-object/from16 v25, v6

    move-object/from16 v26, v7

    move-object/from16 v16, v24

    move-object/from16 v24, v5

    .end local v0    # "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v3    # "emails":[Ljava/lang/String;
    .end local v4    # "newNumber":Ljava/lang/String;
    .end local v5    # "sne":Ljava/lang/String;
    .end local v6    # "strEmail":Ljava/lang/String;
    .end local v7    # "strAnr":Ljava/lang/String;
    .restart local v11    # "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v16    # "newTag":Ljava/lang/String;
    .restart local v18    # "emails":[Ljava/lang/String;
    .restart local v23    # "newNumber":Ljava/lang/String;
    .local v24, "sne":Ljava/lang/String;
    .restart local v25    # "strEmail":Ljava/lang/String;
    .restart local v26    # "strAnr":Ljava/lang/String;
    sget-object v0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->ADDRESS_BOOK_COLUMN_NAMES:[Ljava/lang/String;

    array-length v0, v0

    const/16 v2, 0x8

    if-lt v0, v2, :cond_22b

    .line 612
    const-string v0, "updateUsimPBRecordsBySearchWithError"

    invoke-direct {v9, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 613
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    invoke-direct {v0, v8, v13, v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v9, v14, v0, v11, v15}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->updateUsimPBRecordsBySearchWithError(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)I

    move-result v0

    move-object/from16 v17, v8

    .end local v20    # "result":I
    .local v0, "result":I
    goto :goto_244

    .line 616
    .end local v0    # "result":I
    .restart local v20    # "result":I
    :cond_22b
    const-string v0, "updateUsimRecordInEf"

    invoke-direct {v9, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 617
    move-object/from16 v0, p0

    move v1, v14

    move-object v2, v8

    move-object v3, v13

    move-object/from16 v4, v16

    move-object/from16 v5, v23

    move-object/from16 v6, v26

    move-object/from16 v7, v25

    move-object/from16 v17, v8

    .end local v8    # "tag":Ljava/lang/String;
    .local v17, "tag":Ljava/lang/String;
    move v8, v15

    invoke-direct/range {v0 .. v8}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->updateUsimRecordInEf(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 621
    .end local v11    # "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v20    # "result":I
    .end local v22    # "aasIndex":Ljava/lang/Integer;
    .end local v24    # "sne":Ljava/lang/String;
    .end local v25    # "strEmail":Ljava/lang/String;
    .end local v26    # "strAnr":Ljava/lang/String;
    .restart local v0    # "result":I
    :goto_244
    move-object/from16 v1, v16

    move-object/from16 v16, v18

    move-object/from16 v18, v23

    .line 631
    .end local v23    # "newNumber":Ljava/lang/String;
    .local v1, "newTag":Ljava/lang/String;
    .local v16, "emails":[Ljava/lang/String;
    .local v18, "newNumber":Ljava/lang/String;
    :goto_24a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "update result = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v9, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->logi(Ljava/lang/String;)V

    .line 632
    return v0

    nop

    :pswitch_data_262
    .packed-switch 0x1
        :pswitch_7b
        :pswitch_71
        :pswitch_63
        :pswitch_55
        :pswitch_28
        :pswitch_28
        :pswitch_4b
        :pswitch_41
    .end packed-switch
.end method
