.class public Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;
.super Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;
.source "MtkIccPhoneBookInterfaceManager.java"


# static fields
.field protected static final blacklist DBG:Z

.field static final blacklist LOG_TAG:Ljava/lang/String; = "MtkIccPhoneBookIM"


# instance fields
.field private blacklist mErrorCause:I

.field private blacklist mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

.field private volatile blacklist mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

.field protected blacklist mMtkBaseHandler:Landroid/os/Handler;

.field private blacklist mRecords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSlotId:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmErrorCause(Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mErrorCause:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmErrorCause(Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mErrorCause:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetErrorCauseFromException(Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;Lcom/android/internal/telephony/CommandException;)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->getErrorCauseFromException(Lcom/android/internal/telephony/CommandException;)I

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 73
    const-string v0, "ro.build.type"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->DBG:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;)V
    .registers 3
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 83
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;-><init>(Lcom/android/internal/telephony/Phone;)V

    .line 77
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mSlotId:I

    .line 86
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager$1;-><init>(Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkBaseHandler:Landroid/os/Handler;

    .line 84
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;

    .line 71
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mBaseHandler:Landroid/os/Handler;

    return-object v0
.end method

.method private blacklist getAdnEFPath(I)Ljava/lang/String;
    .registers 3
    .param p1, "efid"    # I

    .line 653
    const/16 v0, 0x6f3a

    if-ne p1, v0, :cond_7

    .line 654
    const-string v0, "3F007F10"

    return-object v0

    .line 657
    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist getErrorCauseFromException(Lcom/android/internal/telephony/CommandException;)I
    .registers 4
    .param p1, "e"    # Lcom/android/internal/telephony/CommandException;

    .line 776
    if-nez p1, :cond_4

    .line 777
    const/4 v0, 0x1

    return v0

    .line 780
    :cond_4
    sget-object v0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager$2;->$SwitchMap$com$android$internal$telephony$CommandException$Error:[I

    invoke-virtual {p1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/CommandException$Error;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_38

    .line 823
    const/4 v0, 0x0

    .local v0, "ret":I
    goto :goto_36

    .line 820
    .end local v0    # "ret":I
    :pswitch_15
    const/16 v0, -0x11

    .line 821
    .restart local v0    # "ret":I
    goto :goto_36

    .line 817
    .end local v0    # "ret":I
    :pswitch_18
    const/16 v0, -0x10

    .line 818
    .restart local v0    # "ret":I
    goto :goto_36

    .line 814
    .end local v0    # "ret":I
    :pswitch_1b
    const/16 v0, -0xd

    .line 815
    .restart local v0    # "ret":I
    goto :goto_36

    .line 811
    .end local v0    # "ret":I
    :pswitch_1e
    const/16 v0, -0xc

    .line 812
    .restart local v0    # "ret":I
    goto :goto_36

    .line 808
    .end local v0    # "ret":I
    :pswitch_21
    const/16 v0, -0xb

    .line 809
    .restart local v0    # "ret":I
    goto :goto_36

    .line 804
    .end local v0    # "ret":I
    :pswitch_24
    const/16 v0, -0xe

    .line 805
    .restart local v0    # "ret":I
    goto :goto_36

    .line 801
    .end local v0    # "ret":I
    :pswitch_27
    const/4 v0, -0x6

    .line 802
    .restart local v0    # "ret":I
    goto :goto_36

    .line 798
    .end local v0    # "ret":I
    :pswitch_29
    const/4 v0, -0x4

    .line 799
    .restart local v0    # "ret":I
    goto :goto_36

    .line 795
    .end local v0    # "ret":I
    :pswitch_2b
    const/4 v0, -0x3

    .line 796
    .restart local v0    # "ret":I
    goto :goto_36

    .line 792
    .end local v0    # "ret":I
    :pswitch_2d
    const/4 v0, -0x2

    .line 793
    .restart local v0    # "ret":I
    goto :goto_36

    .line 789
    .end local v0    # "ret":I
    :pswitch_2f
    const/4 v0, -0x5

    .line 790
    .restart local v0    # "ret":I
    goto :goto_36

    .line 785
    .end local v0    # "ret":I
    :pswitch_31
    const/4 v0, -0x1

    .line 786
    .restart local v0    # "ret":I
    goto :goto_36

    .line 782
    .end local v0    # "ret":I
    :pswitch_33
    const/16 v0, -0xa

    .line 783
    .restart local v0    # "ret":I
    nop

    .line 827
    :goto_36
    return v0

    nop

    :pswitch_data_38
    .packed-switch 0x1
        :pswitch_33
        :pswitch_31
        :pswitch_2f
        :pswitch_2f
        :pswitch_2d
        :pswitch_2b
        :pswitch_29
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
    .end packed-switch
.end method


# virtual methods
.method public blacklist addContactToGroup(II)Z
    .registers 5
    .param p1, "adnIndex"    # I
    .param p2, "grpIndex"    # I

    .line 976
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 981
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 982
    return v1

    .line 984
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 985
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->addContactToGroup(II)Z

    move-result v1

    :goto_21
    return v1

    .line 978
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected blacklist checkThread()V
    .registers 3

    .line 764
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkBaseHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 769
    return-void

    .line 765
    :cond_11
    const-string v0, "query() called on the main UI thread!"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLoge(Ljava/lang/String;)V

    .line 766
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You cannot call query on this provder from the main UI thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getAdnRecordsCapacityExt()[I
    .registers 3

    .line 1418
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1424
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1425
    return-object v1

    .line 1427
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1428
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getAdnRecordsCapacityExt()[I

    move-result-object v1

    :goto_21
    return-object v1

    .line 1421
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public declared-synchronized blacklist getAdnRecordsInEf(ILjava/lang/Object;)Ljava/util/List;
    .registers 7
    .param p1, "efid"    # I
    .param p2, "object"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 728
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_76

    .line 735
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->updateEfForIccType(I)I

    move-result v0

    move p1, v0

    .line 737
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->DBG:Z

    if-eqz v0, :cond_38

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getAdnRecordsInEF: efid=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 739
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 738
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogd(Ljava/lang/String;)V

    .line 742
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;
    :cond_38
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-nez v0, :cond_44

    .line 743
    const-string v0, "getAdnRecordsInEF mMtkAdnCache is null"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLoge(Ljava/lang/String;)V
    :try_end_41
    .catchall {:try_start_1 .. :try_end_41} :catchall_7e

    .line 744
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    .line 746
    :cond_44
    :try_start_44
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->checkThread()V

    .line 747
    new-instance v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;-><init>()V

    .line 749
    .local v0, "loadRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    monitor-enter v0
    :try_end_4d
    .catchall {:try_start_44 .. :try_end_4d} :catchall_7e

    .line 750
    :try_start_4d
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkBaseHandler:Landroid/os/Handler;

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 751
    .local v1, "response":Landroid/os/Message;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-eqz v2, :cond_67

    .line 752
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    .line 753
    invoke-virtual {v3, p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->extensionEfForEf(I)I

    move-result v3

    .line 752
    invoke-virtual {v2, p1, v3, v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->requestLoadAllAdnLike(IILandroid/os/Message;)V

    .line 754
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;)V

    goto :goto_6c

    .line 756
    :cond_67
    const-string v2, "Failure while trying to load from SIM due to uninitialised adncache"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLoge(Ljava/lang/String;)V

    .line 758
    .end local v1    # "response":Landroid/os/Message;
    :goto_6c
    monitor-exit v0
    :try_end_6d
    .catchall {:try_start_4d .. :try_end_6d} :catchall_73

    .line 759
    :try_start_6d
    iget-object v1, v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;
    :try_end_71
    .catchall {:try_start_6d .. :try_end_71} :catchall_7e

    monitor-exit p0

    return-object v1

    .line 758
    :catchall_73
    move-exception v1

    :try_start_74
    monitor-exit v0
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_73

    :try_start_75
    throw v1

    .line 731
    .end local v0    # "loadRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    :cond_76
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7e
    .catchall {:try_start_75 .. :try_end_7e} :catchall_7e

    .line 727
    .end local p1    # "efid":I
    .end local p2    # "object":Ljava/lang/Object;
    :catchall_7e
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getAdnRecordsSize(I)[I
    .registers 10
    .param p1, "efid"    # I

    monitor-enter p0

    .line 671
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getAdnRecordsSize: efid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogd(Ljava/lang/String;)V

    .line 674
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->checkThread()V

    .line 675
    new-instance v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;-><init>()V

    .line 677
    .local v0, "getSizeRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    monitor-enter v0
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_10d

    .line 679
    :try_start_20
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkBaseHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 681
    .local v1, "response":Landroid/os/Message;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getIccFileHandler()Lcom/android/internal/telephony/uicc/IccFileHandler;

    move-result-object v3
    :try_end_2d
    .catchall {:try_start_20 .. :try_end_2d} :catchall_10a

    .line 682
    .local v3, "fh":Lcom/android/internal/telephony/uicc/IccFileHandler;
    if-eqz v3, :cond_47

    .line 683
    :try_start_2f
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->getAdnEFPath(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3d

    .line 684
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->getAdnEFPath(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, p1, v4, v1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFLinearRecordSize(ILjava/lang/String;Landroid/os/Message;)V

    goto :goto_40

    .line 686
    :cond_3d
    invoke-virtual {v3, p1, v1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFLinearRecordSize(ILandroid/os/Message;)V

    .line 688
    :goto_40
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;)V
    :try_end_43
    .catchall {:try_start_2f .. :try_end_43} :catchall_44

    goto :goto_47

    .line 690
    .end local v1    # "response":Landroid/os/Message;
    .end local v3    # "fh":Lcom/android/internal/telephony/uicc/IccFileHandler;
    :catchall_44
    move-exception v1

    goto/16 :goto_10b

    :cond_47
    :goto_47
    :try_start_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_10a

    .line 692
    const/16 v1, 0x6f3a

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-ne p1, v1, :cond_a0

    :try_start_4f
    iget-object v1, v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;->mResult:Ljava/lang/Object;

    if-eqz v1, :cond_a0

    .line 693
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->getAdnRecordsCapacityExt()[I

    move-result-object v1

    .line 694
    .local v1, "capabilityResult":[I
    new-array v3, v3, [I

    .line 695
    .local v3, "result":[I
    iget-object v6, v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v6, [I

    aget v6, v6, v5

    aput v6, v3, v5

    .line 696
    if-eqz v1, :cond_6e

    .line 697
    aget v6, v1, v5

    aput v6, v3, v4

    .line 698
    aget v6, v3, v5

    aget v7, v3, v4

    mul-int/2addr v6, v7

    aput v6, v3, v2

    .line 700
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;
    :cond_6e
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getAdnRecordsSize ADN "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v5, v3, v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v2, v3, v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ","

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget v4, v3, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogd(Ljava/lang/String;)V
    :try_end_9e
    .catchall {:try_start_4f .. :try_end_9e} :catchall_10d

    .line 701
    monitor-exit p0

    return-object v3

    .line 702
    .end local v1    # "capabilityResult":[I
    .end local v3    # "result":[I
    :cond_a0
    const/16 v1, 0x6f49

    if-ne p1, v1, :cond_fd

    :try_start_a4
    iget-object v1, v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;->mResult:Ljava/lang/Object;

    if-eqz v1, :cond_fd

    .line 703
    new-array v1, v3, [I

    .line 704
    .local v1, "result":[I
    iget-object v3, v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v3, [I

    aget v3, v3, v5

    aput v3, v1, v5

    .line 705
    iget-object v3, v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v3, [I

    aget v3, v3, v4

    aput v3, v1, v4

    .line 706
    aget v3, v1, v5

    const/16 v6, 0x19

    if-ge v3, v6, :cond_c4

    .line 707
    const/16 v3, 0x1a

    aput v3, v1, v5

    .line 709
    :cond_c4
    aget v3, v1, v5

    aget v6, v1, v4

    mul-int/2addr v3, v6

    aput v3, v1, v2

    .line 710
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getAdnRecordsSize SDN "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v5, v1, v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ","

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v2, v1, v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget v3, v1, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogd(Ljava/lang/String;)V
    :try_end_fb
    .catchall {:try_start_a4 .. :try_end_fb} :catchall_10d

    .line 711
    monitor-exit p0

    return-object v1

    .line 714
    .end local v1    # "result":[I
    :cond_fd
    :try_start_fd
    iget-object v1, v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;->mResult:Ljava/lang/Object;

    if-nez v1, :cond_104

    new-array v1, v3, [I

    goto :goto_108

    :cond_104
    iget-object v1, v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;->mResult:Ljava/lang/Object;

    check-cast v1, [I
    :try_end_108
    .catchall {:try_start_fd .. :try_end_108} :catchall_10d

    :goto_108
    monitor-exit p0

    return-object v1

    .line 690
    :catchall_10a
    move-exception v1

    :goto_10b
    :try_start_10b
    monitor-exit v0
    :try_end_10c
    .catchall {:try_start_10b .. :try_end_10c} :catchall_10a

    :try_start_10c
    throw v1
    :try_end_10d
    .catchall {:try_start_10c .. :try_end_10d} :catchall_10d

    .line 670
    .end local v0    # "getSizeRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .end local p1    # "efid":I
    :catchall_10d
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public blacklist getAnrCount()I
    .registers 3

    .line 1248
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1254
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1255
    return v1

    .line 1257
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1258
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getAnrCount()I

    move-result v1

    :goto_21
    return v1

    .line 1251
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getEmailCount()I
    .registers 3

    .line 1268
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1274
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1275
    return v1

    .line 1277
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1278
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getEmailCount()I

    move-result v1

    :goto_21
    return v1

    .line 1271
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public declared-synchronized blacklist getPhonebookMemStorageExt()[Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;
    .registers 3

    monitor-enter p0

    .line 1383
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_25

    .line 1389
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_2d

    const/4 v1, 0x0

    if-nez v0, :cond_16

    .line 1390
    monitor-exit p0

    return-object v1

    .line 1392
    :cond_16
    :try_start_16
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1393
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getPhonebookMemStorageExt()[Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;

    move-result-object v1
    :try_end_23
    .catchall {:try_start_16 .. :try_end_23} :catchall_2d

    :goto_23
    monitor-exit p0

    return-object v1

    .line 1386
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;
    :cond_25
    :try_start_25
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2d
    .catchall {:try_start_25 .. :try_end_2d} :catchall_2d

    .line 1382
    :catchall_2d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public blacklist getSneRecordLen()I
    .registers 3

    .line 1348
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1354
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, -0x1

    if-nez v0, :cond_14

    .line 1355
    return v1

    .line 1357
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1358
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getSneRecordLen()I

    move-result v1

    :goto_21
    return v1

    .line 1351
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUpbDone()I
    .registers 3

    .line 1397
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    .line 1398
    return v1

    .line 1400
    :cond_6
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1401
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_f

    goto :goto_13

    :cond_f
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUpbDone()I

    move-result v1

    :goto_13
    return v1
.end method

.method public blacklist getUsimAasById(I)Ljava/lang/String;
    .registers 4
    .param p1, "index"    # I

    .line 1143
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_23

    .line 1149
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1150
    return-object v1

    .line 1152
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1153
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_22

    :cond_1d
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimAasById(II)Ljava/lang/String;

    move-result-object v1

    :goto_22
    return-object v1

    .line 1146
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_23
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUsimAasList()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mediatek/internal/telephony/phb/AlphaTag;",
            ">;"
        }
    .end annotation

    .line 1122
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1128
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1129
    return-object v1

    .line 1131
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1132
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimAasList()Ljava/util/ArrayList;

    move-result-object v1

    :goto_21
    return-object v1

    .line 1125
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUsimAasMaxCount()I
    .registers 3

    .line 1288
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1294
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, -0x1

    if-nez v0, :cond_14

    .line 1295
    return v1

    .line 1297
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1298
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimAasMaxCount()I

    move-result v1

    :goto_21
    return v1

    .line 1291
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUsimAasMaxNameLen()I
    .registers 3

    .line 1308
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1314
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, -0x1

    if-nez v0, :cond_14

    .line 1315
    return v1

    .line 1317
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1318
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimAasMaxNameLen()I

    move-result v1

    :goto_21
    return v1

    .line 1311
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUsimGroupById(I)Ljava/lang/String;
    .registers 4
    .param p1, "nGasId"    # I

    .line 891
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 897
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 898
    return-object v1

    .line 900
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 901
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimGroupById(I)Ljava/lang/String;

    move-result-object v1

    :goto_21
    return-object v1

    .line 894
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUsimGroups()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mediatek/internal/telephony/phb/UsimGroup;",
            ">;"
        }
    .end annotation

    .line 869
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 875
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 876
    return-object v1

    .line 878
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 879
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimGroups()Ljava/util/ArrayList;

    move-result-object v1

    :goto_21
    return-object v1

    .line 872
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUsimGrpMaxCount()I
    .registers 3

    .line 1101
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1107
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, -0x1

    if-nez v0, :cond_14

    .line 1108
    return v1

    .line 1110
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1111
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimGrpMaxCount()I

    move-result v1

    :goto_21
    return v1

    .line 1104
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUsimGrpMaxNameLen()I
    .registers 3

    .line 1081
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1087
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, -0x1

    if-nez v0, :cond_14

    .line 1088
    return v1

    .line 1090
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1091
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimGrpMaxNameLen()I

    move-result v1

    :goto_21
    return v1

    .line 1084
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist hasExistGroup(Ljava/lang/String;)I
    .registers 4
    .param p1, "grpName"    # Ljava/lang/String;

    .line 1061
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1067
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, -0x1

    if-nez v0, :cond_14

    .line 1068
    return v1

    .line 1070
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1071
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->hasExistGroup(Ljava/lang/String;)I

    move-result v1

    :goto_21
    return v1

    .line 1064
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist hasSne()Z
    .registers 3

    .line 1328
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1334
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1335
    return v1

    .line 1337
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1338
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->hasSne()Z

    move-result v1

    :goto_21
    return v1

    .line 1331
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist insertUsimAas(Ljava/lang/String;)I
    .registers 4
    .param p1, "aasName"    # Ljava/lang/String;

    .line 1186
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1191
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, -0x1

    if-nez v0, :cond_14

    .line 1192
    return v1

    .line 1194
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1195
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->insertUsimAas(Ljava/lang/String;)I

    move-result v1

    :goto_21
    return v1

    .line 1188
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist insertUsimGroup(Ljava/lang/String;)I
    .registers 4
    .param p1, "grpName"    # Ljava/lang/String;

    .line 933
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 938
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, -0x1

    if-nez v0, :cond_14

    .line 939
    return v1

    .line 941
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 942
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->insertUsimGroup(Ljava/lang/String;)I

    move-result v1

    :goto_21
    return v1

    .line 935
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist isAdnAccessible()Z
    .registers 3

    .line 1368
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1374
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1375
    return v1

    .line 1377
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1378
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->isAdnAccessible()Z

    move-result v1

    :goto_21
    return v1

    .line 1371
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.READ_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist isPhbReady()Z
    .registers 4

    .line 843
    const/4 v0, 0x0

    .line 845
    .local v0, "phbReady":Z
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-nez v1, :cond_7

    .line 846
    const/4 v1, 0x0

    return v1

    .line 849
    :cond_7
    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mSlotId:I

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_31

    .line 850
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    if-eqz v1, :cond_31

    .line 851
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    instance-of v1, v1, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    if-eqz v1, :cond_23

    .line 852
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    check-cast v1, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isPhbReady()Z

    move-result v0

    goto :goto_31

    .line 853
    :cond_23
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    instance-of v1, v1, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    if-eqz v1, :cond_31

    .line 854
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    check-cast v1, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->isPhbReady()Z

    move-result v0

    .line 858
    :cond_31
    :goto_31
    return v0
.end method

.method public blacklist moveContactFromGroupsToGroups(I[I[I)Z
    .registers 6
    .param p1, "adnIndex"    # I
    .param p2, "fromGrpIdList"    # [I
    .param p3, "toGrpIdList"    # [I

    .line 1041
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1046
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1047
    return v1

    .line 1049
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1050
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    .line 1051
    :cond_1d
    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->moveContactFromGroupsToGroups(I[I[I)Z

    move-result v1

    .line 1050
    :goto_21
    return v1

    .line 1043
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected blacklist mtkLogd(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkIccPhoneBookIM"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    return-void
.end method

.method protected blacklist mtkLoge(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkIccPhoneBookIM"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    return-void
.end method

.method protected blacklist mtkLogi(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkIccPhoneBookIM"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    return-void
.end method

.method public blacklist onPhbReady()V
    .registers 5

    .line 831
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-eqz v0, :cond_12

    .line 832
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    .line 833
    const/16 v2, 0x6f3a

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->extensionEfForEf(I)I

    move-result v1

    .line 832
    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->requestLoadAllAdnLike(IILandroid/os/Message;)V

    .line 835
    :cond_12
    return-void
.end method

.method public blacklist removeContactFromGroup(II)Z
    .registers 5
    .param p1, "adnIndex"    # I
    .param p2, "grpIndex"    # I

    .line 997
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1002
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1003
    return v1

    .line 1005
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1006
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->removeContactFromGroup(II)Z

    move-result v1

    :goto_21
    return v1

    .line 999
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist removeUsimAasById(II)Z
    .registers 5
    .param p1, "index"    # I
    .param p2, "pbrIndex"    # I

    .line 1165
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1170
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1171
    return v1

    .line 1173
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1174
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->removeUsimAasById(II)Z

    move-result v1

    :goto_21
    return v1

    .line 1167
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist removeUsimGroupById(I)Z
    .registers 4
    .param p1, "nGasId"    # I

    .line 912
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 917
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 918
    return v1

    .line 920
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 921
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->removeUsimGroupById(I)Z

    move-result v1

    :goto_21
    return v1

    .line 914
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist updateAdnAas(II)Z
    .registers 5
    .param p1, "adnIndex"    # I
    .param p2, "aasIndex"    # I

    .line 1229
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1234
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1235
    return v1

    .line 1237
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1238
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateAdnAas(II)Z

    move-result v1

    :goto_21
    return v1

    .line 1231
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist updateAdnRecordsInEfByIndex(ILandroid/content/ContentValues;ILjava/lang/String;)Z
    .registers 13
    .param p1, "efid"    # I
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "index"    # I
    .param p4, "pin2"    # Ljava/lang/String;

    .line 474
    const/4 v0, 0x0

    .line 475
    .local v0, "newTag":Ljava/lang/String;
    const/4 v1, 0x0

    .line 477
    .local v1, "newPhoneNumber":Ljava/lang/String;
    if-eqz p2, :cond_10

    .line 478
    const-string v2, "newTag"

    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 479
    const-string v2, "newNumber"

    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 482
    :cond_10
    move-object v2, p0

    move v3, p1

    move-object v4, v0

    move-object v5, v1

    move v6, p3

    move-object v7, p4

    invoke-virtual/range {v2 .. v7}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->updateAdnRecordsInEfByIndexWithError(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)I

    move-result v2

    .line 486
    .local v2, "result":I
    const/4 v3, 0x1

    if-ne v2, v3, :cond_1e

    goto :goto_1f

    :cond_1e
    const/4 v3, 0x0

    :goto_1f
    return v3
.end method

.method public blacklist updateAdnRecordsInEfByIndex(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)Z
    .registers 8
    .param p1, "efid"    # I
    .param p2, "newTag"    # Ljava/lang/String;
    .param p3, "newPhoneNumber"    # Ljava/lang/String;
    .param p4, "index"    # I
    .param p5, "pin2"    # Ljava/lang/String;

    .line 463
    invoke-virtual/range {p0 .. p5}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->updateAdnRecordsInEfByIndexWithError(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)I

    move-result v0

    .line 467
    .local v0, "result":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method

.method public declared-synchronized blacklist updateAdnRecordsInEfByIndexWithError(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)I
    .registers 15
    .param p1, "efid"    # I
    .param p2, "newTag"    # Ljava/lang/String;
    .param p3, "newPhoneNumber"    # Ljava/lang/String;
    .param p4, "index"    # I
    .param p5, "pin2"    # Ljava/lang/String;

    monitor-enter p0

    .line 510
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_85

    .line 517
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-nez v0, :cond_1b

    .line 518
    const-string v0, "updateAdnRecordsInEfByIndex mMtkAdnCache is null"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLoge(Ljava/lang/String;)V
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_8d

    .line 519
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 522
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;
    :cond_1b
    :try_start_1b
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->DBG:Z

    if-eqz v0, :cond_49

    .line 523
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateAdnRecordsInEfByIndex: efid=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 524
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 523
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogd(Ljava/lang/String;)V

    .line 527
    :cond_49
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->checkThread()V

    .line 528
    new-instance v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;-><init>()V

    .line 530
    .local v0, "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    monitor-enter v0
    :try_end_52
    .catchall {:try_start_1b .. :try_end_52} :catchall_8d

    .line 531
    :try_start_52
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkBaseHandler:Landroid/os/Handler;

    const/4 v2, 0x3

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    .line 532
    .local v8, "response":Landroid/os/Message;
    if-nez p3, :cond_5e

    .line 533
    const-string v1, ""

    move-object p3, v1

    .line 535
    :cond_5e
    if-nez p2, :cond_63

    .line 536
    const-string v1, ""

    move-object p2, v1

    .line 538
    :cond_63
    new-instance v5, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    invoke-direct {v5, p2, p3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 539
    .local v5, "newAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-eqz v1, :cond_78

    .line 540
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    move v4, p1

    move v6, p4

    move-object v7, p5

    invoke-virtual/range {v3 .. v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->updateAdnByIndex(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;ILjava/lang/String;Landroid/os/Message;)V

    .line 541
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;)V

    goto :goto_7d

    .line 543
    :cond_78
    const-string v1, "Failure while trying to update by index due to uninitialised adncache"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLoge(Ljava/lang/String;)V

    .line 545
    .end local v5    # "newAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v8    # "response":Landroid/os/Message;
    :goto_7d
    monitor-exit v0
    :try_end_7e
    .catchall {:try_start_52 .. :try_end_7e} :catchall_82

    .line 546
    :try_start_7e
    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mErrorCause:I
    :try_end_80
    .catchall {:try_start_7e .. :try_end_80} :catchall_8d

    monitor-exit p0

    return v1

    .line 545
    :catchall_82
    move-exception v1

    :try_start_83
    monitor-exit v0
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_82

    :try_start_84
    throw v1

    .line 513
    .end local v0    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    :cond_85
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_8d
    .catchall {:try_start_84 .. :try_end_8d} :catchall_8d

    .line 509
    .end local p1    # "efid":I
    .end local p2    # "newTag":Ljava/lang/String;
    .end local p3    # "newPhoneNumber":Ljava/lang/String;
    .end local p4    # "index":I
    .end local p5    # "pin2":Ljava/lang/String;
    :catchall_8d
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public blacklist updateAdnRecordsInEfBySearch(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9
    .param p1, "efid"    # I
    .param p2, "oldTag"    # Ljava/lang/String;
    .param p3, "oldPhoneNumber"    # Ljava/lang/String;
    .param p4, "newTag"    # Ljava/lang/String;
    .param p5, "newPhoneNumber"    # Ljava/lang/String;
    .param p6, "pin2"    # Ljava/lang/String;

    .line 201
    invoke-virtual/range {p0 .. p6}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->updateAdnRecordsInEfBySearchWithError(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 205
    .local v0, "result":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method

.method public blacklist updateAdnRecordsInEfBySearchForSubscriber(ILandroid/content/ContentValues;Ljava/lang/String;)Z
    .registers 16
    .param p1, "efid"    # I
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "pin2"    # Ljava/lang/String;

    .line 298
    const/4 v0, 0x0

    if-nez p2, :cond_4

    .line 299
    return v0

    .line 302
    :cond_4
    const-string v1, "newTag"

    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 303
    .local v1, "newTag":Ljava/lang/String;
    const-string v2, "newNumber"

    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 305
    .local v9, "newPhoneNumber":Ljava/lang/String;
    const-string v2, "tag"

    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 306
    .local v10, "oldTag":Ljava/lang/String;
    const-string v2, "number"

    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 308
    .local v11, "oldPhoneNumber":Ljava/lang/String;
    move-object v2, p0

    move v3, p1

    move-object v4, v10

    move-object v5, v11

    move-object v6, v1

    move-object v7, v9

    move-object v8, p3

    invoke-virtual/range {v2 .. v8}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->updateAdnRecordsInEfBySearchWithError(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 311
    .local v2, "result":I
    const/4 v3, 0x1

    if-ne v2, v3, :cond_2b

    move v0, v3

    :cond_2b
    return v0
.end method

.method public declared-synchronized blacklist updateAdnRecordsInEfBySearchWithError(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 15
    .param p1, "efid"    # I
    .param p2, "oldTag"    # Ljava/lang/String;
    .param p3, "oldPhoneNumber"    # Ljava/lang/String;
    .param p4, "newTag"    # Ljava/lang/String;
    .param p5, "newPhoneNumber"    # Ljava/lang/String;
    .param p6, "pin2"    # Ljava/lang/String;

    monitor-enter p0

    .line 233
    const/4 v0, -0x1

    .line 234
    .local v0, "index":I
    :try_start_2
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_a3

    .line 241
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-nez v1, :cond_1c

    .line 242
    const-string v1, "updateAdnRecordsInEfBySearchWithError mMtkAdnCache is null"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLoge(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_2 .. :try_end_19} :catchall_ab

    .line 243
    monitor-exit p0

    const/4 v1, 0x0

    return v1

    .line 246
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;
    :cond_1c
    :try_start_1c
    sget-boolean v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->DBG:Z

    if-eqz v1, :cond_40

    .line 247
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateAdnRecordsInEfBySearch: efid=0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 248
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 247
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogd(Ljava/lang/String;)V

    .line 251
    :cond_40
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->updateEfForIccType(I)I

    move-result v2

    .line 252
    .end local p1    # "efid":I
    .local v2, "efid":I
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->checkThread()V

    .line 253
    new-instance p1, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;

    invoke-direct {p1}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;-><init>()V

    .line 255
    .local p1, "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    monitor-enter p1
    :try_end_4d
    .catchall {:try_start_1c .. :try_end_4d} :catchall_ab

    .line 256
    :try_start_4d
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkBaseHandler:Landroid/os/Handler;

    const/4 v3, 0x3

    invoke-virtual {v1, v3, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 257
    .local v6, "response":Landroid/os/Message;
    new-instance v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    invoke-direct {v3, p2, p3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    .local v3, "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    if-nez p5, :cond_5e

    .line 259
    const-string v1, ""

    move-object p5, v1

    .line 261
    :cond_5e
    if-nez p4, :cond_63

    .line 262
    const-string v1, ""

    move-object p4, v1

    .line 264
    :cond_63
    new-instance v4, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    invoke-direct {v4, p4, p5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    .local v4, "newAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-eqz v1, :cond_79

    .line 266
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v7, 0x0

    move-object v5, p6

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->updateAdnBySearch(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;Ljava/lang/String;Landroid/os/Message;Ljava/lang/Object;)I

    move-result v1

    move v0, v1

    .line 268
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;)V

    goto :goto_7e

    .line 270
    :cond_79
    const-string v1, "Failure while trying to update by search due to uninitialised adncache"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLoge(Ljava/lang/String;)V

    .line 272
    .end local v3    # "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v4    # "newAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v6    # "response":Landroid/os/Message;
    :goto_7e
    monitor-exit p1
    :try_end_7f
    .catchall {:try_start_4d .. :try_end_7f} :catchall_a0

    .line 273
    :try_start_7f
    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mErrorCause:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_9c

    .line 274
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateAdnRecordsInEfBySearchWithError success index is "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogi(Ljava/lang/String;)V
    :try_end_9a
    .catchall {:try_start_7f .. :try_end_9a} :catchall_ab

    .line 275
    monitor-exit p0

    return v0

    .line 277
    :cond_9c
    :try_start_9c
    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mErrorCause:I
    :try_end_9e
    .catchall {:try_start_9c .. :try_end_9e} :catchall_ab

    monitor-exit p0

    return v1

    .line 272
    :catchall_a0
    move-exception v1

    :try_start_a1
    monitor-exit p1
    :try_end_a2
    .catchall {:try_start_a1 .. :try_end_a2} :catchall_a0

    :try_start_a2
    throw v1

    .line 237
    .end local v2    # "efid":I
    .local p1, "efid":I
    :cond_a3
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_ab
    .catchall {:try_start_a2 .. :try_end_ab} :catchall_ab

    .line 232
    .end local v0    # "index":I
    .end local p1    # "efid":I
    .end local p2    # "oldTag":Ljava/lang/String;
    .end local p3    # "oldPhoneNumber":Ljava/lang/String;
    .end local p4    # "newTag":Ljava/lang/String;
    .end local p5    # "newPhoneNumber":Ljava/lang/String;
    .end local p6    # "pin2":Ljava/lang/String;
    :catchall_ab
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public blacklist updateContactToGroups(I[I)Z
    .registers 5
    .param p1, "adnIndex"    # I
    .param p2, "grpIdList"    # [I

    .line 1018
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1023
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1024
    return v1

    .line 1026
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1027
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateContactToGroups(I[I)Z

    move-result v1

    :goto_21
    return v1

    .line 1020
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist updateIccRecords(Lcom/android/internal/telephony/uicc/IccRecords;)V
    .registers 4
    .param p1, "iccRecords"    # Lcom/android/internal/telephony/uicc/IccRecords;

    .line 145
    invoke-super {p0, p1}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;->updateIccRecords(Lcom/android/internal/telephony/uicc/IccRecords;)V

    .line 146
    iput-object p1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    .line 147
    const/4 v0, -0x1

    if-eqz p1, :cond_3d

    .line 148
    invoke-virtual {p1}, Lcom/android/internal/telephony/uicc/IccRecords;->getAdnCache()Lcom/android/internal/telephony/uicc/AdnRecordCache;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    .line 149
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-eqz v1, :cond_1d

    .line 150
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getSlotId()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mSlotId:I

    goto :goto_24

    .line 152
    :cond_1d
    const-string v1, "[updateIccRecords] mMtkAdnCache == null"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogi(Ljava/lang/String;)V

    .line 153
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mSlotId:I

    .line 155
    :goto_24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[updateIccRecords] Set mMtkAdnCache value slotid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogi(Ljava/lang/String;)V

    goto :goto_47

    .line 157
    :cond_3d
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    .line 158
    const-string v1, "[updateIccRecords] Set mMtkAdnCache value to null"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogi(Ljava/lang/String;)V

    .line 159
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mSlotId:I

    .line 161
    :goto_47
    return-void
.end method

.method public blacklist updateUsimAas(IILjava/lang/String;)Z
    .registers 6
    .param p1, "index"    # I
    .param p2, "pbrIndex"    # I
    .param p3, "aasName"    # Ljava/lang/String;

    .line 1208
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 1213
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1214
    return v1

    .line 1216
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 1217
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateUsimAas(IILjava/lang/String;)Z

    move-result v1

    :goto_21
    return v1

    .line 1210
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist updateUsimGroup(ILjava/lang/String;)I
    .registers 5
    .param p1, "nGasId"    # I
    .param p2, "grpName"    # Ljava/lang/String;

    .line 955
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_22

    .line 960
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v1, -0x1

    if-nez v0, :cond_14

    .line 961
    return v1

    .line 963
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    .line 964
    .local v0, "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1, p2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateUsimGroup(ILjava/lang/String;)I

    move-result v1

    :goto_21
    return v1

    .line 957
    .end local v0    # "phbMgr":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public declared-synchronized blacklist updateUsimPBRecordsByIndexWithError(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;I)I
    .registers 13
    .param p1, "efid"    # I
    .param p2, "record"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p3, "index"    # I

    monitor-enter p0

    .line 624
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_6d

    .line 630
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-nez v0, :cond_1b

    .line 631
    const-string v0, "updateUsimPBRecordsByIndexWithError mMtkAdnCache is null"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLoge(Ljava/lang/String;)V
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_75

    .line 632
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 635
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;
    :cond_1b
    :try_start_1b
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->DBG:Z

    if-eqz v0, :cond_49

    .line 636
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateUsimPBRecordsByIndexWithError: efid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ==> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogd(Ljava/lang/String;)V

    .line 639
    :cond_49
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->checkThread()V

    .line 640
    new-instance v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;-><init>()V

    .line 642
    .local v0, "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    monitor-enter v0
    :try_end_52
    .catchall {:try_start_1b .. :try_end_52} :catchall_75

    .line 643
    :try_start_52
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkBaseHandler:Landroid/os/Handler;

    const/4 v2, 0x3

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    .line 644
    .local v8, "response":Landroid/os/Message;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v7, 0x0

    move v4, p1

    move-object v5, p2

    move v6, p3

    invoke-virtual/range {v3 .. v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->updateAdnByIndex(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;ILjava/lang/String;Landroid/os/Message;)V

    .line 645
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;)V

    .line 646
    .end local v8    # "response":Landroid/os/Message;
    monitor-exit v0
    :try_end_66
    .catchall {:try_start_52 .. :try_end_66} :catchall_6a

    .line 647
    :try_start_66
    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mErrorCause:I
    :try_end_68
    .catchall {:try_start_66 .. :try_end_68} :catchall_75

    monitor-exit p0

    return v1

    .line 646
    :catchall_6a
    move-exception v1

    :try_start_6b
    monitor-exit v0
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_6a

    :try_start_6c
    throw v1

    .line 626
    .end local v0    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    :cond_6d
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_75
    .catchall {:try_start_6c .. :try_end_75} :catchall_75

    .line 623
    .end local p1    # "efid":I
    .end local p2    # "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local p3    # "index":I
    :catchall_75
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist updateUsimPBRecordsBySearchWithError(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;)I
    .registers 15
    .param p1, "efid"    # I
    .param p2, "oldAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p3, "newAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    monitor-enter p0

    .line 405
    const/4 v0, -0x1

    .line 406
    .local v0, "index":I
    :try_start_2
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_9f

    .line 412
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-nez v1, :cond_1c

    .line 413
    const-string v1, "updateUsimPBRecordsBySearchWithError mMtkAdnCache is null"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLoge(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_2 .. :try_end_19} :catchall_a7

    .line 414
    monitor-exit p0

    const/4 v1, 0x0

    return v1

    .line 417
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;
    :cond_1c
    :try_start_1c
    sget-boolean v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->DBG:Z

    if-eqz v1, :cond_50

    .line 418
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateUsimPBRecordsBySearchWithError: efid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")==>("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogd(Ljava/lang/String;)V

    .line 421
    :cond_50
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->checkThread()V

    .line 422
    new-instance v1, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;

    invoke-direct {v1}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;-><init>()V

    .line 424
    .local v1, "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    monitor-enter v1
    :try_end_59
    .catchall {:try_start_1c .. :try_end_59} :catchall_a7

    .line 425
    :try_start_59
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkBaseHandler:Landroid/os/Handler;

    const/4 v3, 0x3

    invoke-virtual {v2, v3, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    .line 426
    .local v9, "response":Landroid/os/Message;
    invoke-virtual {p3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getNumber()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_6b

    .line 427
    const-string v2, ""

    invoke-virtual {p3, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setNumber(Ljava/lang/String;)V

    .line 429
    :cond_6b
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v8, 0x0

    const/4 v10, 0x0

    move v5, p1

    move-object v6, p2

    move-object v7, p3

    invoke-virtual/range {v4 .. v10}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->updateAdnBySearch(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;Ljava/lang/String;Landroid/os/Message;Ljava/lang/Object;)I

    move-result v2

    move v0, v2

    .line 431
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;)V

    .line 432
    .end local v9    # "response":Landroid/os/Message;
    monitor-exit v1
    :try_end_7b
    .catchall {:try_start_59 .. :try_end_7b} :catchall_9c

    .line 433
    :try_start_7b
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mErrorCause:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_98

    .line 434
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateUsimPBRecordsBySearchWithError success index is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogi(Ljava/lang/String;)V
    :try_end_96
    .catchall {:try_start_7b .. :try_end_96} :catchall_a7

    .line 435
    monitor-exit p0

    return v0

    .line 437
    :cond_98
    :try_start_98
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mErrorCause:I
    :try_end_9a
    .catchall {:try_start_98 .. :try_end_9a} :catchall_a7

    monitor-exit p0

    return v2

    .line 432
    :catchall_9c
    move-exception v2

    :try_start_9d
    monitor-exit v1
    :try_end_9e
    .catchall {:try_start_9d .. :try_end_9e} :catchall_9c

    :try_start_9e
    throw v2

    .line 408
    .end local v1    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    :cond_9f
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_a7
    .catchall {:try_start_9e .. :try_end_a7} :catchall_a7

    .line 404
    .end local v0    # "index":I
    .end local p1    # "efid":I
    .end local p2    # "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local p3    # "newAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catchall_a7
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist updateUsimPBRecordsInEfByIndexWithError(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)I
    .registers 26
    .param p1, "efid"    # I
    .param p2, "newTag"    # Ljava/lang/String;
    .param p3, "newPhoneNumber"    # Ljava/lang/String;
    .param p4, "newAnr"    # Ljava/lang/String;
    .param p5, "newGrpIds"    # Ljava/lang/String;
    .param p6, "newEmails"    # [Ljava/lang/String;
    .param p7, "index"    # I

    move-object/from16 v1, p0

    monitor-enter p0

    .line 572
    :try_start_3
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_cc

    .line 578
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-nez v0, :cond_1d

    .line 579
    const-string v0, "updateUsimPBRecordsInEfByIndexWithError mMtkAdnCache is null"

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLoge(Ljava/lang/String;)V
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_d4

    .line 580
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 583
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;
    :cond_1d
    :try_start_1d
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->DBG:Z

    if-eqz v0, :cond_5e

    .line 584
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateUsimPBRecordsInEfByIndexWithError: efid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v14, p1

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " Index="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v13, p7

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ==>  newAnr= "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v11, p4

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " newGrpIds = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v10, p5

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogd(Ljava/lang/String;)V

    goto :goto_66

    .line 583
    :cond_5e
    move/from16 v14, p1

    move-object/from16 v11, p4

    move-object/from16 v10, p5

    move/from16 v13, p7

    .line 588
    :goto_66
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->checkThread()V

    .line 589
    new-instance v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;-><init>()V

    move-object v12, v0

    .line 591
    .local v12, "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    monitor-enter v12
    :try_end_70
    .catchall {:try_start_1d .. :try_end_70} :catchall_d4

    .line 592
    :try_start_70
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkBaseHandler:Landroid/os/Handler;

    const/4 v2, 0x3

    invoke-virtual {v0, v2, v12}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v15
    :try_end_77
    .catchall {:try_start_70 .. :try_end_77} :catchall_c2

    .line 593
    .local v15, "response":Landroid/os/Message;
    if-nez p3, :cond_85

    .line 594
    :try_start_79
    const-string v0, ""
    :try_end_7b
    .catchall {:try_start_79 .. :try_end_7b} :catchall_7e

    move-object/from16 v16, v0

    .end local p3    # "newPhoneNumber":Ljava/lang/String;
    .local v0, "newPhoneNumber":Ljava/lang/String;
    goto :goto_87

    .line 603
    .end local v0    # "newPhoneNumber":Ljava/lang/String;
    .end local v15    # "response":Landroid/os/Message;
    .restart local p3    # "newPhoneNumber":Ljava/lang/String;
    :catchall_7e
    move-exception v0

    move-object/from16 v17, p2

    move-object/from16 v16, p3

    move-object v2, v12

    goto :goto_c8

    .line 593
    .restart local v15    # "response":Landroid/os/Message;
    :cond_85
    move-object/from16 v16, p3

    .line 596
    .end local p3    # "newPhoneNumber":Ljava/lang/String;
    .local v16, "newPhoneNumber":Ljava/lang/String;
    :goto_87
    if-nez p2, :cond_93

    .line 597
    :try_start_89
    const-string v0, ""
    :try_end_8b
    .catchall {:try_start_89 .. :try_end_8b} :catchall_8e

    move-object/from16 v17, v0

    .end local p2    # "newTag":Ljava/lang/String;
    .local v0, "newTag":Ljava/lang/String;
    goto :goto_95

    .line 603
    .end local v0    # "newTag":Ljava/lang/String;
    .end local v15    # "response":Landroid/os/Message;
    .restart local p2    # "newTag":Ljava/lang/String;
    :catchall_8e
    move-exception v0

    move-object/from16 v17, p2

    move-object v2, v12

    goto :goto_c8

    .line 596
    .restart local v15    # "response":Landroid/os/Message;
    :cond_93
    move-object/from16 v17, p2

    .line 599
    .end local p2    # "newTag":Ljava/lang/String;
    .local v17, "newTag":Ljava/lang/String;
    :goto_95
    :try_start_95
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    move-object v2, v0

    move/from16 v3, p1

    move/from16 v4, p7

    move-object/from16 v5, v17

    move-object/from16 v6, v16

    move-object/from16 v7, p4

    move-object/from16 v8, p6

    move-object/from16 v9, p5

    invoke-direct/range {v2 .. v9}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a9
    .catchall {:try_start_95 .. :try_end_a9} :catchall_bf

    move-object v2, v12

    .end local v12    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .local v2, "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    move-object v12, v0

    .line 601
    .local v12, "newAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_start_ab
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/4 v3, 0x0

    move-object v10, v0

    move/from16 v11, p1

    move/from16 v13, p7

    move-object v14, v3

    invoke-virtual/range {v10 .. v15}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->updateAdnByIndex(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;ILjava/lang/String;Landroid/os/Message;)V

    .line 602
    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;)V

    .line 603
    .end local v12    # "newAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v15    # "response":Landroid/os/Message;
    monitor-exit v2
    :try_end_bb
    .catchall {:try_start_ab .. :try_end_bb} :catchall_ca

    .line 604
    :try_start_bb
    iget v0, v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mErrorCause:I
    :try_end_bd
    .catchall {:try_start_bb .. :try_end_bd} :catchall_d4

    monitor-exit p0

    return v0

    .line 603
    .end local v2    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .local v12, "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    :catchall_bf
    move-exception v0

    move-object v2, v12

    .end local v12    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .restart local v2    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    goto :goto_c8

    .end local v2    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .end local v16    # "newPhoneNumber":Ljava/lang/String;
    .end local v17    # "newTag":Ljava/lang/String;
    .restart local v12    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .restart local p2    # "newTag":Ljava/lang/String;
    .restart local p3    # "newPhoneNumber":Ljava/lang/String;
    :catchall_c2
    move-exception v0

    move-object v2, v12

    move-object/from16 v17, p2

    move-object/from16 v16, p3

    .end local v12    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .end local p2    # "newTag":Ljava/lang/String;
    .end local p3    # "newPhoneNumber":Ljava/lang/String;
    .restart local v2    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .restart local v16    # "newPhoneNumber":Ljava/lang/String;
    .restart local v17    # "newTag":Ljava/lang/String;
    :goto_c8
    :try_start_c8
    monitor-exit v2
    :try_end_c9
    .catchall {:try_start_c8 .. :try_end_c9} :catchall_ca

    :try_start_c9
    throw v0

    :catchall_ca
    move-exception v0

    goto :goto_c8

    .line 574
    .end local v2    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .end local v16    # "newPhoneNumber":Ljava/lang/String;
    .end local v17    # "newTag":Ljava/lang/String;
    .restart local p2    # "newTag":Ljava/lang/String;
    .restart local p3    # "newPhoneNumber":Ljava/lang/String;
    :cond_cc
    new-instance v0, Ljava/lang/SecurityException;

    const-string v2, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d4
    .catchall {:try_start_c9 .. :try_end_d4} :catchall_d4

    .line 571
    .end local p1    # "efid":I
    .end local p2    # "newTag":Ljava/lang/String;
    .end local p3    # "newPhoneNumber":Ljava/lang/String;
    .end local p4    # "newAnr":Ljava/lang/String;
    .end local p5    # "newGrpIds":Ljava/lang/String;
    .end local p6    # "newEmails":[Ljava/lang/String;
    .end local p7    # "index":I
    :catchall_d4
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized blacklist updateUsimPBRecordsInEfBySearchWithError(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 35
    .param p1, "efid"    # I
    .param p2, "oldTag"    # Ljava/lang/String;
    .param p3, "oldPhoneNumber"    # Ljava/lang/String;
    .param p4, "oldAnr"    # Ljava/lang/String;
    .param p5, "oldGrpIds"    # Ljava/lang/String;
    .param p6, "oldEmails"    # [Ljava/lang/String;
    .param p7, "newTag"    # Ljava/lang/String;
    .param p8, "newPhoneNumber"    # Ljava/lang/String;
    .param p9, "newAnr"    # Ljava/lang/String;
    .param p10, "newGrpIds"    # Ljava/lang/String;
    .param p11, "newEmails"    # [Ljava/lang/String;

    move-object/from16 v1, p0

    monitor-enter p0

    .line 347
    const/4 v2, -0x1

    .line 348
    .local v2, "index":I
    :try_start_4
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "android.permission.WRITE_CONTACTS"

    invoke-virtual {v0, v3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_102

    .line 354
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    if-nez v0, :cond_1e

    .line 355
    const-string v0, "updateUsimPBRecordsInEfBySearchWithError mMtkAdnCache is null"

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLoge(Ljava/lang/String;)V
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_110

    .line 356
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 359
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;
    :cond_1e
    :try_start_1e
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->DBG:Z

    if-eqz v0, :cond_6b

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateUsimPBRecordsInEfBySearchWithError: efid="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v10, p1

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "oldAnr"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v11, p4

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " oldGrpIds "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v12, p5

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "==> newAnr= "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v9, p9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " newGrpIds = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v7, p10

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogd(Ljava/lang/String;)V

    goto :goto_75

    .line 359
    :cond_6b
    move/from16 v10, p1

    move-object/from16 v11, p4

    move-object/from16 v12, p5

    move-object/from16 v9, p9

    move-object/from16 v7, p10

    .line 364
    :goto_75
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->checkThread()V

    .line 365
    new-instance v0, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;

    invoke-direct {v0}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;-><init>()V

    move-object v4, v0

    .line 367
    .local v4, "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    monitor-enter v4
    :try_end_7f
    .catchall {:try_start_1e .. :try_end_7f} :catchall_110

    .line 368
    :try_start_7f
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkBaseHandler:Landroid/os/Handler;

    const/4 v3, 0x3

    invoke-virtual {v0, v3, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    .line 369
    .local v8, "response":Landroid/os/Message;
    new-instance v5, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    move-object/from16 v3, p2

    move-object/from16 v6, p3

    invoke-direct {v5, v3, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8f
    .catchall {:try_start_7f .. :try_end_8f} :catchall_f8

    .line 370
    .local v5, "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    if-nez p8, :cond_9e

    .line 371
    :try_start_91
    const-string v0, ""
    :try_end_93
    .catchall {:try_start_91 .. :try_end_93} :catchall_96

    move-object/from16 v21, v0

    .end local p8    # "newPhoneNumber":Ljava/lang/String;
    .local v0, "newPhoneNumber":Ljava/lang/String;
    goto :goto_a0

    .line 381
    .end local v0    # "newPhoneNumber":Ljava/lang/String;
    .end local v5    # "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v8    # "response":Landroid/os/Message;
    .restart local p8    # "newPhoneNumber":Ljava/lang/String;
    :catchall_96
    move-exception v0

    move-object/from16 v22, p7

    move-object/from16 v21, p8

    move-object v15, v4

    goto/16 :goto_fe

    .line 370
    .restart local v5    # "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v8    # "response":Landroid/os/Message;
    :cond_9e
    move-object/from16 v21, p8

    .line 373
    .end local p8    # "newPhoneNumber":Ljava/lang/String;
    .local v21, "newPhoneNumber":Ljava/lang/String;
    :goto_a0
    if-nez p7, :cond_ac

    .line 374
    :try_start_a2
    const-string v0, ""
    :try_end_a4
    .catchall {:try_start_a2 .. :try_end_a4} :catchall_a7

    move-object/from16 v22, v0

    .end local p7    # "newTag":Ljava/lang/String;
    .local v0, "newTag":Ljava/lang/String;
    goto :goto_ae

    .line 381
    .end local v0    # "newTag":Ljava/lang/String;
    .end local v5    # "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v8    # "response":Landroid/os/Message;
    .restart local p7    # "newTag":Ljava/lang/String;
    :catchall_a7
    move-exception v0

    move-object/from16 v22, p7

    move-object v15, v4

    goto :goto_fe

    .line 373
    .restart local v5    # "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v8    # "response":Landroid/os/Message;
    :cond_ac
    move-object/from16 v22, p7

    .line 376
    .end local p7    # "newTag":Ljava/lang/String;
    .local v22, "newTag":Ljava/lang/String;
    :goto_ae
    :try_start_ae
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v13, v0

    move-object/from16 v16, v22

    move-object/from16 v17, v21

    move-object/from16 v18, p9

    move-object/from16 v19, p11

    move-object/from16 v20, p10

    invoke-direct/range {v13 .. v20}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v0

    .line 378
    .local v6, "newAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mMtkAdnCache:Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;
    :try_end_c3
    .catchall {:try_start_ae .. :try_end_c3} :catchall_f5

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v3, v0

    move-object v15, v4

    .end local v4    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .local v15, "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    move/from16 v4, p1

    move-object v7, v13

    move-object v9, v14

    :try_start_cb
    invoke-virtual/range {v3 .. v9}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->updateAdnBySearch(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;Ljava/lang/String;Landroid/os/Message;Ljava/lang/Object;)I

    move-result v0

    move v2, v0

    .line 380
    invoke-virtual {v1, v15}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->waitForResult(Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;)V

    .line 381
    .end local v5    # "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v6    # "newAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v8    # "response":Landroid/os/Message;
    monitor-exit v15
    :try_end_d4
    .catchall {:try_start_cb .. :try_end_d4} :catchall_100

    .line 382
    :try_start_d4
    iget v0, v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mErrorCause:I

    const/4 v3, 0x1

    if-ne v0, v3, :cond_f1

    .line 383
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateUsimPBRecordsInEfBySearchWithError success index is "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mtkLogi(Ljava/lang/String;)V
    :try_end_ef
    .catchall {:try_start_d4 .. :try_end_ef} :catchall_110

    .line 384
    monitor-exit p0

    return v2

    .line 386
    :cond_f1
    :try_start_f1
    iget v0, v1, Lcom/mediatek/internal/telephony/phb/MtkIccPhoneBookInterfaceManager;->mErrorCause:I
    :try_end_f3
    .catchall {:try_start_f1 .. :try_end_f3} :catchall_110

    monitor-exit p0

    return v0

    .line 381
    .end local v15    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .restart local v4    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    :catchall_f5
    move-exception v0

    move-object v15, v4

    .end local v4    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .restart local v15    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    goto :goto_fe

    .end local v15    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .end local v21    # "newPhoneNumber":Ljava/lang/String;
    .end local v22    # "newTag":Ljava/lang/String;
    .restart local v4    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .restart local p7    # "newTag":Ljava/lang/String;
    .restart local p8    # "newPhoneNumber":Ljava/lang/String;
    :catchall_f8
    move-exception v0

    move-object v15, v4

    move-object/from16 v22, p7

    move-object/from16 v21, p8

    .end local v4    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .end local p7    # "newTag":Ljava/lang/String;
    .end local p8    # "newPhoneNumber":Ljava/lang/String;
    .restart local v15    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .restart local v21    # "newPhoneNumber":Ljava/lang/String;
    .restart local v22    # "newTag":Ljava/lang/String;
    :goto_fe
    :try_start_fe
    monitor-exit v15
    :try_end_ff
    .catchall {:try_start_fe .. :try_end_ff} :catchall_100

    :try_start_ff
    throw v0

    :catchall_100
    move-exception v0

    goto :goto_fe

    .line 350
    .end local v15    # "updateRequest":Lcom/android/internal/telephony/IccPhoneBookInterfaceManager$Request;
    .end local v21    # "newPhoneNumber":Ljava/lang/String;
    .end local v22    # "newTag":Ljava/lang/String;
    .restart local p7    # "newTag":Ljava/lang/String;
    .restart local p8    # "newPhoneNumber":Ljava/lang/String;
    :cond_102
    move/from16 v10, p1

    move-object/from16 v11, p4

    move-object/from16 v12, p5

    new-instance v0, Ljava/lang/SecurityException;

    const-string v3, "Requires android.permission.WRITE_CONTACTS permission"

    invoke-direct {v0, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_110
    .catchall {:try_start_ff .. :try_end_110} :catchall_110

    .line 346
    .end local v2    # "index":I
    .end local p1    # "efid":I
    .end local p2    # "oldTag":Ljava/lang/String;
    .end local p3    # "oldPhoneNumber":Ljava/lang/String;
    .end local p4    # "oldAnr":Ljava/lang/String;
    .end local p5    # "oldGrpIds":Ljava/lang/String;
    .end local p6    # "oldEmails":[Ljava/lang/String;
    .end local p7    # "newTag":Ljava/lang/String;
    .end local p8    # "newPhoneNumber":Ljava/lang/String;
    .end local p9    # "newAnr":Ljava/lang/String;
    .end local p10    # "newGrpIds":Ljava/lang/String;
    .end local p11    # "newEmails":[Ljava/lang/String;
    :catchall_110
    move-exception v0

    monitor-exit p0

    throw v0
.end method
