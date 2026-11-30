.class public Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;
.super Lcom/android/internal/telephony/uicc/AdnRecordCache;
.source "MtkAdnRecordCache.java"


# static fields
.field private static final blacklist ADN_FILE_SIZE:I = 0xfa

.field private static final blacklist DBG:Z

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkAdnRecordCache"

.field public static final blacklist MAX_PHB_NAME_LENGTH:I = 0x3c

.field public static final blacklist MAX_PHB_NUMBER_ANR_COUNT:I = 0x1

.field public static final blacklist MAX_PHB_NUMBER_ANR_LENGTH:I = 0x14

.field public static final blacklist MAX_PHB_NUMBER_LENGTH:I = 0x28

.field private static final blacklist PROP_FORCE_DEBUG_KEY:Ljava/lang/String; = "persist.vendor.log.tel_dbg"


# instance fields
.field private blacklist mCi:Lcom/android/internal/telephony/CommandsInterface;

.field private blacklist mCurrentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

.field private final blacklist mLock:Ljava/lang/Object;

.field protected blacklist mMtkAdnLikeFiles:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mNeedToWait:Z

.field private blacklist mSlotId:I

.field private blacklist mSuccess:Z

.field private blacklist mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 65
    nop

    .line 66
    const-string v0, "persist.vendor.log.tel_dbg"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1b

    .line 67
    const-string v0, "ro.build.type"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "user"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    move v1, v2

    goto :goto_1c

    :cond_1b
    nop

    :goto_1c
    sput-boolean v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->DBG:Z

    .line 65
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/UiccCardApplication;)V
    .registers 6
    .param p1, "fh"    # Lcom/android/internal/telephony/uicc/IccFileHandler;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p3, "app"    # Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 92
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/AdnRecordCache;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;)V

    .line 73
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSlotId:I

    .line 76
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mMtkAdnLikeFiles:Landroid/util/SparseArray;

    .line 84
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mLock:Ljava/lang/Object;

    .line 85
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSuccess:Z

    .line 86
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mNeedToWait:Z

    .line 93
    iput-object p2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 94
    iput-object p3, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mCurrentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 95
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-direct {v0, v1, p0, p2, p3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/uicc/AdnRecordCache;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/UiccCardApplication;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    .line 96
    if-eqz p3, :cond_31

    move-object v0, p3

    check-cast v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->getPhoneId()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSlotId:I

    .line 97
    :cond_31
    return-void
.end method

.method private blacklist clearUserWriters()V
    .registers 6

    .line 120
    const-string v0, "clearUserWriters"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logi(Ljava/lang/String;)V

    .line 121
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 122
    :try_start_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mNeedToWait "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mNeedToWait:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logi(Ljava/lang/String;)V

    .line 123
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mNeedToWait:Z

    if-eqz v1, :cond_2c

    .line 124
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mNeedToWait:Z

    .line 125
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 127
    :cond_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_8 .. :try_end_2d} :catchall_63

    .line 128
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUserWriteResponse:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 129
    .local v0, "size":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_34
    if-ge v1, v0, :cond_5d

    .line 130
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUserWriteResponse:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Message;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AdnCace reset "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUserWriteResponse:Landroid/util/SparseArray;

    .line 131
    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 130
    invoke-direct {p0, v2, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;)V

    .line 129
    add-int/lit8 v1, v1, 0x1

    goto :goto_34

    .line 133
    .end local v1    # "i":I
    :cond_5d
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUserWriteResponse:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 134
    return-void

    .line 127
    .end local v0    # "size":I
    :catchall_63
    move-exception v1

    :try_start_64
    monitor-exit v0
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_63

    throw v1
.end method

.method private blacklist dumpAdnLikeFile()V
    .registers 9

    .line 877
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mMtkAdnLikeFiles:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 878
    .local v0, "size":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dumpAdnLikeFile size "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 880
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1d
    if-ge v1, v0, :cond_8e

    .line 881
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mMtkAdnLikeFiles:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 883
    .local v2, "key":I
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mMtkAdnLikeFiles:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 884
    .local v3, "records":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dumpAdnLikeFile index "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " key "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "records size "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 885
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_5c
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_8b

    .line 886
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 887
    .local v5, "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mMtkAdnLikeFiles["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "]="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 885
    .end local v5    # "record":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    add-int/lit8 v4, v4, 0x1

    goto :goto_5c

    .line 880
    .end local v3    # "records":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    .end local v4    # "j":I
    :cond_8b
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 890
    .end local v1    # "i":I
    .end local v2    # "key":I
    :cond_8e
    return-void
.end method

.method private blacklist sendErrorResponse(Landroid/os/Message;Ljava/lang/String;)V
    .registers 4
    .param p1, "response"    # Landroid/os/Message;
    .param p2, "errString"    # Ljava/lang/String;

    .line 138
    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    .line 142
    return-void
.end method

.method private blacklist sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    .registers 6
    .param p1, "response"    # Landroid/os/Message;
    .param p2, "errString"    # Ljava/lang/String;
    .param p3, "ril_errno"    # I

    .line 146
    invoke-static {p3}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object v0

    .line 148
    .local v0, "e":Lcom/android/internal/telephony/CommandException;
    if-eqz p1, :cond_12

    .line 149
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logw(Ljava/lang/String;)V

    .line 150
    invoke-static {p1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v1

    iput-object v0, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 151
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 153
    :cond_12
    return-void
.end method


# virtual methods
.method public blacklist getRecordsIfLoaded(I)Ljava/util/ArrayList;
    .registers 9
    .param p1, "efid"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/telephony/uicc/AdnRecord;",
            ">;"
        }
    .end annotation

    .line 746
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mMtkAdnLikeFiles:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 747
    .local v0, "mtkAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 748
    .local v1, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/uicc/AdnRecord;>;"
    const/4 v2, 0x0

    .line 750
    .local v2, "index":I
    if-nez v0, :cond_32

    .line 751
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getRecordsIfLoaded, mtkAdnList is null, efid: 0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 752
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 751
    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->loge(Ljava/lang/String;)V

    .line 753
    const/4 v3, 0x0

    return-object v3

    .line 756
    :cond_32
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getRecordsIfLoaded, convert mtkAdnList, efid: 0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 757
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "record number:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 758
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 756
    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 759
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_64
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 760
    .local v4, "rcd":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 761
    if-nez v2, :cond_96

    .line 762
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getRecordsIfLoaded: index "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", adn:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 764
    :cond_96
    if-ltz v2, :cond_9b

    .line 765
    invoke-virtual {v1, v2, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 767
    .end local v4    # "rcd":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :cond_9b
    goto :goto_64

    .line 768
    :cond_9c
    return-object v1
.end method

.method public blacklist getRecordsIfLoaded(ILjava/lang/Object;)Ljava/util/ArrayList;
    .registers 4
    .param p1, "efid"    # I
    .param p2, "object"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;",
            ">;"
        }
    .end annotation

    .line 736
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mMtkAdnLikeFiles:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    return-object v0
.end method

.method public blacklist getSlotId()I
    .registers 2

    .line 116
    iget v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSlotId:I

    return v0
.end method

.method public bridge synthetic blacklist getUsimPhoneBookManager()Lcom/android/internal/telephony/gsm/UsimPhoneBookManager;
    .registers 2

    .line 62
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    .registers 2

    .line 893
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    return-object v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 10
    .param p1, "msg"    # Landroid/os/Message;

    .line 779
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_196

    goto/16 :goto_195

    .line 801
    :pswitch_7
    const-string v0, "EVENT_UPDATE_ADN_DONE"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 802
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 803
    :try_start_f
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mNeedToWait:Z

    if-eqz v1, :cond_115

    .line 804
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 805
    .local v1, "ar":Landroid/os/AsyncResult;
    iget v2, p1, Landroid/os/Message;->arg1:I

    .line 806
    .local v2, "efid":I
    iget v3, p1, Landroid/os/Message;->arg2:I

    .line 807
    .local v3, "index":I
    iget-object v4, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v4, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 809
    .local v4, "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    iget-object v5, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v5, :cond_d0

    if-eqz v4, :cond_d0

    .line 811
    invoke-virtual {v4, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setRecordIndex(I)V

    .line 812
    iget v5, v4, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEfid:I

    if-gtz v5, :cond_2e

    .line 813
    iput v2, v4, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEfid:I

    .line 816
    :cond_2e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mMtkAdnLikeFiles changed index:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",adn:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "efid: 0x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 818
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 816
    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 820
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mMtkAdnLikeFiles:Landroid/util/SparseArray;

    if-eqz v5, :cond_a5

    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mMtkAdnLikeFiles:Landroid/util/SparseArray;

    invoke-virtual {v5, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_a5

    .line 821
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mMtkAdnLikeFiles:Landroid/util/SparseArray;

    invoke-virtual {v5, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    add-int/lit8 v6, v3, -0x1

    invoke-virtual {v5, v6, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 822
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " index:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "   efid: 0x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 823
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 822
    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 825
    :cond_a5
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    if-eqz v5, :cond_d0

    const/16 v5, 0x6f3b

    if-eq v2, v5, :cond_d0

    .line 826
    const/16 v5, 0x4f3b

    if-ne v2, v5, :cond_c9

    .line 830
    add-int/lit16 v3, v3, 0xfa

    .line 831
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " index2:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 834
    :cond_c9
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    add-int/lit8 v6, v3, -0x1

    .line 835
    invoke-virtual {v5, v6, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateUsimPhonebookRecordsList(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)V

    .line 839
    :cond_d0
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUserWriteResponse:Landroid/util/SparseArray;

    invoke-virtual {v5, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Message;

    .line 840
    .local v5, "response":Landroid/os/Message;
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUserWriteResponse:Landroid/util/SparseArray;

    invoke-virtual {v6, v2}, Landroid/util/SparseArray;->delete(I)V

    .line 842
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MtkAdnRecordCache: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logi(Ljava/lang/String;)V

    .line 844
    iget-object v6, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v6, :cond_104

    if-eqz v5, :cond_104

    .line 845
    iget-object v6, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const/4 v7, 0x0

    invoke-static {v5, v7, v6}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 846
    invoke-virtual {v5}, Landroid/os/Message;->sendToTarget()V

    .line 848
    :cond_104
    iget-object v6, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const/4 v7, 0x0

    if-nez v6, :cond_10b

    const/4 v6, 0x1

    goto :goto_10c

    :cond_10b
    move v6, v7

    :goto_10c
    iput-boolean v6, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSuccess:Z

    .line 849
    iput-boolean v7, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mNeedToWait:Z

    .line 850
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mLock:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->notifyAll()V

    .line 852
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "efid":I
    .end local v3    # "index":I
    .end local v4    # "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v5    # "response":Landroid/os/Message;
    :cond_115
    monitor-exit v0

    .line 853
    goto/16 :goto_195

    .line 852
    :catchall_118
    move-exception v1

    monitor-exit v0
    :try_end_11a
    .catchall {:try_start_f .. :try_end_11a} :catchall_118

    throw v1

    .line 782
    :pswitch_11b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 783
    .local v0, "ar":Landroid/os/AsyncResult;
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 785
    .local v1, "efid":I
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mAdnLikeWaiters:Landroid/util/SparseArray;

    monitor-enter v2

    .line 786
    :try_start_124
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mAdnLikeWaiters:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 787
    .local v3, "waiters":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/Message;>;"
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mAdnLikeWaiters:Landroid/util/SparseArray;

    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->delete(I)V

    .line 788
    monitor-exit v2
    :try_end_132
    .catchall {:try_start_124 .. :try_end_132} :catchall_192

    .line 789
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_16c

    .line 790
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_LOAD_ALL_ADN_LIKE_DONE, put in ADN File, efid: 0x"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 791
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", mSlotId:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSlotId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 790
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 793
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mMtkAdnLikeFiles:Landroid/util/SparseArray;

    iget-object v4, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual {v2, v1, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_18e

    .line 795
    :cond_16c
    const-string v2, "MtkAdnRecordCache"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_LOAD_ALL_ADN_LIKE_DONE exception(slot "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSlotId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v2, v4, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 798
    :goto_18e
    invoke-virtual {p0, v3, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->notifyWaiters(Ljava/util/ArrayList;Landroid/os/AsyncResult;)V

    .line 799
    goto :goto_195

    .line 788
    .end local v3    # "waiters":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/Message;>;"
    :catchall_192
    move-exception v3

    :try_start_193
    monitor-exit v2
    :try_end_194
    .catchall {:try_start_193 .. :try_end_194} :catchall_192

    throw v3

    .line 857
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v1    # "efid":I
    :goto_195
    return-void

    :pswitch_data_196
    .packed-switch 0x1
        :pswitch_11b
        :pswitch_7
    .end packed-switch
.end method

.method protected blacklist logd(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 860
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->DBG:Z

    if-eqz v0, :cond_28

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkAdnRecordCache"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 861
    :cond_28
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 864
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkAdnRecordCache"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 865
    return-void
.end method

.method protected blacklist logi(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 868
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkAdnRecordCache"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 869
    return-void
.end method

.method protected blacklist logw(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 872
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkAdnRecordCache"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 873
    return-void
.end method

.method protected blacklist notifyWaiters(Ljava/util/ArrayList;Landroid/os/AsyncResult;)V
    .registers 8
    .param p2, "ar"    # Landroid/os/AsyncResult;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/os/Message;",
            ">;",
            "Landroid/os/AsyncResult;",
            ")V"
        }
    .end annotation

    .line 715
    .local p1, "waiters":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/Message;>;"
    if-nez p1, :cond_3

    .line 716
    return-void

    .line 719
    :cond_3
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .local v1, "s":I
    :goto_8
    if-ge v0, v1, :cond_35

    .line 720
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Message;

    .line 722
    .local v2, "waiter":Landroid/os/Message;
    if-eqz v2, :cond_32

    .line 723
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "NotifyWaiters: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logi(Ljava/lang/String;)V

    .line 724
    iget-object v3, p2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    iget-object v4, p2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v2, v3, v4}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 725
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 719
    .end local v2    # "waiter":Landroid/os/Message;
    :cond_32
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 728
    .end local v0    # "i":I
    .end local v1    # "s":I
    :cond_35
    return-void
.end method

.method public blacklist requestLoadAllAdnLike(IILandroid/os/Message;)V
    .registers 11
    .param p1, "efid"    # I
    .param p2, "extensionEf"    # I
    .param p3, "response"    # Landroid/os/Message;

    .line 645
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestLoadAllAdnLike efid = 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 646
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", extensionEf = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 645
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 648
    const/4 v0, 0x0

    const/16 v1, 0x4f30

    if-ne p1, v1, :cond_36

    .line 649
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-virtual {v2, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->loadEfFilesFromUsim(Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    .local v0, "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    goto :goto_3a

    .line 651
    .end local v0    # "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    :cond_36
    invoke-virtual {p0, p1, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getRecordsIfLoaded(ILjava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    .line 653
    .restart local v0    # "result":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    :goto_3a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "requestLoadAllAdnLike efid =  0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 654
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", result = null ? "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_5f

    move v5, v3

    goto :goto_60

    :cond_5f
    move v5, v4

    :goto_60
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 653
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logi(Ljava/lang/String;)V

    .line 658
    if-eqz v0, :cond_79

    .line 659
    if-eqz p3, :cond_78

    .line 660
    invoke-static {p3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v1

    iput-object v0, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    .line 661
    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    .line 664
    :cond_78
    return-void

    .line 665
    :cond_79
    if-nez v0, :cond_84

    if-ne p1, v1, :cond_84

    .line 666
    const-string v1, "Error occurs when query PBR"

    const/4 v2, 0x2

    invoke-direct {p0, p3, v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    .line 670
    return-void

    .line 674
    :cond_84
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mAdnLikeWaiters:Landroid/util/SparseArray;

    monitor-enter v1

    .line 675
    :try_start_87
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mAdnLikeWaiters:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 677
    .local v2, "waiters":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/Message;>;"
    if-eqz v2, :cond_96

    .line 681
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 682
    monitor-exit v1

    return-void

    .line 687
    :cond_96
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v5

    .line 688
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 690
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mAdnLikeWaiters:Landroid/util/SparseArray;

    invoke-virtual {v5, p1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 691
    monitor-exit v1
    :try_end_a5
    .catchall {:try_start_87 .. :try_end_a5} :catchall_e4

    .line 693
    if-gez p2, :cond_d5

    .line 696
    if-eqz p3, :cond_d4

    .line 697
    invoke-static {p3}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v1

    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EF is not known ADN-like EF:0x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 699
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    iput-object v3, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 700
    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    .line 703
    :cond_d4
    return-void

    .line 706
    :cond_d5
    new-instance v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-direct {v1, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;)V

    .line 707
    invoke-virtual {p0, v3, p1, v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->obtainMessage(III)Landroid/os/Message;

    move-result-object v3

    .line 706
    invoke-virtual {v1, p1, p2, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->loadAllFromEF(IILandroid/os/Message;)V

    .line 708
    return-void

    .line 691
    .end local v2    # "waiters":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/Message;>;"
    :catchall_e4
    move-exception v2

    :try_start_e5
    monitor-exit v1
    :try_end_e6
    .catchall {:try_start_e5 .. :try_end_e6} :catchall_e4

    throw v2
.end method

.method public blacklist reset()V
    .registers 3

    .line 105
    const-string v0, "reset"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logi(Ljava/lang/String;)V

    .line 106
    invoke-static {}, Ljava/lang/Thread;->dumpStack()V

    .line 107
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mMtkAdnLikeFiles:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 108
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->reset()V

    .line 109
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mAdnLikeWaiters:Landroid/util/SparseArray;

    monitor-enter v0

    .line 110
    :try_start_15
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->clearWaiters()V

    .line 111
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_1d

    .line 112
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->clearUserWriters()V

    .line 113
    return-void

    .line 111
    :catchall_1d
    move-exception v1

    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw v1
.end method

.method public declared-synchronized blacklist updateAdnByIndex(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;ILjava/lang/String;Landroid/os/Message;)V
    .registers 29
    .param p1, "efid"    # I
    .param p2, "adn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p3, "recordIndex"    # I
    .param p4, "pin2"    # Ljava/lang/String;
    .param p5, "response"    # Landroid/os/Message;

    move-object/from16 v1, p0

    move/from16 v0, p1

    move-object/from16 v9, p2

    move/from16 v10, p3

    move-object/from16 v11, p5

    monitor-enter p0

    .line 167
    :try_start_b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateAdnByIndex efid: 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", recordIndex:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", adn ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 169
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->extensionEfForEf(I)I

    move-result v2

    .line 170
    .local v2, "extensionEF":I
    const/4 v3, 0x0

    .line 171
    .local v3, "i":I
    const/4 v4, 0x0

    .line 173
    .local v4, "anr":Ljava/lang/String;
    if-gez v2, :cond_6f

    .line 174
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EF is not known ADN-like EF:0x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 175
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 174
    invoke-direct {v1, v11, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;)V
    :try_end_6d
    .catchall {:try_start_b .. :try_end_6d} :catchall_32a

    .line 176
    monitor-exit p0

    return-void

    .line 179
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;
    :cond_6f
    :try_start_6f
    iget-object v5, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mAlphaTag:Ljava/lang/String;

    if-nez v5, :cond_77

    .line 180
    const-string v5, ""

    iput-object v5, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mAlphaTag:Ljava/lang/String;

    .line 182
    :cond_77
    iget-object v5, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mAlphaTag:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x3c

    if-le v5, v6, :cond_9d

    .line 184
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "the input length of mAlphaTag is too long: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mAlphaTag:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x1f6

    invoke-direct {v1, v11, v5, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_9b
    .catchall {:try_start_6f .. :try_end_9b} :catchall_32a

    .line 188
    monitor-exit p0

    return-void

    .line 190
    :cond_9d
    :try_start_9d
    iget-object v5, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    if-nez v5, :cond_a5

    .line 191
    const-string v5, ""

    iput-object v5, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    .line 193
    :cond_a5
    iget-object v5, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    .line 194
    .local v5, "numLength":I
    iget-object v6, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    const/16 v7, 0x2b

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    const/4 v8, -0x1

    if-eq v6, v8, :cond_b8

    .line 195
    add-int/lit8 v5, v5, -0x1

    .line 198
    :cond_b8
    const/16 v6, 0x28

    if-le v5, v6, :cond_d8

    .line 199
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "the input length of phoneNumber is too long: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x1f5

    invoke-direct {v1, v11, v6, v7}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_d6
    .catchall {:try_start_9d .. :try_end_d6} :catchall_32a

    .line 204
    monitor-exit p0

    return-void

    .line 207
    :cond_d8
    const/4 v3, 0x0

    move v12, v5

    .end local v5    # "numLength":I
    .local v12, "numLength":I
    :goto_da
    const/4 v13, 0x1

    if-ge v3, v13, :cond_112

    .line 208
    :try_start_dd
    invoke-virtual {v9, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAdditionalNumber(I)Ljava/lang/String;

    move-result-object v5

    move-object v4, v5

    .line 209
    if-eqz v4, :cond_10f

    .line 210
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    .line 211
    .end local v12    # "numLength":I
    .restart local v5    # "numLength":I
    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-eq v6, v8, :cond_f0

    .line 212
    add-int/lit8 v5, v5, -0x1

    .line 215
    :cond_f0
    const/16 v6, 0x14

    if-le v5, v6, :cond_10e

    .line 216
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "the input length of additional number is too long: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x1f9

    invoke-direct {v1, v11, v6, v7}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_10c
    .catchall {:try_start_dd .. :try_end_10c} :catchall_32a

    .line 221
    monitor-exit p0

    return-void

    .line 215
    :cond_10e
    move v12, v5

    .line 207
    .end local v5    # "numLength":I
    .restart local v12    # "numLength":I
    :cond_10f
    add-int/lit8 v3, v3, 0x1

    goto :goto_da

    .line 226
    :cond_112
    :try_start_112
    iget-object v5, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    iget-object v6, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEmails:[Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkEmailLength([Ljava/lang/String;)Z

    move-result v5

    const/16 v14, 0x1fd

    if-nez v5, :cond_125

    .line 227
    const-string v5, "the email string is too long"

    invoke-direct {v1, v11, v5, v14}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_123
    .catchall {:try_start_112 .. :try_end_123} :catchall_32a

    .line 231
    monitor-exit p0

    return-void

    .line 236
    :cond_125
    const/4 v5, 0x0

    .line 238
    .local v5, "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    const/16 v15, 0x4f30

    const/4 v8, 0x0

    if-ne v0, v15, :cond_163

    .line 239
    :try_start_12b
    iget-object v6, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-virtual {v6, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->loadEfFilesFromUsim(Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v6

    .line 241
    .local v6, "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    if-nez v6, :cond_14d

    .line 242
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Adn list not exist for EF:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x1fb

    invoke-direct {v1, v11, v7, v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_14b
    .catchall {:try_start_12b .. :try_end_14b} :catchall_32a

    .line 246
    monitor-exit p0

    return-void

    .line 249
    :cond_14d
    add-int/lit8 v7, v10, -0x1

    :try_start_14f
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    move-object v5, v7

    .line 250
    iget v7, v5, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEfid:I

    move v0, v7

    .line 251
    .end local p1    # "efid":I
    .local v0, "efid":I
    iget v7, v5, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mExtRecord:I

    move v2, v7

    .line 253
    iput v0, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEfid:I

    move v7, v0

    move/from16 v16, v2

    move-object v6, v5

    goto :goto_167

    .line 238
    .end local v0    # "efid":I
    .end local v6    # "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    .restart local p1    # "efid":I
    :cond_163
    move v7, v0

    move/from16 v16, v2

    move-object v6, v5

    .line 257
    .end local v2    # "extensionEF":I
    .end local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local p1    # "efid":I
    .local v6, "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .local v7, "efid":I
    .local v16, "extensionEF":I
    :goto_167
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    iget-object v2, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEmails:[Ljava/lang/String;

    invoke-virtual {v0, v10, v2, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkEmailCapacityFree(I[Ljava/lang/String;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;)Z

    move-result v0

    const/16 v5, 0x1fc

    if-nez v0, :cond_17a

    .line 258
    const-string v0, "drop the email for the limitation of the SIM card"

    invoke-direct {v1, v11, v0, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_178
    .catchall {:try_start_14f .. :try_end_178} :catchall_32a

    .line 262
    monitor-exit p0

    return-void

    .line 265
    :cond_17a
    const/4 v0, 0x0

    move-object/from16 v17, v4

    move v4, v0

    .end local v3    # "i":I
    .local v4, "i":I
    .local v17, "anr":Ljava/lang/String;
    :goto_17e
    if-ge v4, v13, :cond_1ab

    .line 266
    :try_start_180
    invoke-virtual {v9, v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAdditionalNumber(I)Ljava/lang/String;

    move-result-object v0

    .line 267
    .end local v17    # "anr":Ljava/lang/String;
    .local v0, "anr":Ljava/lang/String;
    iget-object v2, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-virtual {v2, v0, v10, v4, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->isAnrCapacityFree(Ljava/lang/String;IILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)Z

    move-result v2

    if-nez v2, :cond_1a6

    .line 268
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "drop the additional number for the update fail: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x1fa

    invoke-direct {v1, v11, v2, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_1a4
    .catchall {:try_start_180 .. :try_end_1a4} :catchall_32a

    .line 272
    monitor-exit p0

    return-void

    .line 265
    :cond_1a6
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v17, v0

    goto :goto_17e

    .line 276
    .end local v0    # "anr":Ljava/lang/String;
    .restart local v17    # "anr":Ljava/lang/String;
    :cond_1ab
    :try_start_1ab
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    iget-object v2, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mSne:Ljava/lang/String;

    invoke-virtual {v0, v10, v2, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkSneCapacityFree(ILjava/lang/String;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;)Z

    move-result v0

    const/16 v3, 0x1fe

    if-nez v0, :cond_1be

    .line 277
    const-string v0, "drop the sne for the limitation of the SIM card"

    invoke-direct {v1, v11, v0, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_1bc
    .catchall {:try_start_1ab .. :try_end_1bc} :catchall_32a

    .line 281
    monitor-exit p0

    return-void

    .line 285
    :cond_1be
    :try_start_1be
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUserWriteResponse:Landroid/util/SparseArray;

    invoke-virtual {v0, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Message;

    move-object/from16 v18, v0

    .line 286
    .local v18, "pendingResponse":Landroid/os/Message;
    if-eqz v18, :cond_1ec

    .line 287
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Have pending update for EF:0x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 288
    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 287
    invoke-direct {v1, v11, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;)V
    :try_end_1ea
    .catchall {:try_start_1be .. :try_end_1ea} :catchall_32a

    .line 289
    monitor-exit p0

    return-void

    .line 292
    :cond_1ec
    :try_start_1ec
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUserWriteResponse:Landroid/util/SparseArray;

    invoke-virtual {v0, v7, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 293
    const/16 v2, 0x4f3c

    const/16 v14, 0x4f3b

    const/16 v13, 0x4f3a

    const/16 v0, 0x6f3a

    if-eq v7, v0, :cond_207

    if-eq v7, v15, :cond_207

    if-eq v7, v13, :cond_207

    if-eq v7, v14, :cond_207

    if-eq v7, v2, :cond_207

    const/16 v2, 0x4f3d

    if-ne v7, v2, :cond_21c

    .line 295
    :cond_207
    iget-object v2, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mAlphaTag:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_21c

    iget-object v2, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_21c

    .line 297
    iget-object v2, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-virtual {v2, v10}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->removeContactGroup(I)Z

    .line 302
    :cond_21c
    iget-object v2, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUserWriteResponse:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2
    :try_end_222
    .catchall {:try_start_1ec .. :try_end_222} :catchall_32a

    if-nez v2, :cond_226

    .line 303
    monitor-exit p0

    return-void

    .line 306
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;
    :cond_226
    :try_start_226
    iget-object v2, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_229
    .catchall {:try_start_226 .. :try_end_229} :catchall_32a

    .line 307
    const/4 v3, 0x0

    :try_start_22a
    iput-boolean v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSuccess:Z

    .line 308
    const/4 v3, 0x1

    iput-boolean v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mNeedToWait:Z

    .line 310
    new-instance v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;

    iget-object v5, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-direct {v3, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;)V

    .line 312
    const/4 v5, 0x2

    invoke-virtual {v1, v5, v7, v10, v9}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v21
    :try_end_23b
    .catchall {:try_start_22a .. :try_end_23b} :catchall_31f

    .line 310
    move-object/from16 v19, v2

    move-object v2, v3

    move-object/from16 v3, p2

    move/from16 v20, v4

    .end local v4    # "i":I
    .local v20, "i":I
    move v4, v7

    move/from16 v5, v16

    move-object/from16 v22, v6

    .end local v6    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .local v22, "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    move/from16 v6, p3

    move v14, v7

    .end local v7    # "efid":I
    .local v14, "efid":I
    move-object/from16 v7, p4

    move-object/from16 v8, v21

    :try_start_24e
    invoke-virtual/range {v2 .. v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->updateEF(Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;IIILjava/lang/String;Landroid/os/Message;)V
    :try_end_251
    .catchall {:try_start_24e .. :try_end_251} :catchall_31b

    .line 316
    :goto_251
    :try_start_251
    iget-boolean v2, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mNeedToWait:Z
    :try_end_253
    .catch Ljava/lang/InterruptedException; {:try_start_251 .. :try_end_253} :catch_313
    .catchall {:try_start_251 .. :try_end_253} :catchall_30f

    if-eqz v2, :cond_265

    .line 317
    :try_start_255
    iget-object v2, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_25a
    .catch Ljava/lang/InterruptedException; {:try_start_255 .. :try_end_25a} :catch_260
    .catchall {:try_start_255 .. :try_end_25a} :catchall_25b

    goto :goto_251

    .line 322
    :catchall_25b
    move-exception v0

    move-object/from16 v5, v22

    goto/16 :goto_326

    .line 319
    :catch_260
    move-exception v0

    move-object/from16 v5, v22

    goto/16 :goto_316

    .line 321
    :cond_265
    nop

    .line 322
    :try_start_266
    monitor-exit v19
    :try_end_267
    .catchall {:try_start_266 .. :try_end_267} :catchall_30f

    .line 323
    :try_start_267
    iget-boolean v2, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSuccess:Z
    :try_end_269
    .catchall {:try_start_267 .. :try_end_269} :catchall_32a

    if-nez v2, :cond_26d

    .line 324
    monitor-exit p0

    return-void

    .line 327
    :cond_26d
    if-eq v14, v0, :cond_292

    if-eq v14, v15, :cond_292

    if-eq v14, v13, :cond_292

    const/16 v0, 0x4f3b

    if-eq v14, v0, :cond_292

    const/16 v0, 0x4f3c

    if-eq v14, v0, :cond_292

    const/16 v0, 0x4f3d

    if-ne v14, v0, :cond_281

    const/4 v0, 0x0

    goto :goto_293

    .line 375
    :cond_281
    const/16 v0, 0x6f3b

    if-ne v14, v0, :cond_28c

    .line 376
    const/4 v0, 0x0

    :try_start_286
    invoke-static {v11, v0, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 377
    invoke-virtual/range {p5 .. p5}, Landroid/os/Message;->sendToTarget()V
    :try_end_28c
    .catchall {:try_start_286 .. :try_end_28c} :catchall_32a

    .line 380
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;
    :cond_28c
    move/from16 v4, v20

    move-object/from16 v5, v22

    goto/16 :goto_2fc

    .line 327
    :cond_292
    const/4 v0, 0x0

    .line 330
    :goto_293
    :try_start_293
    iget-object v2, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    iget-object v3, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mSne:Ljava/lang/String;
    :try_end_297
    .catch Ljava/lang/Exception; {:try_start_293 .. :try_end_297} :catch_305
    .catchall {:try_start_293 .. :try_end_297} :catchall_32a

    move-object/from16 v5, v22

    .end local v22    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_start_299
    invoke-virtual {v2, v3, v10, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateSneByAdnIndex(Ljava/lang/String;ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)I

    move-result v2

    .line 332
    .local v2, "mResult":I
    const/16 v3, -0x1e

    if-ne v3, v2, :cond_2a9

    .line 333
    const-string v0, "drop the SNE for the limitation of the SIM card"

    const/16 v3, 0x1fe

    invoke-direct {v1, v11, v0, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    goto :goto_2b4

    .line 337
    :cond_2a9
    const/16 v4, -0x28

    if-ne v4, v2, :cond_2b7

    .line 338
    const-string v0, "the sne string is too long"

    const/16 v3, 0x1ff

    invoke-direct {v1, v11, v0, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_2b4
    .catch Ljava/lang/Exception; {:try_start_299 .. :try_end_2b4} :catch_301
    .catchall {:try_start_299 .. :try_end_2b4} :catchall_32a

    .line 374
    .end local v2    # "mResult":I
    :goto_2b4
    move/from16 v4, v20

    goto :goto_2fc

    .line 343
    .restart local v2    # "mResult":I
    :cond_2b7
    const/4 v6, 0x0

    .end local v20    # "i":I
    .local v6, "i":I
    :goto_2b8
    const/4 v7, 0x1

    if-ge v6, v7, :cond_2ce

    .line 344
    :try_start_2bb
    invoke-virtual {v9, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAdditionalNumber(I)Ljava/lang/String;

    move-result-object v8
    :try_end_2bf
    .catch Ljava/lang/Exception; {:try_start_2bb .. :try_end_2bf} :catch_2fe
    .catchall {:try_start_2bb .. :try_end_2bf} :catchall_32a

    .line 345
    .end local v17    # "anr":Ljava/lang/String;
    .local v8, "anr":Ljava/lang/String;
    :try_start_2bf
    iget-object v13, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-virtual {v13, v8, v10, v6, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateAnrByAdnIndex(Ljava/lang/String;IILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)V
    :try_end_2c4
    .catch Ljava/lang/Exception; {:try_start_2bf .. :try_end_2c4} :catch_2c9
    .catchall {:try_start_2bf .. :try_end_2c4} :catchall_32a

    .line 343
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v17, v8

    goto :goto_2b8

    .line 369
    .end local v2    # "mResult":I
    :catch_2c9
    move-exception v0

    move v4, v6

    move-object/from16 v17, v8

    goto :goto_30a

    .line 347
    .end local v8    # "anr":Ljava/lang/String;
    .restart local v2    # "mResult":I
    .restart local v17    # "anr":Ljava/lang/String;
    :cond_2ce
    :try_start_2ce
    iget-object v7, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    iget-object v8, v9, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEmails:[Ljava/lang/String;

    .line 348
    invoke-virtual {v7, v8, v10, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateEmailsByAdnIndex([Ljava/lang/String;ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)I

    move-result v7

    .line 349
    .local v7, "success":I
    if-ne v3, v7, :cond_2e0

    .line 350
    const-string v0, "drop the email for the limitation of the SIM card"

    const/16 v3, 0x1fc

    invoke-direct {v1, v11, v0, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    goto :goto_2fb

    .line 354
    :cond_2e0
    if-ne v4, v7, :cond_2ea

    .line 355
    const-string v0, "the email string is too long"

    const/16 v3, 0x1fd

    invoke-direct {v1, v11, v0, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    goto :goto_2fb

    .line 359
    :cond_2ea
    const/16 v3, -0x32

    if-ne v3, v7, :cond_2f5

    .line 360
    const-string v0, "Unkown error occurs when update email"

    const/4 v3, 0x2

    invoke-direct {v1, v11, v0, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    goto :goto_2fb

    .line 365
    :cond_2f5
    invoke-static {v11, v0, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 366
    invoke-virtual/range {p5 .. p5}, Landroid/os/Message;->sendToTarget()V
    :try_end_2fb
    .catch Ljava/lang/Exception; {:try_start_2ce .. :try_end_2fb} :catch_2fe
    .catchall {:try_start_2ce .. :try_end_2fb} :catchall_32a

    .line 374
    .end local v2    # "mResult":I
    .end local v7    # "success":I
    :goto_2fb
    move v4, v6

    .line 380
    .end local v6    # "i":I
    .restart local v4    # "i":I
    :goto_2fc
    monitor-exit p0

    return-void

    .line 369
    .end local v4    # "i":I
    .restart local v6    # "i":I
    :catch_2fe
    move-exception v0

    move v4, v6

    goto :goto_30a

    .end local v6    # "i":I
    .restart local v20    # "i":I
    :catch_301
    move-exception v0

    move/from16 v4, v20

    goto :goto_30a

    .end local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v22    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catch_305
    move-exception v0

    move-object/from16 v5, v22

    move/from16 v4, v20

    .line 370
    .end local v20    # "i":I
    .end local v22    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v4    # "i":I
    .restart local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :goto_30a
    :try_start_30a
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_30d
    .catchall {:try_start_30a .. :try_end_30d} :catchall_32a

    .line 373
    monitor-exit p0

    return-void

    .line 322
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v4    # "i":I
    .end local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v20    # "i":I
    .restart local v22    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catchall_30f
    move-exception v0

    move-object/from16 v5, v22

    .end local v22    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    goto :goto_326

    .line 319
    .end local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v22    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catch_313
    move-exception v0

    move-object/from16 v5, v22

    .line 320
    .end local v22    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .local v0, "e":Ljava/lang/InterruptedException;
    .restart local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :goto_316
    :try_start_316
    monitor-exit v19
    :try_end_317
    .catchall {:try_start_316 .. :try_end_317} :catchall_319

    monitor-exit p0

    return-void

    .line 322
    .end local v0    # "e":Ljava/lang/InterruptedException;
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;
    :catchall_319
    move-exception v0

    goto :goto_326

    .end local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v22    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catchall_31b
    move-exception v0

    move-object/from16 v5, v22

    .end local v22    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    goto :goto_326

    .end local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v14    # "efid":I
    .end local v20    # "i":I
    .restart local v4    # "i":I
    .local v6, "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .local v7, "efid":I
    :catchall_31f
    move-exception v0

    move-object/from16 v19, v2

    move/from16 v20, v4

    move-object v5, v6

    move v14, v7

    .end local v4    # "i":I
    .end local v6    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v7    # "efid":I
    .restart local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v14    # "efid":I
    .restart local v20    # "i":I
    :goto_326
    :try_start_326
    monitor-exit v19
    :try_end_327
    .catchall {:try_start_326 .. :try_end_327} :catchall_328

    :try_start_327
    throw v0
    :try_end_328
    .catchall {:try_start_327 .. :try_end_328} :catchall_32a

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;
    :catchall_328
    move-exception v0

    goto :goto_326

    .line 166
    .end local v5    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v12    # "numLength":I
    .end local v14    # "efid":I
    .end local v16    # "extensionEF":I
    .end local v17    # "anr":Ljava/lang/String;
    .end local v18    # "pendingResponse":Landroid/os/Message;
    .end local v20    # "i":I
    .end local p2    # "adn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local p3    # "recordIndex":I
    .end local p4    # "pin2":Ljava/lang/String;
    .end local p5    # "response":Landroid/os/Message;
    :catchall_32a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized blacklist updateAdnBySearch(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;Ljava/lang/String;Landroid/os/Message;Ljava/lang/Object;)I
    .registers 32
    .param p1, "efid"    # I
    .param p2, "oldAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p3, "newAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .param p4, "pin2"    # Ljava/lang/String;
    .param p5, "response"    # Landroid/os/Message;
    .param p6, "object"    # Ljava/lang/Object;

    move-object/from16 v1, p0

    move/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p5

    monitor-enter p0

    .line 400
    :try_start_b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateAdnBySearch efid 0x:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", oldAdn ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "], new Adn["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 402
    const/4 v3, -0x1

    .line 404
    .local v3, "index":I
    const/4 v4, 0x0

    .line 405
    .local v4, "i":I
    const/4 v5, 0x0

    .line 406
    .local v5, "anr":Ljava/lang/String;
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->extensionEfForEf(I)I

    move-result v6

    .line 408
    .local v6, "extensionEF":I
    if-gez v6, :cond_70

    .line 409
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "EF is not known ADN-like EF:0x"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 410
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 409
    invoke-direct {v1, v11, v7}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;)V
    :try_end_6e
    .catchall {:try_start_b .. :try_end_6e} :catchall_3b6

    .line 411
    monitor-exit p0

    return v3

    .line 414
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;
    :cond_70
    :try_start_70
    iget-object v7, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mAlphaTag:Ljava/lang/String;

    if-nez v7, :cond_78

    .line 415
    const-string v7, ""

    iput-object v7, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mAlphaTag:Ljava/lang/String;

    .line 417
    :cond_78
    iget-object v7, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mAlphaTag:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x3c

    if-le v7, v8, :cond_9e

    .line 419
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "the input length of mAlphaTag is too long: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mAlphaTag:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x1f6

    invoke-direct {v1, v11, v7, v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_9c
    .catchall {:try_start_70 .. :try_end_9c} :catchall_3b6

    .line 423
    monitor-exit p0

    return v3

    .line 425
    :cond_9e
    :try_start_9e
    iget-object v7, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    if-nez v7, :cond_a6

    .line 426
    const-string v7, ""

    iput-object v7, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    .line 428
    :cond_a6
    iget-object v7, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    .line 429
    .local v7, "numLength":I
    iget-object v8, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    const/16 v9, 0x2b

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    const/4 v12, -0x1

    if-eq v8, v12, :cond_b9

    .line 430
    add-int/lit8 v7, v7, -0x1

    .line 433
    :cond_b9
    const/16 v8, 0x28

    if-le v7, v8, :cond_d9

    .line 435
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "the input length of phoneNumber is too long: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x1f5

    invoke-direct {v1, v11, v8, v9}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_d7
    .catchall {:try_start_9e .. :try_end_d7} :catchall_3b6

    .line 440
    monitor-exit p0

    return v3

    .line 443
    :cond_d9
    const/4 v4, 0x0

    move v13, v7

    .end local v7    # "numLength":I
    .local v13, "numLength":I
    :goto_db
    const/4 v14, 0x1

    if-ge v4, v14, :cond_113

    .line 444
    :try_start_de
    invoke-virtual {v10, v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAdditionalNumber(I)Ljava/lang/String;

    move-result-object v7

    move-object v5, v7

    .line 445
    if-eqz v5, :cond_110

    .line 446
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    .line 447
    .end local v13    # "numLength":I
    .restart local v7    # "numLength":I
    invoke-virtual {v5, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-eq v8, v12, :cond_f1

    .line 448
    add-int/lit8 v7, v7, -0x1

    .line 451
    :cond_f1
    const/16 v8, 0x14

    if-le v7, v8, :cond_10f

    .line 452
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "the input length of additional number is too long: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x1f9

    invoke-direct {v1, v11, v8, v9}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_10d
    .catchall {:try_start_de .. :try_end_10d} :catchall_3b6

    .line 457
    monitor-exit p0

    return v3

    .line 451
    :cond_10f
    move v13, v7

    .line 443
    .end local v7    # "numLength":I
    .restart local v13    # "numLength":I
    :cond_110
    add-int/lit8 v4, v4, 0x1

    goto :goto_db

    .line 463
    :cond_113
    :try_start_113
    iget-object v7, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    iget-object v8, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEmails:[Ljava/lang/String;

    invoke-virtual {v7, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkEmailLength([Ljava/lang/String;)Z

    move-result v7

    const/16 v15, 0x1fd

    if-nez v7, :cond_126

    .line 464
    const-string v7, "the email string is too long"

    invoke-direct {v1, v11, v7, v15}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_124
    .catchall {:try_start_113 .. :try_end_124} :catchall_3b6

    .line 468
    monitor-exit p0

    return v3

    .line 473
    :cond_126
    const/16 v9, 0x4f30

    const/4 v8, 0x0

    if-ne v0, v9, :cond_132

    .line 474
    :try_start_12b
    iget-object v7, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-virtual {v7, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->loadEfFilesFromUsim(Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v7

    .local v7, "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    goto :goto_136

    .line 476
    .end local v7    # "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    :cond_132
    invoke-virtual {v1, v0, v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getRecordsIfLoaded(ILjava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v7

    .line 479
    .restart local v7    # "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    :goto_136
    if-nez v7, :cond_152

    .line 480
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Adn list not exist for EF:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x1fb

    invoke-direct {v1, v11, v8, v9}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_150
    .catchall {:try_start_12b .. :try_end_150} :catchall_3b6

    .line 484
    monitor-exit p0

    return v3

    .line 490
    :cond_152
    const/16 v16, 0x1

    .line 491
    .local v16, "count":I
    :try_start_154
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v17

    .local v17, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    :goto_158
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_173

    .line 492
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v8, v18

    check-cast v8, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    invoke-virtual {v2, v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->isEqual(Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;)Z

    move-result v8

    if-eqz v8, :cond_16f

    .line 493
    move/from16 v3, v16

    .line 494
    goto :goto_173

    .line 496
    :cond_16f
    add-int/lit8 v16, v16, 0x1

    const/4 v8, 0x0

    goto :goto_158

    .line 498
    .end local v17    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    :cond_173
    :goto_173
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "updateAdnBySearch index "

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logi(Ljava/lang/String;)V

    .line 499
    if-ne v3, v12, :cond_1cc

    .line 500
    iget-object v8, v2, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mAlphaTag:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_1b4

    iget-object v8, v2, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mNumber:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_1b4

    .line 501
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Adn record don\'t exist for "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x1f7

    invoke-direct {v1, v11, v8, v9}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    goto :goto_1ca

    .line 506
    :cond_1b4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Adn record don\'t exist for "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v1, v11, v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;)V
    :try_end_1ca
    .catchall {:try_start_154 .. :try_end_1ca} :catchall_3b6

    .line 508
    :goto_1ca
    monitor-exit p0

    return v3

    .line 511
    :cond_1cc
    const/4 v8, 0x0

    .line 512
    .local v8, "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    if-ne v0, v9, :cond_1ec

    .line 514
    add-int/lit8 v12, v3, -0x1

    :try_start_1d1
    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    move-object v8, v12

    .line 515
    iget v12, v8, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEfid:I

    move v0, v12

    .line 516
    .end local p1    # "efid":I
    .local v0, "efid":I
    iget v12, v8, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mExtRecord:I

    move v6, v12

    .line 517
    iget v12, v8, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mRecordNumber:I

    move v3, v12

    .line 521
    iput v0, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEfid:I

    .line 522
    iput v6, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mExtRecord:I

    .line 523
    iput v3, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mRecordNumber:I

    move v12, v0

    move v15, v3

    move/from16 v18, v6

    goto :goto_1f0

    .line 512
    .end local v0    # "efid":I
    .restart local p1    # "efid":I
    :cond_1ec
    move v12, v0

    move v15, v3

    move/from16 v18, v6

    .line 526
    .end local v3    # "index":I
    .end local v6    # "extensionEF":I
    .end local p1    # "efid":I
    .local v12, "efid":I
    .local v15, "index":I
    .local v18, "extensionEF":I
    :goto_1f0
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUserWriteResponse:Landroid/util/SparseArray;

    invoke-virtual {v0, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Message;

    move-object/from16 v19, v0

    .line 528
    .local v19, "pendingResponse":Landroid/os/Message;
    if-eqz v19, :cond_21e

    .line 529
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Have pending update for EF:0x"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 530
    invoke-static {v12}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 529
    invoke-direct {v1, v11, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;)V
    :try_end_21c
    .catchall {:try_start_1d1 .. :try_end_21c} :catchall_3b6

    .line 531
    monitor-exit p0

    return v15

    .line 533
    :cond_21e
    if-nez v12, :cond_238

    .line 534
    :try_start_220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Abnormal efid: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v11, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;)V
    :try_end_236
    .catchall {:try_start_220 .. :try_end_236} :catchall_3b6

    .line 535
    monitor-exit p0

    return v15

    .line 537
    :cond_238
    :try_start_238
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    iget-object v3, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEmails:[Ljava/lang/String;

    invoke-virtual {v0, v15, v3, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkEmailCapacityFree(I[Ljava/lang/String;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;)Z

    move-result v0

    const/16 v6, 0x1fc

    if-nez v0, :cond_24b

    .line 538
    const-string v0, "drop the email for the limitation of the SIM card"

    invoke-direct {v1, v11, v0, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_249
    .catchall {:try_start_238 .. :try_end_249} :catchall_3b6

    .line 542
    monitor-exit p0

    return v15

    .line 544
    :cond_24b
    const/4 v0, 0x0

    move-object/from16 v20, v5

    move v5, v0

    .end local v4    # "i":I
    .local v5, "i":I
    .local v20, "anr":Ljava/lang/String;
    :goto_24f
    if-ge v5, v14, :cond_27c

    .line 545
    :try_start_251
    invoke-virtual {v10, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAdditionalNumber(I)Ljava/lang/String;

    move-result-object v0

    .line 546
    .end local v20    # "anr":Ljava/lang/String;
    .local v0, "anr":Ljava/lang/String;
    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-virtual {v3, v0, v15, v5, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->isAnrCapacityFree(Ljava/lang/String;IILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)Z

    move-result v3

    if-nez v3, :cond_277

    .line 547
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "drop the additional number for the write fail: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x1fa

    invoke-direct {v1, v11, v3, v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_275
    .catchall {:try_start_251 .. :try_end_275} :catchall_3b6

    .line 551
    monitor-exit p0

    return v15

    .line 544
    :cond_277
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v20, v0

    goto :goto_24f

    .line 555
    .end local v0    # "anr":Ljava/lang/String;
    .restart local v20    # "anr":Ljava/lang/String;
    :cond_27c
    :try_start_27c
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    iget-object v3, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mSne:Ljava/lang/String;

    invoke-virtual {v0, v15, v3, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkSneCapacityFree(ILjava/lang/String;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;)Z

    move-result v0

    const/16 v4, 0x1fe

    if-nez v0, :cond_28f

    .line 556
    const-string v0, "drop the sne for the limitation of the SIM card"

    invoke-direct {v1, v11, v0, v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V
    :try_end_28d
    .catchall {:try_start_27c .. :try_end_28d} :catchall_3b6

    .line 560
    monitor-exit p0

    return v15

    .line 563
    :cond_28f
    :try_start_28f
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUserWriteResponse:Landroid/util/SparseArray;

    invoke-virtual {v0, v12, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 565
    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_297
    .catchall {:try_start_28f .. :try_end_297} :catchall_3b6

    .line 566
    const/4 v0, 0x0

    :try_start_298
    iput-boolean v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSuccess:Z

    .line 567
    iput-boolean v14, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mNeedToWait:Z

    .line 569
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;

    iget-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-direct {v0, v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;)V

    .line 571
    const/4 v4, 0x2

    invoke-virtual {v1, v4, v12, v15, v10}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v21
    :try_end_2a8
    .catchall {:try_start_298 .. :try_end_2a8} :catchall_3aa

    .line 569
    move-object/from16 v22, v3

    move-object v3, v0

    const/16 v0, 0x1fe

    move-object/from16 v4, p3

    move/from16 v23, v5

    .end local v5    # "i":I
    .local v23, "i":I
    move v5, v12

    move/from16 v6, v18

    move-object/from16 v24, v7

    .end local v7    # "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    .local v24, "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    move v7, v15

    move-object v14, v8

    const/4 v0, 0x0

    .end local v8    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .local v14, "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    move-object/from16 v8, p4

    move v0, v9

    move-object/from16 v9, v21

    :try_start_2be
    invoke-virtual/range {v3 .. v9}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordLoader;->updateEF(Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;IIILjava/lang/String;Landroid/os/Message;)V
    :try_end_2c1
    .catchall {:try_start_2be .. :try_end_2c1} :catchall_3a8

    .line 576
    :goto_2c1
    :try_start_2c1
    iget-boolean v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mNeedToWait:Z

    if-eqz v3, :cond_2cb

    .line 577
    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->wait()V
    :try_end_2ca
    .catch Ljava/lang/InterruptedException; {:try_start_2c1 .. :try_end_2ca} :catch_3a4
    .catchall {:try_start_2c1 .. :try_end_2ca} :catchall_3b4

    goto :goto_2c1

    .line 581
    :cond_2cb
    nop

    .line 582
    :try_start_2cc
    monitor-exit v22
    :try_end_2cd
    .catchall {:try_start_2cc .. :try_end_2cd} :catchall_3b4

    .line 583
    :try_start_2cd
    iget-boolean v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSuccess:Z

    if-nez v3, :cond_2eb

    .line 584
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateAdnBySearch mSuccess:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mSuccess:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->loge(Ljava/lang/String;)V
    :try_end_2e9
    .catchall {:try_start_2cd .. :try_end_2e9} :catchall_3b6

    .line 585
    monitor-exit p0

    return v15

    .line 587
    :cond_2eb
    const/4 v3, 0x0

    .line 588
    .local v3, "success":I
    const/16 v4, 0x6f3a

    if-eq v12, v4, :cond_328

    if-eq v12, v0, :cond_328

    const/16 v0, 0x4f3a

    if-eq v12, v0, :cond_328

    const/16 v0, 0x4f3b

    if-eq v12, v0, :cond_328

    const/16 v0, 0x4f3c

    if-eq v12, v0, :cond_328

    const/16 v0, 0x4f3d

    if-ne v12, v0, :cond_303

    goto :goto_328

    .line 629
    :cond_303
    const/16 v0, 0x6f3b

    if-ne v12, v0, :cond_324

    .line 630
    :try_start_307
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateAdnBySearch FDN response:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 631
    const/4 v0, 0x0

    invoke-static {v11, v0, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 632
    invoke-virtual/range {p5 .. p5}, Landroid/os/Message;->sendToTarget()V

    .line 634
    :cond_324
    move/from16 v5, v23

    goto/16 :goto_3a2

    .line 590
    :cond_328
    :goto_328
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    iget-object v4, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mSne:Ljava/lang/String;

    invoke-virtual {v0, v4, v15, v14}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateSneByAdnIndex(Ljava/lang/String;ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)I

    move-result v0

    .line 591
    .local v0, "mResult":I
    const/16 v4, -0x1e

    if-ne v4, v0, :cond_33c

    .line 592
    const-string v4, "drop the SNE for the limitation of the SIM card"

    const/16 v5, 0x1fe

    invoke-direct {v1, v11, v4, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    goto :goto_347

    .line 596
    :cond_33c
    const/16 v5, -0x28

    if-ne v5, v0, :cond_34a

    .line 597
    const-string v4, "the sne string is too long"

    const/16 v5, 0x1ff

    invoke-direct {v1, v11, v4, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    .line 629
    .end local v0    # "mResult":I
    :goto_347
    move/from16 v5, v23

    goto :goto_3a2

    .line 602
    .restart local v0    # "mResult":I
    :cond_34a
    const/4 v6, 0x0

    .end local v23    # "i":I
    .local v6, "i":I
    :goto_34b
    const/4 v7, 0x1

    if-ge v6, v7, :cond_35c

    .line 603
    invoke-virtual {v10, v6}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAdditionalNumber(I)Ljava/lang/String;

    move-result-object v8

    .line 604
    .end local v20    # "anr":Ljava/lang/String;
    .local v8, "anr":Ljava/lang/String;
    iget-object v9, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    invoke-virtual {v9, v8, v15, v6, v14}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateAnrByAdnIndex(Ljava/lang/String;IILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)V

    .line 602
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v20, v8

    goto :goto_34b

    .line 606
    .end local v8    # "anr":Ljava/lang/String;
    .restart local v20    # "anr":Ljava/lang/String;
    :cond_35c
    iget-object v7, v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->mUsimPhoneBookManager:Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    iget-object v8, v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->mEmails:[Ljava/lang/String;

    invoke-virtual {v7, v8, v15, v14}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateEmailsByAdnIndex([Ljava/lang/String;ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)I

    move-result v7

    move v3, v7

    .line 609
    if-ne v4, v3, :cond_36f

    .line 610
    const-string v4, "drop the email for the limitation of the SIM card"

    const/16 v5, 0x1fc

    invoke-direct {v1, v11, v4, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    goto :goto_3a1

    .line 613
    :cond_36f
    if-ne v5, v3, :cond_379

    .line 614
    const-string v4, "the email string is too long"

    const/16 v5, 0x1fd

    invoke-direct {v1, v11, v4, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    goto :goto_3a1

    .line 618
    :cond_379
    const/16 v4, -0x32

    if-ne v4, v3, :cond_384

    .line 619
    const-string v4, "Unkown error occurs when update email"

    const/4 v5, 0x2

    invoke-direct {v1, v11, v4, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->sendErrorResponse(Landroid/os/Message;Ljava/lang/String;I)V

    goto :goto_3a1

    .line 624
    :cond_384
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateAdnBySearch response:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->logd(Ljava/lang/String;)V

    .line 625
    const/4 v4, 0x0

    invoke-static {v11, v4, v4}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 626
    invoke-virtual/range {p5 .. p5}, Landroid/os/Message;->sendToTarget()V
    :try_end_3a1
    .catchall {:try_start_307 .. :try_end_3a1} :catchall_3b6

    .line 629
    .end local v0    # "mResult":I
    :goto_3a1
    move v5, v6

    .line 634
    .end local v6    # "i":I
    .restart local v5    # "i":I
    :goto_3a2
    monitor-exit p0

    return v15

    .line 579
    .end local v3    # "success":I
    .end local v5    # "i":I
    .restart local v23    # "i":I
    :catch_3a4
    move-exception v0

    .line 580
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_3a5
    monitor-exit v22
    :try_end_3a6
    .catchall {:try_start_3a5 .. :try_end_3a6} :catchall_3a8

    monitor-exit p0

    return v15

    .line 582
    .end local v0    # "e":Ljava/lang/InterruptedException;
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;
    :catchall_3a8
    move-exception v0

    goto :goto_3b2

    .end local v14    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v23    # "i":I
    .end local v24    # "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    .restart local v5    # "i":I
    .restart local v7    # "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    .local v8, "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catchall_3aa
    move-exception v0

    move-object/from16 v22, v3

    move/from16 v23, v5

    move-object/from16 v24, v7

    move-object v14, v8

    .end local v5    # "i":I
    .end local v7    # "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    .end local v8    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v14    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v23    # "i":I
    .restart local v24    # "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    :goto_3b2
    :try_start_3b2
    monitor-exit v22
    :try_end_3b3
    .catchall {:try_start_3b2 .. :try_end_3b3} :catchall_3b4

    :try_start_3b3
    throw v0
    :try_end_3b4
    .catchall {:try_start_3b3 .. :try_end_3b4} :catchall_3b6

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;
    :catchall_3b4
    move-exception v0

    goto :goto_3b2

    .line 399
    .end local v12    # "efid":I
    .end local v13    # "numLength":I
    .end local v14    # "foundAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v15    # "index":I
    .end local v16    # "count":I
    .end local v18    # "extensionEF":I
    .end local v19    # "pendingResponse":Landroid/os/Message;
    .end local v20    # "anr":Ljava/lang/String;
    .end local v23    # "i":I
    .end local v24    # "oldAdnList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;>;"
    .end local p2    # "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local p3    # "newAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local p4    # "pin2":Ljava/lang/String;
    .end local p5    # "response":Landroid/os/Message;
    .end local p6    # "object":Ljava/lang/Object;
    :catchall_3b6
    move-exception v0

    monitor-exit p0

    throw v0
.end method
