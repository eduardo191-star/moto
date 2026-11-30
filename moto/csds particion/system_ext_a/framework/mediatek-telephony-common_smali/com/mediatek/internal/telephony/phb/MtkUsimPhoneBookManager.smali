.class public Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
.super Lcom/android/internal/telephony/gsm/UsimPhoneBookManager;
.source "MtkUsimPhoneBookManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;
    }
.end annotation


# static fields
.field private static final blacklist DBG:Z

.field private static final blacklist EVENT_AAS_LOAD_DONE_OPTMZ:I = 0x1c

.field private static final blacklist EVENT_AAS_UPDATE_DONE:I = 0xa

.field private static final blacklist EVENT_ANR_RECORD_LOAD_OPTMZ_DONE:I = 0x17

.field private static final blacklist EVENT_ANR_UPDATE_DONE:I = 0x9

.field private static final blacklist EVENT_EMAIL_RECORD_LOAD_OPTMZ_DONE:I = 0x16

.field private static final blacklist EVENT_EMAIL_UPDATE_DONE:I = 0x8

.field private static final blacklist EVENT_EXT1_LOAD_DONE:I = 0x3e9

.field private static final blacklist EVENT_GAS_LOAD_DONE:I = 0x6

.field private static final blacklist EVENT_GAS_UPDATE_DONE:I = 0xd

.field private static final blacklist EVENT_GET_RECORDS_SIZE_DONE:I = 0x3e8

.field private static final blacklist EVENT_GRP_RECORD_LOAD_DONE:I = 0x11

.field private static final blacklist EVENT_GRP_UPDATE_DONE:I = 0xc

.field private static final blacklist EVENT_QUERY_ANR_AVAILABLE_OPTMZ_DONE:I = 0x1a

.field private static final blacklist EVENT_QUERY_EMAIL_AVAILABLE_OPTMZ_DONE:I = 0x19

.field private static final blacklist EVENT_QUERY_PHB_ADN_INFO:I = 0x15

.field private static final blacklist EVENT_QUERY_SNE_AVAILABLE_OPTMZ_DONE:I = 0x1b

.field private static final blacklist EVENT_SELECT_EF_FILE_DONE:I = 0x14

.field private static final blacklist EVENT_SNE_RECORD_LOAD_OPTMZ_DONE:I = 0x18

.field private static final blacklist EVENT_SNE_UPDATE_DONE:I = 0xb

.field private static final blacklist EVENT_UPB_CAPABILITY_QUERY_DONE:I = 0x13

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkUsimPhoneBookManager"

.field private static final blacklist PBR_NOT_NEED_NOTIFY:I = -0x1

.field private static final blacklist PROP_FORCE_DEBUG_KEY:Ljava/lang/String; = "persist.vendor.log.tel_dbg"

.field private static final blacklist UPB_EF_AAS:I = 0x3

.field private static final blacklist UPB_EF_ANR:I = 0x0

.field private static final blacklist UPB_EF_EMAIL:I = 0x1

.field private static final blacklist UPB_EF_GAS:I = 0x4

.field private static final blacklist UPB_EF_SNE:I = 0x2

.field private static final blacklist USIM_DEFAULT_MAX_ADN_FILE_SIZE:I = 0xfa

.field private static final blacklist USIM_DEFAULT_MAX_EMAIL_FILE_SIZE:I = 0x64

.field public static final blacklist USIM_ERROR_CAPACITY_FULL:I = -0x1e

.field public static final blacklist USIM_ERROR_GROUP_COUNT:I = -0x14

.field public static final blacklist USIM_ERROR_NAME_LEN:I = -0xa

.field public static final blacklist USIM_ERROR_OTHERS:I = -0x32

.field public static final blacklist USIM_ERROR_STRING_TOOLONG:I = -0x28

.field private static final blacklist USIM_MAX_AAS_ENTRIES_COUNT:I = 0x5

.field private static final blacklist USIM_TYPE2_CONDITIONAL_LENGTH:I = 0x2


# instance fields
.field private blacklist mAasForAnr:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mAasLock:Ljava/lang/Object;

.field private blacklist mAdnFileSize:I

.field private blacklist mAdnRecordSize:[I

.field private blacklist mAnrInfo:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[I>;"
        }
    .end annotation
.end field

.field private blacklist mAnrRecordSize:I

.field protected blacklist mBaseHandler:Landroid/os/Handler;

.field private blacklist mCi:Lcom/mediatek/internal/telephony/MtkRIL;

.field private blacklist mCurrentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

.field protected blacklist mEfData:Lcom/mediatek/internal/telephony/uicc/EFResponseData;

.field private blacklist mEmailFileSize:I

.field private blacklist mEmailInfo:[I

.field private blacklist mEmailRecordSize:I

.field private blacklist mExt1FileList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "[B>;>;"
        }
    .end annotation
.end field

.field private blacklist mGasForGrp:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/phb/UsimGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mGasLock:Ljava/lang/Object;

.field private blacklist mIsReset:Z

.field private blacklist mMtkPhoneBookRecords:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private blacklist mPbrNeedNotify:I

.field private blacklist mReadEFLinerRecordSizeNum:I

.field private blacklist mReadingAnrNum:Ljava/util/concurrent/atomic/AtomicInteger;

.field private blacklist mReadingEmailNum:Ljava/util/concurrent/atomic/AtomicInteger;

.field private blacklist mReadingGrpNum:Ljava/util/concurrent/atomic/AtomicInteger;

.field private blacklist mReadingSneNum:Ljava/util/concurrent/atomic/AtomicInteger;

.field private blacklist mRecordSize:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "[I>;"
        }
    .end annotation
.end field

.field private blacklist mRefreshAdnInfo:Z

.field private blacklist mRefreshAnrInfo:Z

.field private blacklist mRefreshEmailInfo:Z

.field private blacklist mResult:I

.field private blacklist mSlotId:I

.field private blacklist mSneInfo:[I

.field private final blacklist mUPBCapabilityLock:Ljava/lang/Object;

.field private blacklist mUpbCap:[I

.field private blacklist mUpbDone:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmReadEFLinerRecordSizeNum(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadEFLinerRecordSizeNum:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRecordSize(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;)Landroid/util/SparseArray;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRecordSize:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmRecordSize(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;Landroid/util/SparseArray;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRecordSize:Landroid/util/SparseArray;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlogi(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 84
    nop

    .line 85
    const-string v0, "persist.vendor.log.tel_dbg"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1b

    .line 86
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
    sput-boolean v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->DBG:Z

    .line 84
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/uicc/AdnRecordCache;)V
    .registers 6
    .param p1, "fh"    # Lcom/android/internal/telephony/uicc/IccFileHandler;
    .param p2, "cache"    # Lcom/android/internal/telephony/uicc/AdnRecordCache;

    .line 220
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/uicc/AdnRecordCache;)V

    .line 90
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    .line 91
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    .line 92
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    .line 93
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasLock:Ljava/lang/Object;

    .line 96
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    .line 97
    const/16 v1, 0x64

    iput v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailFileSize:I

    .line 98
    const/16 v1, 0xfa

    iput v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    .line 99
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    .line 102
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbDone:I

    .line 103
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsReset:Z

    .line 105
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    .line 106
    iput v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadEFLinerRecordSizeNum:I

    .line 112
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshEmailInfo:Z

    .line 113
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAnrInfo:Z

    .line 114
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAdnInfo:Z

    .line 118
    const/16 v2, 0x8

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    .line 119
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    .line 163
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingAnrNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 164
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingEmailNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 165
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingGrpNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 166
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingSneNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 167
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 169
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEfData:Lcom/mediatek/internal/telephony/uicc/EFResponseData;

    .line 176
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;-><init>(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mBaseHandler:Landroid/os/Handler;

    .line 221
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/uicc/AdnRecordCache;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/UiccCardApplication;)V
    .registers 10
    .param p1, "fh"    # Lcom/android/internal/telephony/uicc/IccFileHandler;
    .param p2, "cache"    # Lcom/android/internal/telephony/uicc/AdnRecordCache;
    .param p3, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p4, "app"    # Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 225
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/uicc/AdnRecordCache;)V

    .line 90
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    .line 91
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    .line 92
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    .line 93
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasLock:Ljava/lang/Object;

    .line 96
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    .line 97
    const/16 v1, 0x64

    iput v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailFileSize:I

    .line 98
    const/16 v1, 0xfa

    iput v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    .line 99
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    .line 102
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbDone:I

    .line 103
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsReset:Z

    .line 105
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    .line 106
    iput v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadEFLinerRecordSizeNum:I

    .line 112
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshEmailInfo:Z

    .line 113
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAnrInfo:Z

    .line 114
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAdnInfo:Z

    .line 118
    const/16 v2, 0x8

    new-array v3, v2, [I

    iput-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    .line 119
    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    .line 163
    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v3, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingAnrNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 164
    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v3, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingEmailNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 165
    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v3, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingGrpNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 166
    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v3, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingSneNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 167
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 169
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEfData:Lcom/mediatek/internal/telephony/uicc/EFResponseData;

    .line 176
    new-instance v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$1;-><init>(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mBaseHandler:Landroid/os/Handler;

    .line 227
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mMtkPhoneBookRecords:Ljava/util/ArrayList;

    .line 228
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mMtkPhoneBookRecords:Ljava/util/ArrayList;

    .line 229
    .local v1, "tempPhoneBookRecords":Ljava/util/ArrayList;, "Ljava/util/ArrayList<*>;"
    iput-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 231
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    .line 232
    move-object v3, p3

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 233
    iput-object p4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCurrentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 234
    if-nez p4, :cond_88

    move v3, v0

    goto :goto_8c

    :cond_88
    invoke-virtual {p4}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v3

    :goto_8c
    iput v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    .line 235
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_8f
    if-ge v3, v2, :cond_98

    .line 236
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aput v0, v4, v3

    .line 235
    add-int/lit8 v3, v3, 0x1

    goto :goto_8f

    .line 238
    .end local v3    # "i":I
    :cond_98
    const-string v0, "constructor finished. "

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 239
    return-void
.end method

.method private blacklist buildAnrRecordOptmz(Ljava/lang/String;I)[Ljava/lang/String;
    .registers 7
    .param p1, "number"    # Ljava/lang/String;
    .param p2, "aas"    # I

    .line 806
    const/16 v0, 0x81

    .line 809
    .local v0, "ton":I
    const/16 v1, 0x2b

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_37

    .line 810
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-eq v2, v1, :cond_2d

    .line 812
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There are multiple \'+\' in the number: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkUsimPhoneBookManager"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 814
    :cond_2d
    const/16 v0, 0x91

    .line 815
    const-string v1, "+"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 818
    :cond_37
    const/16 v1, 0x4e

    const/16 v2, 0x3f

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 820
    const/16 v1, 0x2c

    const/16 v2, 0x70

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 822
    const/16 v1, 0x3b

    const/16 v2, 0x77

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 829
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    .line 830
    .local v1, "res":[Ljava/lang/String;
    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 831
    const/4 v2, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 832
    const/4 v2, 0x2

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 834
    return-object v1
.end method

.method private blacklist checkIsPhbReady()Z
    .registers 11

    .line 3770
    const-string v0, "false"

    .line 3771
    .local v0, "strPhbReady":Ljava/lang/String;
    const-string v1, ""

    .line 3772
    .local v1, "strAllSimState":Ljava/lang/String;
    const-string v2, ""

    .line 3773
    .local v2, "strCurSimState":Ljava/lang/String;
    const/4 v3, 0x0

    .line 3775
    .local v3, "isSimLocked":Z
    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_29

    .line 3776
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[isPhbReady] InvalidSlotId slotId: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3777
    return v5

    .line 3780
    :cond_29
    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    const-string v6, "vendor.gsm.sim.ril.phbready"

    const-string v7, "false"

    invoke-static {v4, v6, v7}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3783
    const-string v4, "ro.vendor.mtk_ril_mode"

    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "c6m_1rild"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "true"

    const-string v7, "[isPhbReady] isPhbReady: "

    if-eqz v4, :cond_5e

    .line 3784
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3785
    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    return v4

    .line 3788
    :cond_5e
    const-string v4, "gsm.sim.state"

    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3789
    if-eqz v1, :cond_85

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_85

    .line 3790
    const-string v4, ","

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 3791
    .local v4, "values":[Ljava/lang/String;
    iget v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    if-ltz v8, :cond_85

    iget v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    array-length v9, v4

    if-ge v8, v9, :cond_85

    iget v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    aget-object v8, v4, v8

    if-eqz v8, :cond_85

    .line 3792
    iget v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    aget-object v2, v4, v8

    .line 3796
    .end local v4    # "values":[Ljava/lang/String;
    :cond_85
    const-string v4, "NETWORK_LOCKED"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v8, 0x1

    if-nez v4, :cond_99

    .line 3797
    const-string v4, "PIN_REQUIRED"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_97

    goto :goto_99

    :cond_97
    move v4, v5

    goto :goto_9a

    :cond_99
    :goto_99
    move v4, v8

    :goto_9a
    move v3, v4

    .line 3799
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ",strSimState: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3800
    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c2

    if-nez v3, :cond_c2

    move v5, v8

    :cond_c2
    return v5
.end method

.method private blacklist countEmailCapacity(I)I
    .registers 15
    .param p1, "adnIndex"    # I

    .line 2302
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v1, -0x1

    if-eqz v0, :cond_a6

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_a6

    .line 2306
    :cond_f
    add-int/lit8 v0, p1, -0x1

    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    div-int/2addr v0, v2

    .line 2307
    .local v0, "pbrRecNum":I
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    mul-int/2addr v2, v0

    .line 2308
    .local v2, "nOffset":I
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 2309
    .local v3, "numAdnRecs":I
    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    add-int/2addr v4, v2

    .line 2310
    .local v4, "nMax":I
    if-ge v3, v4, :cond_24

    move v5, v3

    goto :goto_25

    :cond_24
    move v5, v4

    :goto_25
    move v4, v5

    .line 2311
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v5, v5, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 2312
    .local v5, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    const/16 v6, 0xca

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 2313
    .local v6, "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    const/4 v7, 0x0

    .line 2315
    .local v7, "used":I
    if-eqz v6, :cond_a5

    .line 2316
    const/4 v1, 0x0

    .line 2317
    .local v1, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    const/4 v8, 0x0

    .line 2319
    .local v8, "emails":[Ljava/lang/String;
    move v9, v2

    .local v9, "i":I
    :goto_3e
    if-ge v9, v4, :cond_8d

    .line 2321
    :try_start_40
    iget-object v10, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_48
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_40 .. :try_end_48} :catch_4a

    move-object v1, v10

    .line 2326
    goto :goto_73

    .line 2322
    :catch_4a
    move-exception v10

    .line 2323
    .local v10, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "countEmailCapacity: mPhoneBookRecords IndexOutOfBoundsException mPhoneBookRecords.size() is "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v12, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 2325
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "index is "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2323
    const-string v12, "MtkUsimPhoneBookManager"

    invoke-static {v12, v11}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2328
    .end local v10    # "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_73
    if-nez v1, :cond_76

    .line 2330
    goto :goto_8a

    .line 2333
    :cond_76
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getEmails()[Ljava/lang/String;

    move-result-object v8

    .line 2334
    if-eqz v8, :cond_8a

    array-length v10, v8

    if-lez v10, :cond_8a

    const/4 v10, 0x0

    aget-object v10, v8, v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_8a

    .line 2336
    add-int/lit8 v7, v7, 0x1

    .line 2319
    :cond_8a
    :goto_8a
    add-int/lit8 v9, v9, 0x1

    goto :goto_3e

    .line 2339
    .end local v9    # "i":I
    :cond_8d
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "countEmailCapacity: email used: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2340
    .end local v1    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v8    # "emails":[Ljava/lang/String;
    nop

    .line 2343
    return v7

    .line 2341
    :cond_a5
    return v1

    .line 2303
    .end local v0    # "pbrRecNum":I
    .end local v2    # "nOffset":I
    .end local v3    # "numAdnRecs":I
    .end local v4    # "nMax":I
    .end local v5    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v6    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v7    # "used":I
    :cond_a6
    :goto_a6
    return v1
.end method

.method private blacklist countEmailFileSize()I
    .registers 5

    .line 2287
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 2288
    .local v0, "numAdnRecs":I
    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    div-int v1, v0, v1

    .line 2290
    .local v1, "totalPbrRecNum":I
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    rem-int v2, v0, v2

    if-lez v2, :cond_12

    .line 2291
    add-int/lit8 v1, v1, 0x1

    .line 2294
    :cond_12
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    if-eqz v2, :cond_25

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    array-length v2, v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_25

    if-lez v1, :cond_25

    .line 2295
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    div-int/2addr v2, v1

    return v2

    .line 2297
    :cond_25
    const/16 v2, 0x64

    return v2
.end method

.method private blacklist decodeGas(Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .param p1, "srcGas"    # Ljava/lang/String;

    .line 1503
    const-string v0, "MtkUsimPhoneBookManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[decodeGas] gas string is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p1, :cond_12

    const-string v2, "null"

    goto :goto_13

    :cond_12
    move-object v2, p1

    :goto_13
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1505
    if-eqz p1, :cond_5b

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    rem-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_2f

    goto :goto_5b

    .line 1509
    :cond_2f
    const/4 v1, 0x0

    .line 1512
    .local v1, "retGas":Ljava/lang/String;
    :try_start_30
    invoke-static {p1}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v2

    .line 1513
    .local v2, "ba":[B
    if-nez v2, :cond_3c

    .line 1514
    const-string v3, "gas string is null"

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1515
    return-object v1

    .line 1517
    :cond_3c
    new-instance v3, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    const-string v5, "utf-16be"

    const/4 v6, 0x0

    invoke-direct {v3, v2, v6, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_4a
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_30 .. :try_end_4a} :catch_53
    .catch Ljava/lang/RuntimeException; {:try_start_30 .. :try_end_4a} :catch_4c

    move-object v1, v3

    .line 1522
    .end local v2    # "ba":[B
    :goto_4b
    goto :goto_5a

    .line 1520
    :catch_4c
    move-exception v2

    .line 1521
    .local v2, "ex":Ljava/lang/RuntimeException;
    const-string v3, "[decodeGas] RuntimeException"

    invoke-static {v0, v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_5a

    .line 1518
    .end local v2    # "ex":Ljava/lang/RuntimeException;
    :catch_53
    move-exception v2

    .line 1519
    .local v2, "ex":Ljava/io/UnsupportedEncodingException;
    const-string v3, "[decodeGas] implausible UnsupportedEncodingException"

    invoke-static {v0, v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v2    # "ex":Ljava/io/UnsupportedEncodingException;
    goto :goto_4b

    .line 1523
    :goto_5a
    return-object v1

    .line 1506
    .end local v1    # "retGas":Ljava/lang/String;
    :cond_5b
    :goto_5b
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist encodeToUcs2(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p1, "input"    # Ljava/lang/String;

    .line 1528
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1530
    .local v0, "output":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2b

    .line 1531
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    .line 1532
    .local v2, "hexInt":Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_15
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x4

    if-ge v3, v4, :cond_25

    .line 1533
    const-string v4, "0"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1532
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 1535
    .end local v3    # "j":I
    :cond_25
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1530
    .end local v2    # "hexInt":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 1538
    .end local v1    # "i":I
    :cond_2b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private blacklist getAdnStorageInfo()[I
    .registers 5

    .line 3332
    const-string v0, "getAdnStorageInfo"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3334
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    if-eqz v0, :cond_2d

    .line 3335
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3336
    :try_start_c
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 3337
    const/16 v2, 0x15

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 3336
    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->queryPhbStorageInfo(ILandroid/os/Message;)V
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_2a

    .line 3339
    :try_start_18
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1d
    .catch Ljava/lang/InterruptedException; {:try_start_18 .. :try_end_1d} :catch_1e
    .catchall {:try_start_18 .. :try_end_1d} :catchall_2a

    .line 3342
    goto :goto_26

    .line 3340
    :catch_1e
    move-exception v1

    .line 3341
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_1f
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v3, "Interrupted Exception in getAdnStorageInfo"

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3343
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1f .. :try_end_27} :catchall_2a

    .line 3349
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    return-object v0

    .line 3343
    :catchall_2a
    move-exception v1

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw v1

    .line 3345
    :cond_2d
    const-string v0, "MtkUsimPhoneBookManager"

    const-string v1, "GetAdnStorageInfo: filehandle is null."

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3346
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist getPhonebookMemStorageExt2G()[Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;
    .registers 13

    .line 3601
    const/4 v0, 0x1

    new-array v1, v0, [Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;

    .line 3602
    .local v1, "response":[Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;
    new-instance v2, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;-><init>()V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 3603
    const/4 v2, 0x0

    .line 3604
    .local v2, "size":[I
    const/16 v4, 0x6f3a

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v2

    .line 3606
    const/4 v4, 0x2

    if-eqz v2, :cond_2f

    .line 3607
    aget-object v5, v1, v3

    aget v6, v2, v3

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAdnLength(I)V

    .line 3608
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->isAdnAccessible()Z

    move-result v5

    if-ne v5, v0, :cond_2a

    .line 3609
    aget-object v5, v1, v3

    aget v6, v2, v4

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAdnTotal(I)V

    goto :goto_2f

    .line 3611
    :cond_2a
    aget-object v5, v1, v3

    invoke-virtual {v5, v3}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAdnTotal(I)V

    .line 3615
    :cond_2f
    :goto_2f
    aget-object v5, v1, v3

    const/16 v6, 0xa8

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAdnType(I)V

    .line 3616
    aget-object v5, v1, v3

    invoke-virtual {v5, v0}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setSliceIndex(I)V

    .line 3617
    const/16 v5, 0x6f4a

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v2

    .line 3619
    if-eqz v2, :cond_51

    .line 3620
    aget-object v6, v1, v3

    aget v7, v2, v3

    invoke-virtual {v6, v7}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setExt1Length(I)V

    .line 3621
    aget-object v6, v1, v3

    aget v7, v2, v4

    invoke-virtual {v6, v7}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setExt1Total(I)V

    .line 3624
    :cond_51
    aget-object v6, v1, v3

    const/16 v7, 0xaa

    invoke-virtual {v6, v7}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setExt1Type(I)V

    .line 3626
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    if-eqz v6, :cond_f6

    .line 3627
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 3628
    const/16 v7, 0x3e9

    :try_start_61
    invoke-virtual {p0, v7}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    .line 3629
    .local v7, "msg":Landroid/os/Message;
    iput v3, v7, Landroid/os/Message;->arg1:I

    .line 3630
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {v8, v5, v7}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFLinearFixedAll(ILandroid/os/Message;)V
    :try_end_6c
    .catchall {:try_start_61 .. :try_end_6c} :catchall_f3

    .line 3633
    :try_start_6c
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v5}, Ljava/lang/Object;->wait()V
    :try_end_71
    .catch Ljava/lang/InterruptedException; {:try_start_6c .. :try_end_71} :catch_72
    .catchall {:try_start_6c .. :try_end_71} :catchall_f3

    .line 3636
    goto :goto_7a

    .line 3634
    :catch_72
    move-exception v5

    .line 3635
    .local v5, "e":Ljava/lang/InterruptedException;
    :try_start_73
    const-string v8, "MtkUsimPhoneBookManager"

    const-string v9, "Interrupted Exception in readExt1FileAndWait"

    invoke-static {v8, v9}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3637
    .end local v5    # "e":Ljava/lang/InterruptedException;
    .end local v7    # "msg":Landroid/os/Message;
    :goto_7a
    monitor-exit v6
    :try_end_7b
    .catchall {:try_start_73 .. :try_end_7b} :catchall_f3

    .line 3643
    const/4 v5, 0x0

    .line 3645
    .local v5, "used":I
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    if-eqz v6, :cond_d5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lez v6, :cond_d5

    .line 3646
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;

    .line 3648
    .local v6, "ext1":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[B>;"
    if-eqz v6, :cond_d5

    .line 3649
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    .line 3651
    .local v7, "len":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_97
    if-ge v8, v7, :cond_d5

    .line 3652
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 3653
    .local v9, "arr":[B
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "ext1["

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "]="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static {v9}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {p0, v10}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3654
    if-eqz v9, :cond_d2

    array-length v10, v9

    if-lez v10, :cond_d2

    .line 3655
    aget-byte v10, v9, v3

    if-eq v10, v0, :cond_d0

    aget-byte v10, v9, v3

    if-ne v10, v4, :cond_d2

    .line 3656
    :cond_d0
    add-int/lit8 v5, v5, 0x1

    .line 3651
    .end local v9    # "arr":[B
    :cond_d2
    add-int/lit8 v8, v8, 0x1

    goto :goto_97

    .line 3663
    .end local v6    # "ext1":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[B>;"
    .end local v7    # "len":I
    .end local v8    # "i":I
    :cond_d5
    aget-object v0, v1, v3

    invoke-virtual {v0, v5}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setExt1Used(I)V

    .line 3664
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getPhonebookMemStorageExt2G:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v3, v1, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3665
    return-object v1

    .line 3637
    .end local v5    # "used":I
    :catchall_f3
    move-exception v0

    :try_start_f4
    monitor-exit v6
    :try_end_f5
    .catchall {:try_start_f4 .. :try_end_f5} :catchall_f3

    throw v0

    .line 3639
    :cond_f6
    const-string v0, "MtkUsimPhoneBookManager"

    const-string v3, "readExt1FileAndWait-IccFileHandler is null"

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3640
    return-object v1
.end method

.method private blacklist getUsimEfType(I)I
    .registers 6
    .param p1, "efTag"    # I

    .line 2392
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_4f

    .line 2397
    :cond_e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v0, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 2399
    .local v0, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-nez v0, :cond_1b

    .line 2400
    return v1

    .line 2403
    :cond_1b
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 2405
    .local v2, "efFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-eqz v2, :cond_4e

    .line 2406
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[getUsimEfType] efTag: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", type: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2407
    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2406
    const-string v3, "MtkUsimPhoneBookManager"

    invoke-static {v3, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2408
    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v1

    return v1

    .line 2410
    :cond_4e
    return v1

    .line 2393
    .end local v0    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v2    # "efFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_4f
    :goto_4f
    return v1
.end method

.method private blacklist loadAasFiles()Z
    .registers 5

    .line 2706
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2707
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    if-eqz v1, :cond_f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_6c

    .line 2708
    :cond_f
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsPbrPresent:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_21

    .line 2709
    const-string v1, "MtkUsimPhoneBookManager"

    const-string v3, "No PBR files"

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2710
    monitor-exit v0

    return v2

    .line 2713
    :cond_21
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->loadPBRFiles()V

    .line 2715
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v1, :cond_6f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_31

    goto :goto_6f

    .line 2719
    :cond_31
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 2721
    .local v1, "numRecs":I
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    if-nez v2, :cond_42

    .line 2722
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    .line 2725
    :cond_42
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 2726
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loadAasFiles read num:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2727
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readAasFileAndWaitOptmz()V

    .line 2729
    .end local v1    # "numRecs":I
    :cond_6c
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 2716
    :cond_6f
    :goto_6f
    monitor-exit v0

    return v2

    .line 2730
    :catchall_71
    move-exception v1

    monitor-exit v0
    :try_end_73
    .catchall {:try_start_3 .. :try_end_73} :catchall_71

    throw v1
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 2086
    sget-boolean v0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->DBG:Z

    if-eqz v0, :cond_28

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkUsimPhoneBookManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2087
    :cond_28
    return-void
.end method

.method private blacklist logi(Ljava/lang/String;)V
    .registers 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 2090
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "(slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkUsimPhoneBookManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2091
    return-void
.end method

.method private blacklist queryUpbCapablityAndWait()V
    .registers 5

    .line 1335
    const-string v0, "queryUpbCapablityAndWait begin"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1337
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1338
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9
    const/16 v2, 0x8

    if-ge v1, v2, :cond_15

    .line 1339
    :try_start_d
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v3, -0x1

    aput v3, v2, v1

    .line 1338
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 1342
    .end local v1    # "i":I
    :cond_15
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkIsPhbReady()Z

    move-result v1

    if-eqz v1, :cond_34

    .line 1343
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0x13

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->queryUPBCapability(Landroid/os/Message;)V
    :try_end_26
    .catchall {:try_start_d .. :try_end_26} :catchall_ba

    .line 1346
    :try_start_26
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_2b
    .catch Ljava/lang/InterruptedException; {:try_start_26 .. :try_end_2b} :catch_2c
    .catchall {:try_start_26 .. :try_end_2b} :catchall_ba

    .line 1349
    goto :goto_34

    .line 1347
    :catch_2c
    move-exception v1

    .line 1348
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_2d
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v3, "Interrupted Exception in queryUpbCapablityAndWait"

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1351
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :cond_34
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_ba

    .line 1353
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "queryUpbCapablityAndWait done:N_Anr :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",N_Email:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",N_Sne:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",N_Aas:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",L_Aas:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x4

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",N_Gas:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x5

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",L_Gas:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x6

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",N_Grp:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x7

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1357
    return-void

    .line 1351
    :catchall_ba
    move-exception v1

    :try_start_bb
    monitor-exit v0
    :try_end_bc
    .catchall {:try_start_bb .. :try_end_bc} :catchall_ba

    throw v1
.end method

.method private blacklist readAasFileAndWaitOptmz()V
    .registers 7

    .line 493
    const-string v0, "readAasFileAndWaitOptmz begin"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 495
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_77

    .line 496
    :cond_11
    const/4 v0, 0x0

    .line 498
    .local v0, "aasRecNum":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    if-gez v1, :cond_51

    .line 499
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v1, :cond_50

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_26

    goto :goto_50

    .line 504
    :cond_26
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v1, v1, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 505
    .local v1, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-nez v1, :cond_34

    return-void

    .line 507
    :cond_34
    const/16 v3, 0xc7

    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 508
    .local v3, "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-nez v3, :cond_3f

    return-void

    .line 510
    :cond_3f
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v4

    .line 511
    .local v4, "size":[I
    if-eqz v4, :cond_4f

    array-length v5, v4

    if-ne v5, v2, :cond_4f

    .line 512
    const/4 v2, 0x2

    aget v0, v4, v2

    .line 514
    .end local v1    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v3    # "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v4    # "size":[I
    :cond_4f
    goto :goto_55

    .line 500
    :cond_50
    :goto_50
    return-void

    .line 515
    :cond_51
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v0, v1, v2

    .line 518
    :goto_55
    const/4 v1, 0x5

    if-le v0, v1, :cond_59

    .line 519
    const/4 v0, 0x5

    .line 522
    :cond_59
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 523
    :try_start_5c
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0x1c

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v0, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->readUPBAasList(IILandroid/os/Message;)V
    :try_end_68
    .catchall {:try_start_5c .. :try_end_68} :catchall_7d

    .line 526
    :try_start_68
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_6d
    .catch Ljava/lang/InterruptedException; {:try_start_68 .. :try_end_6d} :catch_6e
    .catchall {:try_start_68 .. :try_end_6d} :catchall_7d

    .line 529
    goto :goto_76

    .line 527
    :catch_6e
    move-exception v2

    .line 528
    .local v2, "e":Ljava/lang/InterruptedException;
    :try_start_6f
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "Interrupted Exception in readAasFileAndWaitOptmz"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_76
    monitor-exit v1
    :try_end_77
    .catchall {:try_start_6f .. :try_end_77} :catchall_7d

    .line 532
    .end local v0    # "aasRecNum":I
    :cond_77
    const-string v0, "readAasFileAndWaitOptmz end"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 533
    return-void

    .line 530
    .restart local v0    # "aasRecNum":I
    :catchall_7d
    move-exception v2

    :try_start_7e
    monitor-exit v1
    :try_end_7f
    .catchall {:try_start_7e .. :try_end_7f} :catchall_7d

    throw v2
.end method

.method private blacklist readAdnFileAndWait(I)Z
    .registers 8
    .param p1, "recId"    # I

    .line 459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "readAdnFileAndWait begin: recId is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mIsReset:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsReset:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 461
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 463
    .local v0, "previousSize":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 464
    :try_start_2b
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    .line 465
    const/16 v4, 0x6f3a

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/uicc/AdnRecordCache;->extensionEfForEf(I)I

    move-result v3

    const/4 v5, 0x2

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    .line 464
    invoke-virtual {v2, v4, v3, v5}, Lcom/android/internal/telephony/uicc/AdnRecordCache;->requestLoadAllAdnLike(IILandroid/os/Message;)V
    :try_end_3d
    .catchall {:try_start_2b .. :try_end_3d} :catchall_93

    .line 468
    :try_start_3d
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_42
    .catch Ljava/lang/InterruptedException; {:try_start_3d .. :try_end_42} :catch_43
    .catchall {:try_start_3d .. :try_end_42} :catchall_93

    .line 471
    goto :goto_4b

    .line 469
    :catch_43
    move-exception v2

    .line 470
    .local v2, "e":Ljava/lang/InterruptedException;
    :try_start_44
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "Interrupted Exception in readAdnFileAndWait"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_4b
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_44 .. :try_end_4c} :catchall_93

    .line 478
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v1, :cond_69

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-le v1, p1, :cond_69

    .line 479
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v0

    iput v2, v1, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mMainFileRecordNum:I

    .line 482
    :cond_69
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "readAdnFileAndWait end: recId is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",mIsReset:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsReset:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 484
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsReset:Z

    if-nez v1, :cond_91

    .line 485
    const/4 v1, 0x1

    return v1

    .line 487
    :cond_91
    const/4 v1, 0x0

    return v1

    .line 472
    :catchall_93
    move-exception v2

    :try_start_94
    monitor-exit v1
    :try_end_95
    .catchall {:try_start_94 .. :try_end_95} :catchall_93

    throw v2
.end method

.method private blacklist readAnrFileAndWaitOptmz()V
    .registers 15

    .line 602
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v0, :cond_10e

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_10e

    .line 607
    :cond_e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v0, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 608
    .local v0, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-nez v0, :cond_1c

    return-void

    .line 610
    :cond_1c
    const/16 v2, 0xc4

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 611
    .local v2, "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-nez v2, :cond_27

    return-void

    .line 613
    :cond_27
    const/4 v3, 0x0

    .line 614
    .local v3, "totalReadingNum":I
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 615
    .local v4, "numAdnRecs":I
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 617
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_32
    const/4 v7, 0x1

    if-ge v6, v4, :cond_98

    .line 621
    :try_start_35
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_3d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_35 .. :try_end_3d} :catch_74
    .catchall {:try_start_35 .. :try_end_3d} :catchall_10b

    .line 626
    .local v8, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 628
    :try_start_3e
    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAlphaTag()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-gtz v9, :cond_52

    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getNumber()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_71

    .line 629
    :cond_52
    const/4 v9, 0x3

    new-array v9, v9, [I

    .line 630
    .local v9, "data":[I
    aput v1, v9, v1

    .line 631
    aput v6, v9, v7

    .line 632
    const/4 v10, 0x2

    aput v1, v9, v10

    .line 633
    const/4 v10, 0x0

    .line 635
    .local v10, "loadWhat":I
    const/16 v10, 0x17

    .line 636
    iget-object v11, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingAnrNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v11, v7}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    .line 637
    iget-object v11, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    add-int/lit8 v12, v6, 0x1

    invoke-virtual {p0, v10, v9}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v13

    invoke-virtual {v11, v12, v7, v13}, Lcom/mediatek/internal/telephony/MtkRIL;->readUPBAnrEntry(IILandroid/os/Message;)V

    .line 638
    add-int/lit8 v3, v3, 0x1

    .line 617
    .end local v8    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v9    # "data":[I
    .end local v10    # "loadWhat":I
    :cond_71
    add-int/lit8 v6, v6, 0x1

    goto :goto_32

    .line 622
    :catch_74
    move-exception v8

    .line 623
    .local v8, "e":Ljava/lang/IndexOutOfBoundsException;
    const-string v9, "MtkUsimPhoneBookManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "readAnrFileAndWaitOptmz: mPhoneBookRecords IndexOutOfBoundsnumAdnRecs is "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "index is "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    nop

    .line 642
    .end local v6    # "i":I
    .end local v8    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_98
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingAnrNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v6

    if-nez v6, :cond_a7

    .line 643
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 644
    monitor-exit v5

    return-void

    .line 646
    :cond_a7
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 649
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "readAnrFileAndWaitOptmz before mLock.wait "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " total:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V
    :try_end_d2
    .catchall {:try_start_3e .. :try_end_d2} :catchall_10b

    .line 653
    :try_start_d2
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->wait()V
    :try_end_d7
    .catch Ljava/lang/InterruptedException; {:try_start_d2 .. :try_end_d7} :catch_d8
    .catchall {:try_start_d2 .. :try_end_d7} :catchall_10b

    .line 656
    goto :goto_e0

    .line 654
    :catch_d8
    move-exception v6

    .line 655
    .local v6, "e":Ljava/lang/InterruptedException;
    :try_start_d9
    const-string v8, "MtkUsimPhoneBookManager"

    const-string v9, "Interrupted Exception in readAnrFileAndWaitOptmz"

    invoke-static {v8, v9}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 657
    .end local v6    # "e":Ljava/lang/InterruptedException;
    :goto_e0
    monitor-exit v5
    :try_end_e1
    .catchall {:try_start_d9 .. :try_end_e1} :catchall_10b

    .line 659
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "readAnrFileAndWaitOptmz after mLock.wait:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 661
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-ne v7, v5, :cond_10a

    .line 662
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 664
    :cond_10a
    return-void

    .line 657
    :catchall_10b
    move-exception v1

    :try_start_10c
    monitor-exit v5
    :try_end_10d
    .catchall {:try_start_10c .. :try_end_10d} :catchall_10b

    throw v1

    .line 603
    .end local v0    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v2    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v3    # "totalReadingNum":I
    .end local v4    # "numAdnRecs":I
    :cond_10e
    :goto_10e
    return-void
.end method

.method private blacklist readAnrRecordSize()V
    .registers 9

    .line 2635
    const-string v0, "readAnrRecordSize"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2637
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const-string v1, "MtkUsimPhoneBookManager"

    if-eqz v0, :cond_72

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_14

    goto :goto_72

    .line 2642
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v0, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 2644
    .local v0, "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-nez v0, :cond_27

    .line 2645
    const-string v2, "readAnrRecordSize: fileIds null "

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2646
    return-void

    .line 2649
    :cond_27
    const/16 v3, 0xc4

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 2651
    .local v3, "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-eqz v4, :cond_6a

    if-nez v3, :cond_38

    goto :goto_6a

    .line 2657
    :cond_38
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v4

    .line 2658
    .local v4, "efid":I
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v5

    .line 2660
    .local v5, "size":[I
    if-eqz v5, :cond_64

    array-length v6, v5

    const/4 v7, 0x3

    if-eq v6, v7, :cond_47

    goto :goto_64

    .line 2665
    :cond_47
    aget v1, v5, v2

    iput v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    .line 2666
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "readAnrRecordSize end size = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2667
    return-void

    .line 2661
    :cond_64
    :goto_64
    const-string v2, "readAnrRecordSize: read record size error."

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2662
    return-void

    .line 2652
    .end local v4    # "efid":I
    .end local v5    # "size":[I
    :cond_6a
    :goto_6a
    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    .line 2653
    const-string v2, "readAnrRecordSize: No anr tag in pbr file "

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2654
    return-void

    .line 2638
    .end local v0    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v3    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_72
    :goto_72
    const-string v0, "readAnrRecordSize: PBR null "

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2639
    return-void
.end method

.method private blacklist readEmailFileAndWaitOptmz()V
    .registers 15

    .line 537
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v0, :cond_10b

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_10b

    .line 542
    :cond_e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v0, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 544
    .local v0, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-nez v0, :cond_1c

    return-void

    .line 546
    :cond_1c
    const/16 v2, 0xca

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 547
    .local v2, "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-nez v2, :cond_27

    return-void

    .line 549
    :cond_27
    const/4 v3, 0x0

    .line 550
    .local v3, "totalReadingNum":I
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 551
    .local v4, "numAdnRecs":I
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 552
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_32
    const/4 v7, 0x1

    if-ge v6, v4, :cond_95

    .line 556
    :try_start_35
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_3d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_35 .. :try_end_3d} :catch_71
    .catchall {:try_start_35 .. :try_end_3d} :catchall_108

    .line 561
    .local v8, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 563
    :try_start_3e
    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAlphaTag()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-gtz v9, :cond_52

    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getNumber()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_6e

    .line 564
    :cond_52
    const/4 v9, 0x2

    new-array v9, v9, [I

    .line 565
    .local v9, "data":[I
    aput v1, v9, v1

    .line 566
    aput v6, v9, v7

    .line 567
    const/4 v10, 0x0

    .line 569
    .local v10, "loadWhat":I
    const/16 v10, 0x16

    .line 570
    iget-object v11, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingEmailNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 571
    iget-object v11, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    add-int/lit8 v12, v6, 0x1

    invoke-virtual {p0, v10, v9}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v13

    invoke-virtual {v11, v12, v7, v13}, Lcom/mediatek/internal/telephony/MtkRIL;->readUPBEmailEntry(IILandroid/os/Message;)V

    .line 572
    add-int/lit8 v3, v3, 0x1

    .line 552
    .end local v8    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v9    # "data":[I
    .end local v10    # "loadWhat":I
    :cond_6e
    add-int/lit8 v6, v6, 0x1

    goto :goto_32

    .line 557
    :catch_71
    move-exception v8

    .line 558
    .local v8, "e":Ljava/lang/IndexOutOfBoundsException;
    const-string v9, "MtkUsimPhoneBookManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "readEmailFileAndWaitOptmz: mPhoneBookRecords IndexOutOfBoundsnumAdnRecs is "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "index is "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    nop

    .line 576
    .end local v6    # "i":I
    .end local v8    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_95
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingEmailNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v6

    if-nez v6, :cond_a4

    .line 577
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 578
    monitor-exit v5

    return-void

    .line 580
    :cond_a4
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 583
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "readEmailFileAndWaitOptmz before mLock.wait "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " total:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V
    :try_end_cf
    .catchall {:try_start_3e .. :try_end_cf} :catchall_108

    .line 587
    :try_start_cf
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->wait()V
    :try_end_d4
    .catch Ljava/lang/InterruptedException; {:try_start_cf .. :try_end_d4} :catch_d5
    .catchall {:try_start_cf .. :try_end_d4} :catchall_108

    .line 590
    goto :goto_dd

    .line 588
    :catch_d5
    move-exception v6

    .line 589
    .local v6, "e":Ljava/lang/InterruptedException;
    :try_start_d6
    const-string v8, "MtkUsimPhoneBookManager"

    const-string v9, "Interrupted Exception in readEmailFileAndWaitOptmz"

    invoke-static {v8, v9}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    .end local v6    # "e":Ljava/lang/InterruptedException;
    :goto_dd
    monitor-exit v5
    :try_end_de
    .catchall {:try_start_d6 .. :try_end_de} :catchall_108

    .line 593
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "readEmailFileAndWaitOptmz after mLock.wait: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 595
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-ne v7, v5, :cond_107

    .line 596
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 598
    :cond_107
    return-void

    .line 591
    :catchall_108
    move-exception v1

    :try_start_109
    monitor-exit v5
    :try_end_10a
    .catchall {:try_start_109 .. :try_end_10a} :catchall_108

    throw v1

    .line 538
    .end local v0    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v2    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v3    # "totalReadingNum":I
    .end local v4    # "numAdnRecs":I
    :cond_10b
    :goto_10b
    return-void
.end method

.method private blacklist readEmailRecordSize()V
    .registers 9

    .line 2670
    const-string v0, "readEmailRecordSize"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2672
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const-string v1, "MtkUsimPhoneBookManager"

    if-eqz v0, :cond_83

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_14

    goto :goto_83

    .line 2677
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v0, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 2679
    .local v0, "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-nez v0, :cond_27

    .line 2680
    const-string v2, "readEmailRecordSize: fileId null"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2681
    return-void

    .line 2684
    :cond_27
    const/16 v3, 0xca

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 2686
    .local v3, "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-eqz v4, :cond_7b

    if-nez v3, :cond_38

    goto :goto_7b

    .line 2692
    :cond_38
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v4

    .line 2693
    .local v4, "efid":I
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v5

    .line 2695
    .local v5, "size":[I
    if-eqz v5, :cond_75

    array-length v6, v5

    const/4 v7, 0x3

    if-eq v6, v7, :cond_47

    goto :goto_75

    .line 2700
    :cond_47
    const/4 v1, 0x2

    aget v1, v5, v1

    iput v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailFileSize:I

    .line 2701
    aget v1, v5, v2

    iput v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    .line 2702
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "readEmailRecordSize Size:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailFileSize:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2703
    return-void

    .line 2696
    :cond_75
    :goto_75
    const-string v2, "readEmailRecordSize: read record size error."

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2697
    return-void

    .line 2687
    .end local v4    # "efid":I
    .end local v5    # "size":[I
    :cond_7b
    :goto_7b
    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    .line 2688
    const-string v2, "readEmailRecordSize: No email tag in pbr file "

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2689
    return-void

    .line 2673
    .end local v0    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v3    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_83
    :goto_83
    const-string v0, "readEmailRecordSize: PBR null"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2674
    return-void
.end method

.method private blacklist readExt1FileAndWait(I)V
    .registers 9
    .param p1, "recId"    # I

    .line 3729
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "readExt1FileAndWait "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3731
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v0, :cond_bb

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_bb

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2c

    goto/16 :goto_bb

    .line 3735
    :cond_2c
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v0, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 3737
    .local v0, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-eqz v0, :cond_b3

    const/16 v1, 0xc2

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_41

    goto :goto_b3

    .line 3742
    :cond_41
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    invoke-virtual {v1}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v1

    .line 3743
    .local v1, "efid":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "readExt1FileAndWait-get EXT1 EFID "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3745
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    if-eqz v2, :cond_84

    .line 3746
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge p1, v2, :cond_84

    .line 3747
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EXT1 has been loaded for Pbr number "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3748
    return-void

    .line 3752
    :cond_84
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    if-eqz v2, :cond_ab

    .line 3753
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 3754
    const/16 v3, 0x3e9

    :try_start_8d
    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    .line 3755
    .local v3, "msg":Landroid/os/Message;
    iput p1, v3, Landroid/os/Message;->arg1:I

    .line 3756
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {v4, v1, v3}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFLinearFixedAll(ILandroid/os/Message;)V
    :try_end_98
    .catchall {:try_start_8d .. :try_end_98} :catchall_a8

    .line 3758
    :try_start_98
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->wait()V
    :try_end_9d
    .catch Ljava/lang/InterruptedException; {:try_start_98 .. :try_end_9d} :catch_9e
    .catchall {:try_start_98 .. :try_end_9d} :catchall_a8

    .line 3761
    goto :goto_a6

    .line 3759
    :catch_9e
    move-exception v4

    .line 3760
    .local v4, "e":Ljava/lang/InterruptedException;
    :try_start_9f
    const-string v5, "MtkUsimPhoneBookManager"

    const-string v6, "Interrupted Exception in readExt1FileAndWait"

    invoke-static {v5, v6}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3762
    .end local v3    # "msg":Landroid/os/Message;
    .end local v4    # "e":Ljava/lang/InterruptedException;
    :goto_a6
    monitor-exit v2

    .line 3767
    return-void

    .line 3762
    :catchall_a8
    move-exception v3

    monitor-exit v2
    :try_end_aa
    .catchall {:try_start_9f .. :try_end_aa} :catchall_a8

    throw v3

    .line 3764
    :cond_ab
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v3, "readExt1FileAndWait-IccFileHandler is null"

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3765
    return-void

    .line 3738
    .end local v1    # "efid":I
    :cond_b3
    :goto_b3
    const-string v1, "MtkUsimPhoneBookManager"

    const-string v2, "readExt1FileAndWait-PBR have no Ext1 record"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3739
    return-void

    .line 3732
    .end local v0    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    :cond_bb
    :goto_bb
    return-void
.end method

.method private blacklist readGasListAndWait()V
    .registers 6

    .line 1360
    const-string v0, "readGasListAndWait begin"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1362
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1363
    :try_start_8
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x5

    aget v1, v1, v2

    if-gtz v1, :cond_16

    .line 1364
    const-string v1, "readGasListAndWait no need to read. return"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1365
    monitor-exit v0

    return-void

    .line 1368
    :cond_16
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v2, v3, v2

    const/4 v3, 0x6

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v1, v4, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->readUPBGasList(IILandroid/os/Message;)V
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_3a

    .line 1371
    :try_start_25
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_2a
    .catch Ljava/lang/InterruptedException; {:try_start_25 .. :try_end_2a} :catch_2b
    .catchall {:try_start_25 .. :try_end_2a} :catchall_3a

    .line 1374
    goto :goto_33

    .line 1372
    :catch_2b
    move-exception v1

    .line 1373
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_2c
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v3, "Interrupted Exception in readGasListAndWait"

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1375
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_3a

    .line 1376
    const-string v0, "readGasListAndWait end"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1377
    return-void

    .line 1375
    :catchall_3a
    move-exception v1

    :try_start_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_3a

    throw v1
.end method

.method private blacklist readGrpIdsAndWait()V
    .registers 13

    .line 394
    const-string v0, "readGrpIdsAndWait begin"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 396
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v0, :cond_111

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_13

    goto/16 :goto_111

    .line 401
    :cond_13
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v0, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 402
    .local v0, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-nez v0, :cond_21

    return-void

    .line 404
    :cond_21
    const/16 v2, 0xc6

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 405
    .local v2, "grpFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-nez v2, :cond_2c

    return-void

    .line 407
    :cond_2c
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 408
    const/4 v4, 0x0

    .line 409
    .local v4, "totalReadingNum":I
    :try_start_30
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5
    :try_end_36
    .catchall {:try_start_30 .. :try_end_36} :catchall_10e

    .line 410
    .local v5, "numAdnRecs":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_37
    const/4 v7, 0x1

    if-ge v6, v5, :cond_9b

    .line 414
    :try_start_3a
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_42
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3a .. :try_end_42} :catch_77
    .catchall {:try_start_3a .. :try_end_42} :catchall_10e

    .line 419
    .local v8, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 421
    :try_start_43
    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAlphaTag()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-gtz v9, :cond_57

    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getNumber()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_74

    .line 422
    :cond_57
    iget-object v9, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingGrpNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 423
    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getRecId()I

    move-result v9

    .line 424
    .local v9, "adnIndex":I
    const/4 v10, 0x2

    new-array v10, v10, [I

    .line 426
    .local v10, "data":[I
    aput v6, v10, v1

    .line 427
    aput v9, v10, v7

    .line 428
    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v11, 0x11

    invoke-virtual {p0, v11, v10}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v11

    invoke-virtual {v7, v9, v11}, Lcom/mediatek/internal/telephony/MtkRIL;->readUPBGrpEntry(ILandroid/os/Message;)V

    .line 429
    add-int/lit8 v4, v4, 0x1

    .line 410
    .end local v8    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v9    # "adnIndex":I
    .end local v10    # "data":[I
    :cond_74
    add-int/lit8 v6, v6, 0x1

    goto :goto_37

    .line 415
    :catch_77
    move-exception v8

    .line 416
    .local v8, "e":Ljava/lang/IndexOutOfBoundsException;
    const-string v9, "MtkUsimPhoneBookManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "readGrpIdsAndWait: mPhoneBookRecords IndexOutOfBoundsException numAdnRecs is "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "index is "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    nop

    .line 433
    .end local v6    # "i":I
    .end local v8    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_9b
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingGrpNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v6

    if-nez v6, :cond_aa

    .line 434
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 435
    monitor-exit v3

    return-void

    .line 437
    :cond_aa
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 440
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "readGrpIdsAndWait before mLock.wait "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " total:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V
    :try_end_d5
    .catchall {:try_start_43 .. :try_end_d5} :catchall_10e

    .line 444
    :try_start_d5
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->wait()V
    :try_end_da
    .catch Ljava/lang/InterruptedException; {:try_start_d5 .. :try_end_da} :catch_db
    .catchall {:try_start_d5 .. :try_end_da} :catchall_10e

    .line 447
    goto :goto_e3

    .line 445
    :catch_db
    move-exception v6

    .line 446
    .local v6, "e":Ljava/lang/InterruptedException;
    :try_start_dc
    const-string v8, "MtkUsimPhoneBookManager"

    const-string v9, "Interrupted Exception in readGrpIdsAndWait"

    invoke-static {v8, v9}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    .end local v4    # "totalReadingNum":I
    .end local v5    # "numAdnRecs":I
    .end local v6    # "e":Ljava/lang/InterruptedException;
    :goto_e3
    monitor-exit v3
    :try_end_e4
    .catchall {:try_start_dc .. :try_end_e4} :catchall_10e

    .line 450
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "readGrpIdsAndWait after mLock.wait after mLock.wait "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 452
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-ne v7, v3, :cond_10d

    .line 453
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 455
    :cond_10d
    return-void

    .line 448
    :catchall_10e
    move-exception v1

    :try_start_10f
    monitor-exit v3
    :try_end_110
    .catchall {:try_start_10f .. :try_end_110} :catchall_10e

    throw v1

    .line 397
    .end local v0    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v2    # "grpFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_111
    :goto_111
    return-void
.end method

.method private blacklist readSneFileAndWaitOptmz()V
    .registers 15

    .line 668
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v0, :cond_10b

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_10b

    .line 673
    :cond_e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v0, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 674
    .local v0, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-nez v0, :cond_1c

    return-void

    .line 676
    :cond_1c
    const/16 v2, 0xc3

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 677
    .local v2, "sneFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-nez v2, :cond_27

    return-void

    .line 679
    :cond_27
    const/4 v3, 0x0

    .line 680
    .local v3, "totalReadingNum":I
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 681
    .local v4, "numAdnRecs":I
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 682
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_32
    const/4 v7, 0x1

    if-ge v6, v4, :cond_95

    .line 686
    :try_start_35
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_3d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_35 .. :try_end_3d} :catch_71
    .catchall {:try_start_35 .. :try_end_3d} :catchall_108

    .line 691
    .local v8, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 693
    :try_start_3e
    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAlphaTag()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-gtz v9, :cond_52

    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getNumber()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_6e

    .line 694
    :cond_52
    const/4 v9, 0x2

    new-array v9, v9, [I

    .line 695
    .local v9, "data":[I
    aput v1, v9, v1

    .line 696
    aput v6, v9, v7

    .line 697
    const/4 v10, 0x0

    .line 699
    .local v10, "loadWhat":I
    const/16 v10, 0x18

    .line 700
    iget-object v11, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingSneNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 701
    iget-object v11, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    add-int/lit8 v12, v6, 0x1

    invoke-virtual {p0, v10, v9}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v13

    invoke-virtual {v11, v12, v7, v13}, Lcom/mediatek/internal/telephony/MtkRIL;->readUPBSneEntry(IILandroid/os/Message;)V

    .line 702
    add-int/lit8 v3, v3, 0x1

    .line 682
    .end local v8    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v9    # "data":[I
    .end local v10    # "loadWhat":I
    :cond_6e
    add-int/lit8 v6, v6, 0x1

    goto :goto_32

    .line 687
    :catch_71
    move-exception v8

    .line 688
    .local v8, "e":Ljava/lang/IndexOutOfBoundsException;
    const-string v9, "MtkUsimPhoneBookManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "readSneFileAndWaitOptmz: mPhoneBookRecords IndexOutOfBoundsnumAdnRecs is "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "index is "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    nop

    .line 706
    .end local v6    # "i":I
    .end local v8    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_95
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingSneNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v6

    if-nez v6, :cond_a4

    .line 707
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 708
    monitor-exit v5

    return-void

    .line 710
    :cond_a4
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 713
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "readSneFileAndWaitOptmz before mLock.wait "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " total:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V
    :try_end_cf
    .catchall {:try_start_3e .. :try_end_cf} :catchall_108

    .line 717
    :try_start_cf
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->wait()V
    :try_end_d4
    .catch Ljava/lang/InterruptedException; {:try_start_cf .. :try_end_d4} :catch_d5
    .catchall {:try_start_cf .. :try_end_d4} :catchall_108

    .line 720
    goto :goto_dd

    .line 718
    :catch_d5
    move-exception v6

    .line 719
    .local v6, "e":Ljava/lang/InterruptedException;
    :try_start_d6
    const-string v8, "MtkUsimPhoneBookManager"

    const-string v9, "Interrupted Exception in readSneFileAndWaitOptmz"

    invoke-static {v8, v9}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 721
    .end local v6    # "e":Ljava/lang/InterruptedException;
    :goto_dd
    monitor-exit v5
    :try_end_de
    .catchall {:try_start_d6 .. :try_end_de} :catchall_108

    .line 723
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "readSneFileAndWaitOptmz after mLock.wait: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 725
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-ne v7, v5, :cond_107

    .line 726
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 728
    :cond_107
    return-void

    .line 721
    :catchall_108
    move-exception v1

    :try_start_109
    monitor-exit v5
    :try_end_10a
    .catchall {:try_start_109 .. :try_end_10a} :catchall_108

    throw v1

    .line 669
    .end local v0    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v2    # "sneFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v3    # "totalReadingNum":I
    .end local v4    # "numAdnRecs":I
    :cond_10b
    :goto_10b
    return-void
.end method

.method private blacklist updatePhoneAdnRecordWithAnrByIndex(III[B)V
    .registers 12
    .param p1, "recId"    # I
    .param p2, "adnIndex"    # I
    .param p3, "anrIndex"    # I
    .param p4, "anrRecData"    # [B

    .line 1382
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatePhoneAdnRecordWithAnrByIndex the "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "th anr record is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1383
    invoke-static {p4}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1382
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1387
    const/4 v0, 0x1

    aget-byte v1, p4, v0

    .line 1388
    .local v1, "anrRecLength":I
    const/4 v2, 0x0

    aget-byte v2, p4, v2

    .line 1390
    .local v2, "anrAas":I
    if-lez v1, :cond_d0

    const/16 v3, 0xb

    if-gt v1, v3, :cond_d0

    .line 1391
    const/4 v3, 0x2

    aget-byte v0, p4, v0

    invoke-static {p4, v3, v0}, Lcom/mediatek/internal/telephony/MtkPhoneNumberUtils;->calledPartyBCDToString([BII)Ljava/lang/String;

    move-result-object v0

    .line 1396
    .local v0, "anr":Ljava/lang/String;
    if-eqz v0, :cond_d0

    const-string v3, ""

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d0

    .line 1397
    const/4 v3, 0x0

    .line 1399
    .local v3, "aas":Ljava/lang/String;
    if-lez v2, :cond_5f

    const/16 v4, 0xff

    if-eq v2, v4, :cond_5f

    .line 1400
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    if-eqz v4, :cond_5f

    .line 1401
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    .line 1403
    .local v4, "aasList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-eqz v4, :cond_5f

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-gt v2, v5, :cond_5f

    .line 1404
    add-int/lit8 v5, v2, -0x1

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v3, v5

    check-cast v3, Ljava/lang/String;

    .line 1408
    .end local v4    # "aasList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_5f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " updatePhoneAdnRecordWithAnrByIndex "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " th anr is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " the anrIndex is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1413
    :try_start_89
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_91
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_89 .. :try_end_91} :catch_a6

    .line 1419
    .local v4, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 1421
    invoke-virtual {v4, v0, p3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAnr(Ljava/lang/String;I)V

    .line 1422
    if-eqz v3, :cond_a0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_a0

    .line 1423
    invoke-virtual {v4, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAasIndex(I)V

    .line 1425
    :cond_a0
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v5, p2, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_d0

    .line 1414
    .end local v4    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catch_a6
    move-exception v4

    .line 1415
    .local v4, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updatePhoneAdnRecordWithAnrByIndex: mPhoneBookRecords IndexOutOfBoundsException mPhoneBookRecords.size() is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 1417
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "index is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1415
    const-string v6, "MtkUsimPhoneBookManager"

    invoke-static {v6, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1418
    return-void

    .line 1428
    .end local v0    # "anr":Ljava/lang/String;
    .end local v3    # "aas":Ljava/lang/String;
    .end local v4    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_d0
    :goto_d0
    return-void
.end method

.method private blacklist updatePhoneAdnRecordWithAnrByIndexOptmz(IIILcom/mediatek/internal/telephony/phb/PhbEntry;)V
    .registers 11
    .param p1, "recId"    # I
    .param p2, "adnIndex"    # I
    .param p3, "anrIndex"    # I
    .param p4, "anrData"    # Lcom/mediatek/internal/telephony/phb/PhbEntry;

    .line 755
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatePhoneAdnRecordWithAnrByIndexOptmz the "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " anr record:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 757
    if-eqz p4, :cond_f0

    iget-object v0, p4, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    if-eqz v0, :cond_f0

    iget-object v0, p4, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f0

    .line 760
    iget v0, p4, Lcom/mediatek/internal/telephony/phb/PhbEntry;->ton:I

    const/16 v2, 0x91

    if-ne v0, v2, :cond_3d

    .line 761
    iget-object v0, p4, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkPhoneNumberUtils;->prependPlusToNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "anr":Ljava/lang/String;
    goto :goto_3f

    .line 763
    .end local v0    # "anr":Ljava/lang/String;
    :cond_3d
    iget-object v0, p4, Lcom/mediatek/internal/telephony/phb/PhbEntry;->number:Ljava/lang/String;

    .line 767
    .restart local v0    # "anr":Ljava/lang/String;
    :goto_3f
    const/16 v2, 0x3f

    const/16 v3, 0x4e

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 769
    const/16 v2, 0x70

    const/16 v3, 0x2c

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 771
    const/16 v2, 0x77

    const/16 v3, 0x3b

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 773
    iget v2, p4, Lcom/mediatek/internal/telephony/phb/PhbEntry;->index:I

    .line 775
    .local v2, "anrAas":I
    if-eqz v0, :cond_f0

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f0

    .line 776
    const/4 v1, 0x0

    .line 777
    .local v1, "aas":Ljava/lang/String;
    if-lez v2, :cond_7f

    const/16 v3, 0xff

    if-eq v2, v3, :cond_7f

    .line 778
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    if-eqz v3, :cond_7f

    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-gt v2, v3, :cond_7f

    .line 779
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    add-int/lit8 v4, v2, -0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v1, v3

    check-cast v1, Ljava/lang/String;

    .line 782
    :cond_7f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " updatePhoneAdnRecordWithAnrByIndex "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " th anr is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " the anrIndex is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 788
    :try_start_a9
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_b1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_a9 .. :try_end_b1} :catch_c6

    .line 794
    .local v3, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 796
    invoke-virtual {v3, v0, p3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAnr(Ljava/lang/String;I)V

    .line 797
    if-eqz v1, :cond_c0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_c0

    .line 798
    invoke-virtual {v3, v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAasIndex(I)V

    .line 800
    :cond_c0
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v4, p2, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_f0

    .line 789
    .end local v3    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catch_c6
    move-exception v3

    .line 790
    .local v3, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updatePhoneAdnRecordWithAnrByIndex: mPhoneBookRecords IndexOutOfBoundsException size: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 791
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "index: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 790
    const-string v5, "MtkUsimPhoneBookManager"

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 793
    return-void

    .line 803
    .end local v0    # "anr":Ljava/lang/String;
    .end local v1    # "aas":Ljava/lang/String;
    .end local v2    # "anrAas":I
    .end local v3    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_f0
    :goto_f0
    return-void
.end method

.method private blacklist updatePhoneAdnRecordWithEmailByIndex(II[B)V
    .registers 10
    .param p1, "emailIndex"    # I
    .param p2, "adnIndex"    # I
    .param p3, "emailRecData"    # [B

    .line 2590
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatePhoneAdnRecordWithEmailByIndex emailIndex = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",adnIndex = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2593
    if-nez p3, :cond_23

    .line 2594
    return-void

    .line 2597
    :cond_23
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v0, :cond_dd

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_31

    goto/16 :goto_dd

    .line 2601
    :cond_31
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    .line 2602
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v0, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    const/16 v2, 0xca

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    invoke-virtual {v0}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v0

    const/16 v2, 0xa9

    if-ne v0, v2, :cond_4e

    const/4 v0, 0x1

    goto :goto_4f

    :cond_4e
    move v0, v1

    .line 2603
    .local v0, "emailType2":Z
    :goto_4f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updatePhoneAdnRecordWithEmailByIndex: Type2: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " emailData: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2604
    invoke-static {p3}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2603
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2605
    array-length v2, p3

    .line 2607
    .local v2, "length":I
    if-eqz v0, :cond_7d

    array-length v3, p3

    const/4 v4, 0x2

    if-lt v3, v4, :cond_7d

    .line 2608
    array-length v3, p3

    add-int/lit8 v2, v3, -0x2

    .line 2611
    :cond_7d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updatePhoneAdnRecordWithEmailByIndex length = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2613
    new-array v3, v2, [B

    .line 2615
    .local v3, "validEMailData":[B
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_96
    if-ge v4, v2, :cond_9e

    .line 2616
    const/4 v5, -0x1

    aput-byte v5, v3, v4

    .line 2615
    add-int/lit8 v4, v4, 0x1

    goto :goto_96

    .line 2619
    .end local v4    # "i":I
    :cond_9e
    invoke-static {p3, v1, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2622
    :try_start_a1
    invoke-static {v3, v1, v2}, Lcom/android/internal/telephony/uicc/IccUtils;->adnStringFieldToString([BII)Ljava/lang/String;

    move-result-object v1

    .line 2623
    .local v1, "email":Ljava/lang/String;
    if-eqz v1, :cond_be

    const-string v4, ""

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_be

    .line 2624
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 2625
    .local v4, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setEmails([Ljava/lang/String;)V
    :try_end_be
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_a1 .. :try_end_be} :catch_bf

    .line 2631
    .end local v1    # "email":Ljava/lang/String;
    .end local v4    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :cond_be
    goto :goto_dc

    .line 2629
    :catch_bf
    move-exception v1

    .line 2630
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[JE]updatePhoneAdnRecordWithEmailByIndex "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MtkUsimPhoneBookManager"

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2632
    .end local v1    # "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_dc
    return-void

    .line 2598
    .end local v0    # "emailType2":Z
    .end local v2    # "length":I
    .end local v3    # "validEMailData":[B
    :cond_dd
    :goto_dd
    return-void
.end method

.method private blacklist updatePhoneAdnRecordWithEmailByIndexOptmz(IILjava/lang/String;)V
    .registers 7
    .param p1, "emailIndex"    # I
    .param p2, "adnIndex"    # I
    .param p3, "email"    # Ljava/lang/String;

    .line 733
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatePhoneAdnRecordWithEmailByIndex emailIndex = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",adnIndex = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 736
    if-nez p3, :cond_23

    .line 737
    return-void

    .line 741
    :cond_23
    if-eqz p3, :cond_5b

    :try_start_25
    const-string v0, ""

    invoke-virtual {p3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5b

    .line 742
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 743
    .local v0, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setEmails([Ljava/lang/String;)V
    :try_end_3c
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_25 .. :try_end_3c} :catch_3d

    goto :goto_5b

    .line 747
    .end local v0    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catch_3d
    move-exception v0

    .line 748
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[JE]updatePhoneAdnRecordWithEmailByIndex "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/IndexOutOfBoundsException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkUsimPhoneBookManager"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5c

    .line 749
    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_5b
    :goto_5b
    nop

    .line 750
    :goto_5c
    return-void
.end method

.method private blacklist updatePhoneAdnRecordWithGrpByIndex(II[I)V
    .registers 9
    .param p1, "recIndex"    # I
    .param p2, "adnIndex"    # I
    .param p3, "grpIds"    # [I

    .line 2550
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatePhoneAdnRecordWithGrpByIndex the "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "th grp "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2552
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le p1, v0, :cond_25

    .line 2553
    return-void

    .line 2556
    :cond_25
    array-length v0, p3

    .line 2558
    .local v0, "grpSize":I
    if-lez v0, :cond_da

    .line 2562
    :try_start_28
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_30
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_28 .. :try_end_30} :catch_b0

    .line 2568
    .local v1, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 2570
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updatePhoneAdnRecordWithGrpByIndex the adnIndex is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; the original index is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2571
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getRecId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2570
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2572
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 2574
    .local v2, "grpIdsSb":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_5b
    add-int/lit8 v4, v0, -0x1

    if-ge v3, v4, :cond_6c

    .line 2575
    aget v4, p3, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2576
    const-string v4, ","

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2574
    add-int/lit8 v3, v3, 0x1

    goto :goto_5b

    .line 2579
    .end local v3    # "i":I
    :cond_6c
    add-int/lit8 v3, v0, -0x1

    aget v3, p3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2580
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setGrpIds(Ljava/lang/String;)V

    .line 2581
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updatePhoneAdnRecordWithGrpByIndex grpIds is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2582
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v3, p1, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 2583
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updatePhoneAdnRecordWithGrpByIndex the rec:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    goto :goto_da

    .line 2563
    .end local v1    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v2    # "grpIdsSb":Ljava/lang/StringBuilder;
    :catch_b0
    move-exception v1

    .line 2564
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updatePhoneAdnRecordWithGrpByIndex: mPhoneBookRecords IndexOutOfBoundsException mPhoneBookRecords.size() is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 2566
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "index is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2564
    const-string v3, "MtkUsimPhoneBookManager"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2567
    return-void

    .line 2585
    .end local v1    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_da
    :goto_da
    return-void
.end method

.method private blacklist updatePhoneAdnRecordWithSneByIndex(II[B)V
    .registers 8
    .param p1, "recNum"    # I
    .param p2, "adnIndex"    # I
    .param p3, "recData"    # [B

    .line 3163
    if-nez p3, :cond_3

    .line 3164
    return-void

    .line 3167
    :cond_3
    const/4 v0, 0x0

    array-length v1, p3

    invoke-static {p3, v0, v1}, Lcom/android/internal/telephony/uicc/IccUtils;->adnStringFieldToString([BII)Ljava/lang/String;

    move-result-object v0

    .line 3168
    .local v0, "sne":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updatePhoneAdnRecordWithSneByIndex index "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " recData file is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3170
    if-eqz v0, :cond_6a

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6a

    .line 3174
    :try_start_33
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_3b
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_33 .. :try_end_3b} :catch_40

    .line 3180
    .local v1, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 3181
    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setSne(Ljava/lang/String;)V

    goto :goto_6a

    .line 3175
    .end local v1    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catch_40
    move-exception v1

    .line 3176
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updatePhoneAdnRecordWithSneByIndex: mPhoneBookRecords IndexOutOfBoundsException mPhoneBookRecords.size() is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 3178
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "index is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3176
    const-string v3, "MtkUsimPhoneBookManager"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3179
    return-void

    .line 3183
    .end local v1    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_6a
    :goto_6a
    return-void
.end method

.method private blacklist updatePhoneAdnRecordWithSneByIndexOptmz(ILjava/lang/String;)V
    .registers 6
    .param p1, "adnIndex"    # I
    .param p2, "sne"    # Ljava/lang/String;

    .line 839
    if-nez p2, :cond_3

    .line 840
    return-void

    .line 843
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatePhoneAdnRecordWithSneByIndex index "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " recData file is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 845
    if-eqz p2, :cond_64

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_64

    .line 849
    :try_start_2d
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_35
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2d .. :try_end_35} :catch_3a

    .line 855
    .local v0, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 857
    invoke-virtual {v0, p2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setSne(Ljava/lang/String;)V

    goto :goto_64

    .line 850
    .end local v0    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catch_3a
    move-exception v0

    .line 851
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updatePhoneAdnRecordWithSneByIndex: mPhoneBookRecords IndexOutOfBoundsException size() is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 852
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "index is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 851
    const-string v2, "MtkUsimPhoneBookManager"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 854
    return-void

    .line 859
    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    :cond_64
    :goto_64
    return-void
.end method


# virtual methods
.method public blacklist addContactToGroup(II)Z
    .registers 16
    .param p1, "adnIndex"    # I
    .param p2, "grpIndex"    # I

    .line 1630
    const/4 v0, 0x0

    .line 1632
    .local v0, "ret":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addContactToGroup begin adnIndex is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to grp "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1634
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    const/4 v2, 0x0

    if-eqz v1, :cond_187

    if-lez p1, :cond_187

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-le p1, v1, :cond_32

    goto/16 :goto_187

    .line 1639
    :cond_32
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1643
    :try_start_35
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    add-int/lit8 v4, p1, -0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_3f
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_35 .. :try_end_3f} :catch_158
    .catchall {:try_start_35 .. :try_end_3f} :catchall_156

    .line 1649
    .local v3, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 1651
    if-eqz v3, :cond_134

    .line 1652
    :try_start_42
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " addContactToGroup the adn index is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getRecId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " old grpList is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1653
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getGrpIds()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1652
    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1654
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getGrpIds()Ljava/lang/String;

    move-result-object v4

    .line 1655
    .local v4, "grpList":Ljava/lang/String;
    const/4 v5, 0x0

    .line 1656
    .local v5, "bExist":Z
    const/4 v6, -0x1

    .line 1659
    .local v6, "nOrder":I
    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v8, 0x7

    aget v7, v7, v8

    .line 1660
    .local v7, "grpCount":I
    iget-object v9, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v9, v9, v8

    iget-object v10, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v11, 0x5

    aget v10, v10, v11

    if-le v9, v10, :cond_85

    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v8, v8, v11

    goto :goto_89

    :cond_85
    iget-object v9, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v8, v9, v8

    .line 1661
    .local v8, "grpMaxCount":I
    :goto_89
    new-array v9, v7, [I

    .line 1663
    .local v9, "grpIdArray":[I
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_8c
    if-ge v10, v7, :cond_93

    .line 1664
    aput v2, v9, v10

    .line 1663
    add-int/lit8 v10, v10, 0x1

    goto :goto_8c

    .line 1667
    .end local v10    # "i":I
    :cond_93
    if-eqz v4, :cond_ed

    .line 1668
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getGrpIds()Ljava/lang/String;

    move-result-object v2

    const-string v10, ","

    invoke-virtual {v2, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1669
    .local v2, "grpIds":[Ljava/lang/String;
    const/4 v10, 0x0

    .restart local v10    # "i":I
    :goto_a0
    if-ge v10, v8, :cond_ec

    .line 1670
    aget-object v11, v2, v10

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    aput v11, v9, v10

    .line 1671
    aget v11, v9, v10

    if-ne p2, v11, :cond_c6

    .line 1672
    const/4 v5, 0x1

    .line 1673
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " addContactToGroup the adn is already in the group. i is "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, v11}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1674
    goto :goto_ec

    .line 1677
    :cond_c6
    if-gez v6, :cond_e9

    aget v11, v9, v10

    if-eqz v11, :cond_d2

    aget v11, v9, v10

    const/16 v12, 0xff

    if-ne v11, v12, :cond_e9

    .line 1678
    :cond_d2
    move v6, v10

    .line 1679
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " addContactToGroup found an unsed position in the group list. i is "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, v11}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1669
    :cond_e9
    add-int/lit8 v10, v10, 0x1

    goto :goto_a0

    .line 1683
    .end local v2    # "grpIds":[Ljava/lang/String;
    .end local v10    # "i":I
    :cond_ec
    :goto_ec
    goto :goto_ee

    .line 1684
    :cond_ed
    const/4 v6, 0x0

    .line 1687
    :goto_ee
    if-nez v5, :cond_134

    if-ltz v6, :cond_134

    .line 1688
    aput p2, v9, v6

    .line 1689
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1690
    const/16 v10, 0xc

    invoke-virtual {p0, v10}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v10

    .line 1689
    invoke-virtual {v2, p1, v9, v10}, Lcom/mediatek/internal/telephony/MtkRIL;->writeUPBGrpEntry(I[ILandroid/os/Message;)V
    :try_end_ff
    .catchall {:try_start_42 .. :try_end_ff} :catchall_156

    .line 1693
    :try_start_ff
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_104
    .catch Ljava/lang/InterruptedException; {:try_start_ff .. :try_end_104} :catch_105
    .catchall {:try_start_ff .. :try_end_104} :catchall_156

    .line 1696
    goto :goto_10d

    .line 1694
    :catch_105
    move-exception v2

    .line 1695
    .local v2, "e":Ljava/lang/InterruptedException;
    :try_start_106
    const-string v10, "MtkUsimPhoneBookManager"

    const-string v11, "Interrupted Exception in addContactToGroup"

    invoke-static {v10, v11}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1698
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_10d
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    if-nez v2, :cond_134

    .line 1699
    const/4 v0, 0x1

    .line 1700
    add-int/lit8 v2, p1, -0x1

    invoke-direct {p0, v2, p1, v9}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updatePhoneAdnRecordWithGrpByIndex(II[I)V

    .line 1701
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " addContactToGroup the adn index is "

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1702
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getRecId()I

    move-result v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1701
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1703
    const/4 v2, -0x1

    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    .line 1707
    .end local v3    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v4    # "grpList":Ljava/lang/String;
    .end local v5    # "bExist":Z
    .end local v6    # "nOrder":I
    .end local v7    # "grpCount":I
    .end local v8    # "grpMaxCount":I
    .end local v9    # "grpIdArray":[I
    :cond_134
    monitor-exit v1
    :try_end_135
    .catchall {:try_start_106 .. :try_end_135} :catchall_156

    .line 1708
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addContactToGroup end adnIndex is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to grp "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1710
    return v0

    .line 1707
    :catchall_156
    move-exception v2

    goto :goto_185

    .line 1644
    :catch_158
    move-exception v3

    .line 1645
    .local v3, "e":Ljava/lang/IndexOutOfBoundsException;
    :try_start_159
    const-string v4, "MtkUsimPhoneBookManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "addContactToGroup: mPhoneBookRecords IndexOutOfBoundsException mPhoneBookRecords.size() is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 1647
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "index is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, p1, -0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1645
    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1648
    monitor-exit v1

    return v2

    .line 1707
    .end local v3    # "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_185
    monitor-exit v1
    :try_end_186
    .catchall {:try_start_159 .. :try_end_186} :catchall_156

    throw v2

    .line 1635
    :cond_187
    :goto_187
    const-string v1, "MtkUsimPhoneBookManager"

    const-string v3, "addContactToGroup no records or invalid index."

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1636
    return v2
.end method

.method public blacklist checkEmailCapacityFree(I[Ljava/lang/String;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;)Z
    .registers 10
    .param p1, "adnIndex"    # I
    .param p2, "emails"    # [Ljava/lang/String;
    .param p3, "oldAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 2235
    const/4 v0, 0x0

    .line 2237
    .local v0, "hasEmail":Z
    const/4 v1, 0x1

    if-eqz p2, :cond_a3

    .line 2238
    const/16 v2, 0xca

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimEfType(I)I

    move-result v2

    const/16 v3, 0xa8

    if-eq v2, v3, :cond_a3

    if-eqz p3, :cond_18

    .line 2239
    invoke-virtual {p3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getEmails()[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_18

    goto/16 :goto_a3

    .line 2247
    :cond_18
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_19
    array-length v3, p2

    if-ge v2, v3, :cond_30

    .line 2248
    aget-object v3, p2, v2

    if-eqz v3, :cond_2d

    aget-object v3, p2, v2

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2d

    .line 2249
    const/4 v0, 0x1

    .line 2250
    move v2, v0

    goto :goto_31

    .line 2247
    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    :cond_30
    move v2, v0

    .line 2254
    .end local v0    # "hasEmail":Z
    .local v2, "hasEmail":Z
    :goto_31
    if-nez v2, :cond_34

    .line 2255
    return v1

    .line 2258
    :cond_34
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 2259
    :try_start_37
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    if-eqz v0, :cond_41

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    array-length v0, v0

    const/4 v4, 0x3

    if-eq v0, v4, :cond_67

    .line 2260
    :cond_41
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 2261
    const/16 v4, 0x19

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 2260
    invoke-virtual {v0, v1, v1, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->queryUPBAvailable(IILandroid/os/Message;)V
    :try_end_4c
    .catchall {:try_start_37 .. :try_end_4c} :catchall_a0

    .line 2264
    :try_start_4c
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_51
    .catch Ljava/lang/InterruptedException; {:try_start_4c .. :try_end_51} :catch_52
    .catchall {:try_start_4c .. :try_end_51} :catchall_a0

    .line 2267
    goto :goto_5a

    .line 2265
    :catch_52
    move-exception v0

    .line 2266
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_53
    const-string v4, "MtkUsimPhoneBookManager"

    const-string v5, "Interrupted Exception in CheckEmailCapacityFree"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2269
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_5a
    iget v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbDone:I

    const/4 v4, -0x1

    if-ne v0, v4, :cond_61

    .line 2270
    monitor-exit v3

    return v1

    .line 2272
    :cond_61
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->countEmailFileSize()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailFileSize:I

    .line 2274
    :cond_67
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->countEmailCapacity(I)I

    move-result v0

    .line 2275
    .local v0, "used":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CheckEmailCapacityFree: mEmailFileSize: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailFileSize:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " used: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " adnIndex: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2278
    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailFileSize:I

    if-ge v0, v4, :cond_9d

    .line 2279
    monitor-exit v3

    return v1

    .line 2281
    :cond_9d
    monitor-exit v3

    const/4 v1, 0x0

    return v1

    .line 2283
    .end local v0    # "used":I
    :catchall_a0
    move-exception v0

    monitor-exit v3
    :try_end_a2
    .catchall {:try_start_53 .. :try_end_a2} :catchall_a0

    throw v0

    .line 2244
    .end local v2    # "hasEmail":Z
    .local v0, "hasEmail":Z
    :cond_a3
    :goto_a3
    return v1
.end method

.method public blacklist checkEmailLength([Ljava/lang/String;)Z
    .registers 12
    .param p1, "emails"    # [Ljava/lang/String;

    .line 2420
    const/4 v0, 0x1

    if-eqz p1, :cond_74

    const/4 v1, 0x0

    aget-object v2, p1, v1

    if-eqz v2, :cond_74

    .line 2422
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v2, :cond_73

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_15

    goto :goto_73

    .line 2426
    :cond_15
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v2, v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 2427
    .local v2, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-nez v2, :cond_22

    .line 2428
    return v0

    .line 2431
    :cond_22
    const/16 v3, 0xca

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 2432
    .local v3, "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-nez v3, :cond_2d

    .line 2433
    return v0

    .line 2436
    :cond_2d
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v4

    const/16 v5, 0xa9

    if-ne v4, v5, :cond_37

    move v4, v0

    goto :goto_38

    :cond_37
    move v4, v1

    .line 2437
    .local v4, "emailType2":Z
    :goto_38
    iget v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    const/4 v6, -0x1

    if-eq v5, v6, :cond_44

    if-eqz v4, :cond_44

    .line 2438
    iget v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    add-int/lit8 v5, v5, -0x2

    goto :goto_46

    :cond_44
    iget v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    .line 2439
    .local v5, "maxDataLength":I
    :goto_46
    aget-object v7, p1, v1

    invoke-static {v7}, Lcom/android/internal/telephony/GsmAlphabet;->stringToGsm8BitPacked(Ljava/lang/String;)[B

    move-result-object v7

    .line 2441
    .local v7, "eMailData":[B
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "checkEmailLength eMailData.length="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    array-length v9, v7

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", maxDataLength="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2444
    if-eq v5, v6, :cond_74

    array-length v6, v7

    if-le v6, v5, :cond_74

    .line 2445
    return v1

    .line 2423
    .end local v2    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v3    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v4    # "emailType2":Z
    .end local v5    # "maxDataLength":I
    .end local v7    # "eMailData":[B
    :cond_73
    :goto_73
    return v0

    .line 2448
    :cond_74
    return v0
.end method

.method public blacklist checkSneCapacityFree(ILjava/lang/String;Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;)Z
    .registers 10
    .param p1, "adnIndex"    # I
    .param p2, "sne"    # Ljava/lang/String;
    .param p3, "oldAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 2356
    const/4 v0, 0x0

    .line 2358
    .local v0, "oldSne":Ljava/lang/String;
    if-eqz p3, :cond_7

    .line 2359
    invoke-virtual {p3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getSne()Ljava/lang/String;

    move-result-object v0

    .line 2362
    :cond_7
    const/4 v1, 0x1

    if-eqz p2, :cond_59

    const-string v2, ""

    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_59

    .line 2363
    const/16 v2, 0xc3

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimEfType(I)I

    move-result v2

    const/16 v3, 0xa8

    if-eq v2, v3, :cond_59

    if-eqz v0, :cond_27

    const-string v2, ""

    .line 2364
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    goto :goto_59

    .line 2372
    :cond_27
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2373
    :try_start_2a
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSneInfo:[I

    if-nez v3, :cond_48

    .line 2374
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 2375
    const/16 v4, 0x1b

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 2374
    const/4 v5, 0x2

    invoke-virtual {v3, v5, v1, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->queryUPBAvailable(IILandroid/os/Message;)V
    :try_end_3a
    .catchall {:try_start_2a .. :try_end_3a} :catchall_56

    .line 2377
    :try_start_3a
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->wait()V
    :try_end_3f
    .catch Ljava/lang/InterruptedException; {:try_start_3a .. :try_end_3f} :catch_40
    .catchall {:try_start_3a .. :try_end_3f} :catchall_56

    .line 2380
    goto :goto_48

    .line 2378
    :catch_40
    move-exception v3

    .line 2379
    .local v3, "e":Ljava/lang/InterruptedException;
    :try_start_41
    const-string v4, "MtkUsimPhoneBookManager"

    const-string v5, "Interrupted Exception in checkSneCapacityFree"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2382
    .end local v3    # "e":Ljava/lang/InterruptedException;
    :cond_48
    :goto_48
    monitor-exit v2
    :try_end_49
    .catchall {:try_start_41 .. :try_end_49} :catchall_56

    .line 2384
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSneInfo:[I

    if-eqz v2, :cond_54

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSneInfo:[I

    aget v2, v2, v1

    if-lez v2, :cond_54

    .line 2385
    return v1

    .line 2387
    :cond_54
    const/4 v1, 0x0

    return v1

    .line 2382
    :catchall_56
    move-exception v1

    :try_start_57
    monitor-exit v2
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_56

    throw v1

    .line 2369
    :cond_59
    :goto_59
    return v1
.end method

.method public blacklist getAdnRecordsCapacityExt()[I
    .registers 12

    .line 3264
    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 3267
    .local v0, "capacity":[I
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAdnInfo:Z

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-nez v1, :cond_1a

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshEmailInfo:Z

    if-nez v1, :cond_1a

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAnrInfo:Z

    if-nez v1, :cond_1a

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    array-length v1, v1

    if-eq v1, v2, :cond_1f

    .line 3269
    :cond_1a
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getAdnStorageInfo()[I

    .line 3270
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAdnInfo:Z

    .line 3273
    :cond_1f
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    const/4 v4, 0x0

    if-eqz v1, :cond_155

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    array-length v1, v1

    if-eq v1, v2, :cond_2b

    goto/16 :goto_155

    .line 3276
    :cond_2b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    const/4 v5, 0x1

    aget v1, v1, v5

    aput v1, v0, v3

    .line 3277
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aget v1, v1, v3

    aput v1, v0, v5

    .line 3281
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshEmailInfo:Z

    const/4 v6, 0x3

    if-nez v1, :cond_46

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    if-eqz v1, :cond_46

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    array-length v1, v1

    if-eq v1, v6, :cond_65

    .line 3282
    :cond_46
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3283
    :try_start_49
    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 3284
    const/16 v8, 0x19

    invoke-virtual {p0, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v8

    .line 3283
    invoke-virtual {v7, v5, v5, v8}, Lcom/mediatek/internal/telephony/MtkRIL;->queryUPBAvailable(IILandroid/os/Message;)V
    :try_end_54
    .catchall {:try_start_49 .. :try_end_54} :catchall_152

    .line 3286
    :try_start_54
    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v7}, Ljava/lang/Object;->wait()V
    :try_end_59
    .catch Ljava/lang/InterruptedException; {:try_start_54 .. :try_end_59} :catch_5a
    .catchall {:try_start_54 .. :try_end_59} :catchall_152

    .line 3289
    goto :goto_62

    .line 3287
    :catch_5a
    move-exception v7

    .line 3288
    .local v7, "e":Ljava/lang/InterruptedException;
    :try_start_5b
    const-string v8, "MtkUsimPhoneBookManager"

    const-string v9, "Interrupted Exception in getAdnRecordsCapacityExt"

    invoke-static {v8, v9}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3290
    .end local v7    # "e":Ljava/lang/InterruptedException;
    :goto_62
    monitor-exit v1
    :try_end_63
    .catchall {:try_start_5b .. :try_end_63} :catchall_152

    .line 3291
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshEmailInfo:Z

    .line 3294
    :cond_65
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    if-eqz v1, :cond_151

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    array-length v1, v1

    if-eq v1, v6, :cond_70

    goto/16 :goto_151

    .line 3297
    :cond_70
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    aget v1, v1, v3

    const/4 v7, 0x2

    aput v1, v0, v7

    .line 3298
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    aget v1, v1, v3

    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    aget v8, v8, v5

    sub-int/2addr v1, v8

    aput v1, v0, v6

    .line 3302
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAnrInfo:Z

    if-nez v1, :cond_9d

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    if-eqz v1, :cond_9d

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_9d

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    .line 3303
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    array-length v1, v1

    if-eq v1, v6, :cond_bc

    .line 3304
    :cond_9d
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 3305
    :try_start_a0
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 3306
    const/16 v9, 0x1a

    invoke-virtual {p0, v9}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v9

    .line 3305
    invoke-virtual {v8, v3, v5, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->queryUPBAvailable(IILandroid/os/Message;)V
    :try_end_ab
    .catchall {:try_start_a0 .. :try_end_ab} :catchall_14e

    .line 3308
    :try_start_ab
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v8}, Ljava/lang/Object;->wait()V
    :try_end_b0
    .catch Ljava/lang/InterruptedException; {:try_start_ab .. :try_end_b0} :catch_b1
    .catchall {:try_start_ab .. :try_end_b0} :catchall_14e

    .line 3311
    goto :goto_b9

    .line 3309
    :catch_b1
    move-exception v8

    .line 3310
    .local v8, "e":Ljava/lang/InterruptedException;
    :try_start_b2
    const-string v9, "MtkUsimPhoneBookManager"

    const-string v10, "Interrupted Exception in getAdnRecordsCapacityExt"

    invoke-static {v9, v10}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3312
    .end local v8    # "e":Ljava/lang/InterruptedException;
    :goto_b9
    monitor-exit v1
    :try_end_ba
    .catchall {:try_start_b2 .. :try_end_ba} :catchall_14e

    .line 3313
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAnrInfo:Z

    .line 3316
    :cond_bc
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    if-eqz v1, :cond_14d

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_14d

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    array-length v1, v1

    if-eq v1, v6, :cond_d4

    goto :goto_14d

    .line 3319
    :cond_d4
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    aget v1, v1, v3

    aput v1, v0, v2

    .line 3320
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    aget v1, v1, v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    aget v4, v4, v5

    sub-int/2addr v1, v4

    const/4 v4, 0x5

    aput v1, v0, v4

    .line 3323
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getAdnRecordsCapacityExt: max adn="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, v0, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", used adn="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, v0, v5

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", max email="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, v0, v7

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", used email="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, v0, v6

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", max anr="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v2, v0, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", used anr="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v2, v0, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3328
    return-object v0

    .line 3317
    :cond_14d
    :goto_14d
    return-object v4

    .line 3312
    :catchall_14e
    move-exception v2

    :try_start_14f
    monitor-exit v1
    :try_end_150
    .catchall {:try_start_14f .. :try_end_150} :catchall_14e

    throw v2

    .line 3295
    :cond_151
    :goto_151
    return-object v4

    .line 3290
    :catchall_152
    move-exception v2

    :try_start_153
    monitor-exit v1
    :try_end_154
    .catchall {:try_start_153 .. :try_end_154} :catchall_152

    throw v2

    .line 3274
    :cond_155
    :goto_155
    return-object v4
.end method

.method public blacklist getAnrCount()I
    .registers 6

    .line 3048
    const-string v0, "getAnrCount begin"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3050
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3051
    :try_start_8
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    if-gez v1, :cond_2e

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkIsPhbReady()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 3052
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0x13

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->queryUPBCapability(Landroid/os/Message;)V
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_70

    .line 3054
    :try_start_20
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_25
    .catch Ljava/lang/InterruptedException; {:try_start_20 .. :try_end_25} :catch_26
    .catchall {:try_start_20 .. :try_end_25} :catchall_70

    .line 3057
    goto :goto_2e

    .line 3055
    :catch_26
    move-exception v1

    .line 3056
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_27
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "Interrupted Exception in getAnrCount"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3059
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :cond_2e
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_70

    .line 3061
    iget v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    if-gtz v0, :cond_4e

    .line 3062
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getAnrCount end mAnrRecordSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3063
    iget v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    return v0

    .line 3065
    :cond_4e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getAnrCount done: N_ANR is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3068
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v0, v0, v2

    if-lez v0, :cond_6f

    const/4 v2, 0x1

    :cond_6f
    return v2

    .line 3059
    :catchall_70
    move-exception v1

    :try_start_71
    monitor-exit v0
    :try_end_72
    .catchall {:try_start_71 .. :try_end_72} :catchall_70

    throw v1
.end method

.method public blacklist getEmailCount()I
    .registers 6

    .line 3072
    const-string v0, "getEmailCount begin"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3074
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3075
    :try_start_8
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    if-gez v1, :cond_2e

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkIsPhbReady()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 3076
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0x13

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->queryUPBCapability(Landroid/os/Message;)V
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_71

    .line 3079
    :try_start_20
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_25
    .catch Ljava/lang/InterruptedException; {:try_start_20 .. :try_end_25} :catch_26
    .catchall {:try_start_20 .. :try_end_25} :catchall_71

    .line 3082
    goto :goto_2e

    .line 3080
    :catch_26
    move-exception v1

    .line 3081
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_27
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "Interrupted Exception in getEmailCount"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3084
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :cond_2e
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_71

    .line 3086
    iget v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    if-gtz v0, :cond_4e

    .line 3087
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getEmailCount end mEmailRecordSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3088
    iget v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    return v0

    .line 3091
    :cond_4e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getEmailCount done: N_EMAIL is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3093
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v0, v0, v2

    if-lez v0, :cond_6f

    goto :goto_70

    :cond_6f
    const/4 v2, 0x0

    :goto_70
    return v2

    .line 3084
    :catchall_71
    move-exception v1

    :try_start_72
    monitor-exit v0
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_71

    throw v1
.end method

.method public blacklist getPhonebookMemStorageExt()[Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;
    .registers 24

    .line 3353
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCurrentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v0

    sget-object v2, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;->APPTYPE_USIM:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    const/4 v4, 0x0

    if-ne v0, v2, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    move v0, v4

    :goto_10
    move v2, v0

    .line 3355
    .local v2, "is3G":Z
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getPhonebookMemStorageExt isUsim "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3357
    if-nez v2, :cond_2e

    .line 3358
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getPhonebookMemStorageExt2G()[Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;

    move-result-object v0

    return-object v0

    .line 3361
    :cond_2e
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v0, :cond_3a

    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_3d

    .line 3362
    :cond_3a
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->loadPBRFiles()V

    .line 3365
    :cond_3d
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v0, :cond_4fc

    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_4d

    move/from16 v19, v2

    goto/16 :goto_4fe

    .line 3369
    :cond_4d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getPhonebookMemStorageExt slice "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3370
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v5, v0, [Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;

    .line 3372
    .local v5, "response":[Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_72
    iget-object v6, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v0, v6, :cond_84

    .line 3373
    new-instance v6, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;

    invoke-direct {v6}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;-><init>()V

    aput-object v6, v5, v0

    .line 3372
    add-int/lit8 v0, v0, 0x1

    goto :goto_72

    .line 3376
    .end local v0    # "i":I
    :cond_84
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_94

    .line 3377
    const-string v0, "MtkUsimPhoneBookManager"

    const-string v3, "mPhoneBookRecords has not been loaded."

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3378
    return-object v5

    .line 3381
    :cond_94
    const/4 v0, 0x0

    .line 3382
    .local v0, "size":[I
    const/4 v6, 0x0

    .line 3383
    .local v6, "used":I
    const/4 v7, 0x0

    .line 3385
    .local v7, "currentTotal":I
    const/4 v8, 0x0

    .local v8, "pbrIndex":I
    :goto_98
    iget-object v9, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v8, v9, :cond_4cb

    .line 3386
    iget-object v9, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v9, v9, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 3387
    .local v9, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    iget-object v10, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    .line 3388
    .local v10, "numAdnRecs":I
    iget v11, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    mul-int/2addr v11, v8

    .line 3389
    .local v11, "nOffset":I
    iget v12, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    add-int/2addr v12, v11

    .line 3390
    .local v12, "nMax":I
    if-ge v10, v12, :cond_ba

    move v13, v10

    goto :goto_bb

    :cond_ba
    move v13, v12

    :goto_bb
    move v12, v13

    .line 3393
    const/16 v13, 0xc0

    invoke-virtual {v9, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 3395
    .local v13, "adnFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    const/4 v14, 0x2

    if-eqz v13, :cond_1a0

    .line 3396
    invoke-virtual {v13}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v15

    invoke-virtual {v1, v15}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v15

    .line 3397
    .end local v0    # "size":[I
    .local v15, "size":[I
    if-eqz v15, :cond_ea

    .line 3398
    aget-object v0, v5, v8

    aget v3, v15, v4

    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAdnLength(I)V

    .line 3399
    if-lez v7, :cond_e3

    .line 3400
    aget-object v0, v5, v8

    aget v3, v15, v14

    add-int/2addr v3, v7

    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAdnTotal(I)V

    goto :goto_ea

    .line 3402
    :cond_e3
    aget-object v0, v5, v8

    aget v3, v15, v14

    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAdnTotal(I)V

    .line 3406
    :cond_ea
    :goto_ea
    aget-object v0, v5, v8

    invoke-virtual {v13}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAdnType(I)V

    .line 3407
    aget-object v0, v5, v8

    add-int/lit8 v3, v8, 0x1

    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setSliceIndex(I)V

    .line 3409
    const/4 v0, 0x0

    .line 3411
    .end local v6    # "used":I
    .local v0, "used":I
    const/4 v3, 0x0

    .line 3413
    .local v3, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    move v6, v11

    move v14, v0

    .end local v0    # "used":I
    .local v6, "j":I
    .local v14, "used":I
    :goto_fe
    if-ge v6, v12, :cond_180

    .line 3415
    :try_start_100
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_108
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_100 .. :try_end_108} :catch_10c

    move-object v3, v0

    .line 3420
    move/from16 v19, v2

    goto :goto_139

    .line 3416
    :catch_10c
    move-exception v0

    .line 3417
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    const-string v4, "MtkUsimPhoneBookManager"

    move-object/from16 v18, v0

    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    .local v18, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v19, v2

    .end local v2    # "is3G":Z
    .local v19, "is3G":Z
    const-string v2, "getPhonebookMemStorageExt: mPhoneBookRecords IndexOutOfBoundsException mPhoneBookRecords.size() is "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 3419
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "index is "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3417
    invoke-static {v4, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3421
    .end local v18    # "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_139
    if-eqz v3, :cond_179

    .line 3422
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAlphaTag()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14b

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAlphaTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_15b

    .line 3423
    :cond_14b
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getNumber()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_179

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getNumber()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_179

    .line 3424
    :cond_15b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Adn: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3425
    add-int/lit8 v14, v14, 0x1

    .line 3426
    const/4 v0, 0x0

    move-object v3, v0

    .line 3413
    :cond_179
    add-int/lit8 v6, v6, 0x1

    move/from16 v2, v19

    const/4 v4, 0x0

    goto/16 :goto_fe

    .end local v19    # "is3G":Z
    .restart local v2    # "is3G":Z
    :cond_180
    move/from16 v19, v2

    .line 3429
    .end local v2    # "is3G":Z
    .end local v6    # "j":I
    .restart local v19    # "is3G":Z
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adn used "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3430
    aget-object v0, v5, v8

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAdnUsed(I)V

    move v6, v14

    move-object v0, v15

    goto :goto_1a2

    .line 3395
    .end local v3    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v14    # "used":I
    .end local v15    # "size":[I
    .end local v19    # "is3G":Z
    .local v0, "size":[I
    .restart local v2    # "is3G":Z
    .local v6, "used":I
    :cond_1a0
    move/from16 v19, v2

    .line 3434
    .end local v2    # "is3G":Z
    .restart local v19    # "is3G":Z
    :goto_1a2
    const/16 v2, 0xc4

    invoke-virtual {v9, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 3436
    .local v2, "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-eqz v2, :cond_26d

    .line 3437
    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v3

    .line 3438
    .end local v0    # "size":[I
    .local v3, "size":[I
    if-eqz v3, :cond_1c6

    .line 3439
    aget-object v0, v5, v8

    const/4 v4, 0x0

    aget v14, v3, v4

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAnrLength(I)V

    .line 3440
    aget-object v0, v5, v8

    const/4 v4, 0x2

    aget v14, v3, v4

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAnrTotal(I)V

    .line 3442
    :cond_1c6
    aget-object v0, v5, v8

    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAnrType(I)V

    .line 3443
    const/4 v0, 0x0

    .line 3445
    .end local v6    # "used":I
    .local v0, "used":I
    const/4 v4, 0x0

    .line 3446
    .local v4, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    const/4 v6, 0x0

    .line 3448
    .local v6, "anrStr":Ljava/lang/String;
    move v14, v11

    move v15, v14

    move-object v14, v6

    move v6, v0

    .end local v0    # "used":I
    .local v6, "used":I
    .local v14, "anrStr":Ljava/lang/String;
    .local v15, "i":I
    :goto_1d6
    if-ge v15, v12, :cond_24b

    .line 3450
    :try_start_1d8
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_1e0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1d8 .. :try_end_1e0} :catch_1e6

    .line 3455
    .end local v4    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .local v0, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    move-object v4, v0

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    goto :goto_215

    .line 3451
    .end local v0    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v4    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catch_1e6
    move-exception v0

    .line 3452
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    move-object/from16 v18, v0

    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    .restart local v18    # "e":Ljava/lang/IndexOutOfBoundsException;
    const-string v0, "MtkUsimPhoneBookManager"

    move-object/from16 v20, v2

    .end local v2    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .local v20, "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v3

    .end local v3    # "size":[I
    .local v21, "size":[I
    const-string v3, "getPhonebookMemStorageExt: mPhoneBookRecords IndexOutOfBoundsException mPhoneBookRecords.size() is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 3454
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "index is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3452
    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3457
    .end local v18    # "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_215
    if-nez v4, :cond_21d

    .line 3458
    const-string v0, "null anr rec "

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3459
    goto :goto_244

    .line 3462
    :cond_21d
    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAdditionalNumber()Ljava/lang/String;

    move-result-object v0

    .line 3464
    .end local v14    # "anrStr":Ljava/lang/String;
    .local v0, "anrStr":Ljava/lang/String;
    if-eqz v0, :cond_243

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_243

    .line 3465
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "anrStr: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3466
    add-int/lit8 v6, v6, 0x1

    move-object v14, v0

    goto :goto_244

    .line 3448
    :cond_243
    move-object v14, v0

    .end local v0    # "anrStr":Ljava/lang/String;
    .restart local v14    # "anrStr":Ljava/lang/String;
    :goto_244
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    goto :goto_1d6

    .end local v20    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v21    # "size":[I
    .restart local v2    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v3    # "size":[I
    :cond_24b
    move-object/from16 v20, v2

    move-object/from16 v21, v3

    .line 3469
    .end local v2    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v3    # "size":[I
    .end local v15    # "i":I
    .restart local v20    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v21    # "size":[I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "anr used: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3470
    aget-object v0, v5, v8

    invoke-virtual {v0, v6}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAnrUsed(I)V

    move-object/from16 v0, v21

    goto :goto_26f

    .line 3436
    .end local v4    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v14    # "anrStr":Ljava/lang/String;
    .end local v20    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v21    # "size":[I
    .local v0, "size":[I
    .restart local v2    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_26d
    move-object/from16 v20, v2

    .line 3474
    .end local v2    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v20    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :goto_26f
    const/16 v2, 0xca

    invoke-virtual {v9, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 3476
    .local v2, "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-eqz v2, :cond_342

    .line 3477
    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v3

    .line 3478
    .end local v0    # "size":[I
    .restart local v3    # "size":[I
    if-eqz v3, :cond_293

    .line 3479
    aget-object v0, v5, v8

    const/4 v4, 0x0

    aget v14, v3, v4

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setEmailLength(I)V

    .line 3480
    aget-object v0, v5, v8

    const/4 v4, 0x2

    aget v14, v3, v4

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setEmailTotal(I)V

    .line 3483
    :cond_293
    aget-object v0, v5, v8

    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setEmailType(I)V

    .line 3484
    const/4 v0, 0x0

    .line 3485
    .end local v6    # "used":I
    .local v0, "used":I
    const/4 v4, 0x0

    .line 3486
    .restart local v4    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    const/4 v6, 0x0

    .line 3488
    .local v6, "emails":[Ljava/lang/String;
    move v14, v11

    move v15, v14

    move-object v14, v6

    move v6, v0

    .end local v0    # "used":I
    .local v6, "used":I
    .local v14, "emails":[Ljava/lang/String;
    .restart local v15    # "i":I
    :goto_2a3
    if-ge v15, v12, :cond_320

    .line 3490
    :try_start_2a5
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_2ad
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2a5 .. :try_end_2ad} :catch_2b3

    .line 3495
    .end local v4    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .local v0, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    move-object v4, v0

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    goto :goto_2e2

    .line 3491
    .end local v0    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .restart local v4    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catch_2b3
    move-exception v0

    .line 3492
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    move-object/from16 v18, v0

    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    .restart local v18    # "e":Ljava/lang/IndexOutOfBoundsException;
    const-string v0, "MtkUsimPhoneBookManager"

    move-object/from16 v21, v2

    .end local v2    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .local v21, "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v3

    .end local v3    # "size":[I
    .local v22, "size":[I
    const-string v3, "getPhonebookMemStorageExt: mPhoneBookRecords IndexOutOfBoundsException mPhoneBookRecords.size() is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 3494
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "index is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3492
    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3497
    .end local v18    # "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_2e2
    if-nez v4, :cond_2ea

    .line 3498
    const-string v0, "null email rec "

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3499
    goto :goto_319

    .line 3502
    :cond_2ea
    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getEmails()[Ljava/lang/String;

    move-result-object v0

    .line 3504
    .end local v14    # "emails":[Ljava/lang/String;
    .local v0, "emails":[Ljava/lang/String;
    if-eqz v0, :cond_318

    array-length v2, v0

    if-lez v2, :cond_318

    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_318

    .line 3505
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "email: "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v14, v0, v2

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3506
    add-int/lit8 v6, v6, 0x1

    move-object v14, v0

    goto :goto_319

    .line 3488
    :cond_318
    move-object v14, v0

    .end local v0    # "emails":[Ljava/lang/String;
    .restart local v14    # "emails":[Ljava/lang/String;
    :goto_319
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v2, v21

    move-object/from16 v3, v22

    goto :goto_2a3

    .end local v21    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v22    # "size":[I
    .restart local v2    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v3    # "size":[I
    :cond_320
    move-object/from16 v21, v2

    move-object/from16 v22, v3

    .line 3509
    .end local v2    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v3    # "size":[I
    .end local v15    # "i":I
    .restart local v21    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v22    # "size":[I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "email used: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3510
    aget-object v0, v5, v8

    invoke-virtual {v0, v6}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setEmailUsed(I)V

    move-object/from16 v0, v22

    goto :goto_344

    .line 3476
    .end local v4    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v14    # "emails":[Ljava/lang/String;
    .end local v21    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v22    # "size":[I
    .local v0, "size":[I
    .restart local v2    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_342
    move-object/from16 v21, v2

    .line 3514
    .end local v2    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v21    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :goto_344
    const/16 v2, 0xc2

    invoke-virtual {v9, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 3516
    .local v2, "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-eqz v2, :cond_3fe

    .line 3517
    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v3

    .line 3518
    .end local v0    # "size":[I
    .restart local v3    # "size":[I
    if-eqz v3, :cond_368

    .line 3519
    aget-object v0, v5, v8

    const/4 v4, 0x0

    aget v14, v3, v4

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setExt1Length(I)V

    .line 3520
    aget-object v0, v5, v8

    const/4 v4, 0x2

    aget v14, v3, v4

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setExt1Total(I)V

    .line 3523
    :cond_368
    aget-object v0, v5, v8

    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setExt1Type(I)V

    .line 3524
    iget-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 3525
    :try_start_374
    invoke-direct {v1, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readExt1FileAndWait(I)V

    .line 3526
    monitor-exit v4
    :try_end_378
    .catchall {:try_start_374 .. :try_end_378} :catchall_3f5

    .line 3528
    const/4 v0, 0x0

    .line 3530
    .end local v6    # "used":I
    .local v0, "used":I
    iget-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    if-eqz v4, :cond_3e8

    iget-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v8, v4, :cond_3e8

    .line 3531
    iget-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    .line 3532
    .local v4, "ext1":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[B>;"
    if-eqz v4, :cond_3e3

    .line 3533
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 3534
    .local v6, "len":I
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_394
    if-ge v14, v6, :cond_3de

    .line 3535
    invoke-virtual {v4, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [B

    .line 3536
    .local v15, "arr":[B
    move-object/from16 v18, v2

    .end local v2    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .local v18, "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v3

    .end local v3    # "size":[I
    .restart local v22    # "size":[I
    const-string v3, "ext1["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v15}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3537
    if-eqz v15, :cond_3d7

    array-length v2, v15

    if-lez v2, :cond_3d7

    .line 3538
    const/4 v2, 0x0

    aget-byte v3, v15, v2

    const/4 v2, 0x1

    if-eq v3, v2, :cond_3d5

    const/4 v3, 0x0

    aget-byte v2, v15, v3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3d7

    .line 3539
    :cond_3d5
    add-int/lit8 v0, v0, 0x1

    .line 3534
    .end local v15    # "arr":[B
    :cond_3d7
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, v18

    move-object/from16 v3, v22

    goto :goto_394

    .end local v18    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v22    # "size":[I
    .restart local v2    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v3    # "size":[I
    :cond_3de
    move-object/from16 v18, v2

    move-object/from16 v22, v3

    .end local v2    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v3    # "size":[I
    .restart local v18    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v22    # "size":[I
    goto :goto_3ec

    .line 3532
    .end local v6    # "len":I
    .end local v14    # "i":I
    .end local v18    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v22    # "size":[I
    .restart local v2    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v3    # "size":[I
    :cond_3e3
    move-object/from16 v18, v2

    move-object/from16 v22, v3

    .end local v2    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v3    # "size":[I
    .restart local v18    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v22    # "size":[I
    goto :goto_3ec

    .line 3530
    .end local v4    # "ext1":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[B>;"
    .end local v18    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v22    # "size":[I
    .restart local v2    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v3    # "size":[I
    :cond_3e8
    move-object/from16 v18, v2

    move-object/from16 v22, v3

    .line 3545
    .end local v2    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v3    # "size":[I
    .restart local v18    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v22    # "size":[I
    :goto_3ec
    aget-object v2, v5, v8

    invoke-virtual {v2, v0}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setExt1Used(I)V

    move v6, v0

    move-object/from16 v0, v22

    goto :goto_400

    .line 3526
    .end local v0    # "used":I
    .end local v18    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v22    # "size":[I
    .restart local v2    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v3    # "size":[I
    .local v6, "used":I
    :catchall_3f5
    move-exception v0

    move-object/from16 v18, v2

    move-object/from16 v22, v3

    .end local v2    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v3    # "size":[I
    .restart local v18    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v22    # "size":[I
    :goto_3fa
    :try_start_3fa
    monitor-exit v4
    :try_end_3fb
    .catchall {:try_start_3fa .. :try_end_3fb} :catchall_3fc

    throw v0

    :catchall_3fc
    move-exception v0

    goto :goto_3fa

    .line 3516
    .end local v18    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v22    # "size":[I
    .local v0, "size":[I
    .restart local v2    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_3fe
    move-object/from16 v18, v2

    .line 3549
    .end local v2    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v18    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :goto_400
    const/16 v2, 0xc8

    invoke-virtual {v9, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 3550
    .local v2, "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-eqz v2, :cond_42d

    .line 3551
    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v0

    .line 3552
    if-eqz v0, :cond_424

    .line 3553
    aget-object v3, v5, v8

    const/4 v4, 0x0

    aget v14, v0, v4

    invoke-virtual {v3, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setGasLength(I)V

    .line 3554
    aget-object v3, v5, v8

    const/4 v4, 0x2

    aget v14, v0, v4

    invoke-virtual {v3, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setGasTotal(I)V

    .line 3556
    :cond_424
    aget-object v3, v5, v8

    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setGasType(I)V

    .line 3560
    :cond_42d
    const/16 v3, 0xc7

    invoke-virtual {v9, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 3561
    .local v3, "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-eqz v3, :cond_45a

    .line 3562
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v0

    .line 3563
    if-eqz v0, :cond_451

    .line 3564
    aget-object v4, v5, v8

    const/4 v14, 0x0

    aget v15, v0, v14

    invoke-virtual {v4, v15}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAasLength(I)V

    .line 3565
    aget-object v4, v5, v8

    const/4 v14, 0x2

    aget v14, v0, v14

    invoke-virtual {v4, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAasTotal(I)V

    .line 3567
    :cond_451
    aget-object v4, v5, v8

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v14

    invoke-virtual {v4, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setAasType(I)V

    .line 3571
    :cond_45a
    const/16 v4, 0xc3

    invoke-virtual {v9, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 3572
    .local v4, "sneFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-eqz v4, :cond_48c

    .line 3573
    invoke-virtual {v4}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v14

    invoke-virtual {v1, v14}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v0

    .line 3574
    if-eqz v0, :cond_480

    .line 3575
    aget-object v14, v5, v8

    move-object/from16 v16, v2

    const/4 v15, 0x0

    .end local v2    # "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .local v16, "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    aget v2, v0, v15

    invoke-virtual {v14, v2}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setSneLength(I)V

    .line 3576
    aget-object v2, v5, v8

    aget v14, v0, v15

    invoke-virtual {v2, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setSneTotal(I)V

    goto :goto_482

    .line 3574
    .end local v16    # "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v2    # "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_480
    move-object/from16 v16, v2

    .line 3578
    .end local v2    # "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v16    # "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :goto_482
    aget-object v2, v5, v8

    invoke-virtual {v4}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v14

    invoke-virtual {v2, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setSneType(I)V

    goto :goto_48e

    .line 3572
    .end local v16    # "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v2    # "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_48c
    move-object/from16 v16, v2

    .line 3582
    .end local v2    # "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v16    # "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :goto_48e
    const/16 v2, 0xcb

    invoke-virtual {v9, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 3583
    .local v2, "ccpFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-eqz v2, :cond_4c1

    .line 3584
    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v14

    invoke-virtual {v1, v14}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v0

    .line 3585
    if-eqz v0, :cond_4b4

    .line 3586
    aget-object v14, v5, v8

    move-object/from16 v17, v3

    const/4 v15, 0x0

    .end local v3    # "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .local v17, "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    aget v3, v0, v15

    invoke-virtual {v14, v3}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setCcpLength(I)V

    .line 3587
    aget-object v3, v5, v8

    aget v14, v0, v15

    invoke-virtual {v3, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setCcpTotal(I)V

    goto :goto_4b7

    .line 3585
    .end local v17    # "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v3    # "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_4b4
    move-object/from16 v17, v3

    const/4 v15, 0x0

    .line 3589
    .end local v3    # "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v17    # "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :goto_4b7
    aget-object v3, v5, v8

    invoke-virtual {v2}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v14

    invoke-virtual {v3, v14}, Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;->setCcpType(I)V

    goto :goto_4c4

    .line 3583
    .end local v17    # "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v3    # "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_4c1
    move-object/from16 v17, v3

    const/4 v15, 0x0

    .line 3385
    .end local v2    # "ccpFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v3    # "aasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v4    # "sneFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v9    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v10    # "numAdnRecs":I
    .end local v11    # "nOffset":I
    .end local v12    # "nMax":I
    .end local v13    # "adnFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v16    # "gasFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v18    # "ext1File":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v20    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v21    # "emailFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :goto_4c4
    add-int/lit8 v8, v8, 0x1

    move v4, v15

    move/from16 v2, v19

    goto/16 :goto_98

    .end local v19    # "is3G":Z
    .local v2, "is3G":Z
    :cond_4cb
    move/from16 v19, v2

    .line 3593
    .end local v2    # "is3G":Z
    .end local v8    # "pbrIndex":I
    .restart local v19    # "is3G":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_4ce
    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_4fb

    .line 3594
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getPhonebookMemStorageExt["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, v5, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3593
    add-int/lit8 v2, v2, 0x1

    goto :goto_4ce

    .line 3597
    .end local v2    # "i":I
    :cond_4fb
    return-object v5

    .line 3365
    .end local v0    # "size":[I
    .end local v5    # "response":[Lcom/mediatek/internal/telephony/phb/UsimPBMemInfo;
    .end local v6    # "used":I
    .end local v7    # "currentTotal":I
    .end local v19    # "is3G":Z
    .local v2, "is3G":Z
    :cond_4fc
    move/from16 v19, v2

    .line 3366
    .end local v2    # "is3G":Z
    .restart local v19    # "is3G":Z
    :goto_4fe
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getSneRecordLen()I
    .registers 9

    .line 3116
    const/4 v0, 0x0

    .line 3118
    .local v0, "resultSize":I
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->hasSne()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_9

    .line 3119
    return v2

    .line 3122
    :cond_9
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v3, -0x1

    if-eqz v1, :cond_83

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_83

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1f

    goto :goto_83

    .line 3126
    :cond_1f
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v1, v1, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 3127
    .local v1, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-nez v1, :cond_2c

    .line 3128
    return v3

    .line 3131
    :cond_2c
    const/16 v3, 0xc3

    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 3132
    .local v3, "sneFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-nez v3, :cond_37

    .line 3133
    return v2

    .line 3136
    :cond_37
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v4

    .line 3137
    .local v4, "efid":I
    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v5

    const/16 v6, 0xa9

    if-ne v5, v6, :cond_45

    const/4 v5, 0x1

    goto :goto_46

    :cond_45
    move v5, v2

    .line 3138
    .local v5, "sneType2":Z
    :goto_46
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getSneRecordLen: EFSNE id is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3139
    const/4 v6, 0x0

    .line 3141
    .local v6, "size":[I
    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRecordSize:Landroid/util/SparseArray;

    if-eqz v7, :cond_73

    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRecordSize:Landroid/util/SparseArray;

    invoke-virtual {v7, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_73

    .line 3142
    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRecordSize:Landroid/util/SparseArray;

    invoke-virtual {v7, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v6, v7

    check-cast v6, [I

    goto :goto_77

    .line 3144
    :cond_73
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v6

    .line 3147
    :goto_77
    if-eqz v6, :cond_82

    .line 3148
    if-eqz v5, :cond_80

    .line 3149
    aget v2, v6, v2

    add-int/lit8 v0, v2, -0x2

    goto :goto_82

    .line 3151
    :cond_80
    aget v0, v6, v2

    .line 3155
    :cond_82
    :goto_82
    return v0

    .line 3123
    .end local v1    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v3    # "sneFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v4    # "efid":I
    .end local v5    # "sneType2":Z
    .end local v6    # "size":[I
    :cond_83
    :goto_83
    return v3
.end method

.method public blacklist getUpbDone()I
    .registers 2

    .line 3159
    iget v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbDone:I

    return v0
.end method

.method public blacklist getUsimAasById(II)Ljava/lang/String;
    .registers 8
    .param p1, "index"    # I
    .param p2, "pbrIndex"    # I

    .line 2754
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getUsimAasById by id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",pbrIndex "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",mPbrNeedNotify "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2757
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->loadAasFiles()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_34

    return-object v2

    .line 2759
    :cond_34
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    .line 2761
    .local v0, "map":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-eqz v0, :cond_5f

    .line 2762
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getUsimAasById NonNULL by id "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2763
    add-int/lit8 v1, p1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    return-object v1

    .line 2766
    :cond_5f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getUsimAasById NULL by id "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2767
    return-object v2
.end method

.method public blacklist getUsimAasList()Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/phb/AlphaTag;",
            ">;"
        }
    .end annotation

    .line 2734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getUsimAasList start mPbrNeedNotify:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2736
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2737
    .local v0, "results":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/phb/AlphaTag;>;"
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->loadAasFiles()Z

    move-result v1

    if-nez v1, :cond_24

    return-object v0

    .line 2739
    :cond_24
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    .line 2740
    .local v1, "allAas":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-nez v1, :cond_29

    return-object v0

    .line 2742
    :cond_29
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2a
    const/4 v3, 0x1

    if-ge v2, v3, :cond_76

    .line 2743
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_2e
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_73

    .line 2744
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 2745
    .local v4, "value":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "aasIndex:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",pbrIndex:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",value:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2746
    new-instance v5, Lcom/mediatek/internal/telephony/phb/AlphaTag;

    add-int/lit8 v6, v3, 0x1

    invoke-direct {v5, v6, v4, v2}, Lcom/mediatek/internal/telephony/phb/AlphaTag;-><init>(ILjava/lang/String;I)V

    .line 2747
    .local v5, "tag":Lcom/mediatek/internal/telephony/phb/AlphaTag;
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2743
    .end local v4    # "value":Ljava/lang/String;
    .end local v5    # "tag":Lcom/mediatek/internal/telephony/phb/AlphaTag;
    add-int/lit8 v3, v3, 0x1

    goto :goto_2e

    .line 2742
    .end local v3    # "j":I
    :cond_73
    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    .line 2750
    .end local v2    # "i":I
    :cond_76
    return-object v0
.end method

.method public blacklist getUsimAasMaxCount()I
    .registers 6

    .line 3014
    const-string v0, "getUsimAasMaxCount begin"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3016
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3017
    :try_start_8
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    if-gez v1, :cond_2e

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkIsPhbReady()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 3018
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0x13

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->queryUPBCapability(Landroid/os/Message;)V
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_4e

    .line 3020
    :try_start_20
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_25
    .catch Ljava/lang/InterruptedException; {:try_start_20 .. :try_end_25} :catch_26
    .catchall {:try_start_20 .. :try_end_25} :catchall_4e

    .line 3023
    goto :goto_2e

    .line 3021
    :catch_26
    move-exception v1

    .line 3022
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_27
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "Interrupted Exception in getUsimAasMaxCount"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3025
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :cond_2e
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_4e

    .line 3027
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getUsimAasMaxCount done: N_AAS is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3029
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v0, v0, v2

    return v0

    .line 3025
    :catchall_4e
    move-exception v1

    :try_start_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4e

    throw v1
.end method

.method public blacklist getUsimAasMaxNameLen()I
    .registers 6

    .line 2995
    const-string v0, "getUsimAasMaxNameLen begin"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2997
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2998
    :try_start_8
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x4

    aget v1, v1, v2

    if-gez v1, :cond_2e

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkIsPhbReady()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 2999
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0x13

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->queryUPBCapability(Landroid/os/Message;)V
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_4e

    .line 3001
    :try_start_20
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_25
    .catch Ljava/lang/InterruptedException; {:try_start_20 .. :try_end_25} :catch_26
    .catchall {:try_start_20 .. :try_end_25} :catchall_4e

    .line 3004
    goto :goto_2e

    .line 3002
    :catch_26
    move-exception v1

    .line 3003
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_27
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "Interrupted Exception in getUsimAasMaxNameLen"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3006
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :cond_2e
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_4e

    .line 3008
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getUsimAasMaxNameLen done: L_AAS is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3010
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v0, v0, v2

    return v0

    .line 3006
    :catchall_4e
    move-exception v1

    :try_start_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4e

    throw v1
.end method

.method public blacklist getUsimGroupById(I)Ljava/lang/String;
    .registers 6
    .param p1, "nGasId"    # I

    .line 1446
    const/4 v0, 0x0

    .line 1448
    .local v0, "grpName":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getUsimGroupById nGasId is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1450
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    if-eqz v1, :cond_57

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gt p1, v1, :cond_57

    .line 1451
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    add-int/lit8 v2, p1, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/phb/UsimGroup;

    .line 1452
    .local v1, "uGas":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    if-eqz v1, :cond_57

    .line 1453
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->getAlphaTag()Ljava/lang/String;

    move-result-object v0

    .line 1454
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getUsimGroupById index is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->getRecordIndex()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", name is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1459
    .end local v1    # "uGas":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    :cond_57
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getUsimGroupById grpName is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1460
    return-object v0
.end method

.method public blacklist getUsimGroups()Ljava/util/ArrayList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/phb/UsimGroup;",
            ">;"
        }
    .end annotation

    .line 1431
    const-string v0, "getUsimGroups begin"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1433
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1434
    :try_start_8
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_14

    .line 1435
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    monitor-exit v0

    return-object v1

    .line 1437
    :cond_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_23

    .line 1439
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->queryUpbCapablityAndWait()V

    .line 1440
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readGasListAndWait()V

    .line 1441
    const-string v0, "getUsimGroups end"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1442
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    return-object v0

    .line 1437
    :catchall_23
    move-exception v1

    :try_start_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw v1
.end method

.method public blacklist getUsimGrpMaxCount()I
    .registers 5

    .line 2067
    const/4 v0, -0x1

    .line 2069
    .local v0, "ret":I
    const-string v1, "getUsimGrpMaxCount begin"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2071
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2072
    :try_start_9
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkIsPhbReady()Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 2073
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v3, 0x5

    aget v2, v2, v3

    if-gez v2, :cond_19

    .line 2074
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->queryUpbCapablityAndWait()V

    .line 2076
    :cond_19
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v2, v2, v3

    move v0, v2

    goto :goto_20

    .line 2078
    :cond_1f
    const/4 v0, -0x1

    .line 2080
    :goto_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getUsimGrpMaxCount done: N_Gas is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2081
    monitor-exit v1

    .line 2082
    return v0

    .line 2081
    :catchall_38
    move-exception v2

    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_9 .. :try_end_3a} :catchall_38

    throw v2
.end method

.method public blacklist getUsimGrpMaxNameLen()I
    .registers 5

    .line 2047
    const/4 v0, -0x1

    .line 2049
    .local v0, "ret":I
    const-string v1, "getUsimGrpMaxNameLen begin"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2051
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2052
    :try_start_9
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkIsPhbReady()Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 2053
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v3, 0x6

    aget v2, v2, v3

    if-gez v2, :cond_19

    .line 2054
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->queryUpbCapablityAndWait()V

    .line 2056
    :cond_19
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v2, v2, v3

    move v0, v2

    goto :goto_20

    .line 2058
    :cond_1f
    const/4 v0, -0x1

    .line 2060
    :goto_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getUsimGrpMaxNameLen done: L_Gas is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2061
    monitor-exit v1

    .line 2062
    return v0

    .line 2061
    :catchall_38
    move-exception v2

    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_9 .. :try_end_3a} :catchall_38

    throw v2
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 13
    .param p1, "msg"    # Landroid/os/Message;

    .line 864
    const/4 v0, 0x0

    .line 866
    .local v0, "userData":[I
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, -0x1

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    sparse-switch v1, :sswitch_data_83c

    .line 1329
    const-string v1, "MtkUsimPhoneBookManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UnRecognized Message : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_83a

    .line 1115
    :sswitch_26
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1116
    .local v1, "ar":Landroid/os/AsyncResult;
    iget v2, p1, Landroid/os/Message;->arg1:I

    .line 1118
    .local v2, "pbrIndexExt1":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_EXT1_LOAD_DONE done pbr "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1120
    iget-object v3, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_76

    .line 1121
    iget-object v3, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayList;

    .line 1123
    .local v3, "record":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[B>;"
    if-eqz v3, :cond_76

    .line 1124
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_EXT1_LOAD_DONE done size "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1125
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    if-nez v4, :cond_71

    .line 1126
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    .line 1128
    :cond_71
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1132
    .end local v3    # "record":Ljava/util/ArrayList;, "Ljava/util/ArrayList<[B>;"
    :cond_76
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1133
    :try_start_79
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->notify()V

    .line 1134
    monitor-exit v3

    .line 1135
    goto/16 :goto_83a

    .line 1134
    :catchall_81
    move-exception v4

    monitor-exit v3
    :try_end_83
    .catchall {:try_start_79 .. :try_end_83} :catchall_81

    throw v4

    .line 1308
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "pbrIndexExt1":I
    :sswitch_84
    const-string v1, "Load UPB AAS done"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1310
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1312
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_d3

    .line 1313
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [Ljava/lang/String;

    .line 1314
    .local v2, "aasList":[Ljava/lang/String;
    if-eqz v2, :cond_d3

    array-length v3, v2

    if-lez v3, :cond_d3

    .line 1315
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    .line 1316
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_a2
    array-length v4, v2

    if-ge v3, v4, :cond_d3

    .line 1317
    aget-object v4, v2, v3

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->decodeGas(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1318
    .local v4, "aas":Ljava/lang/String;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1319
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Load UPB AAS done i is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", aas is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1316
    .end local v4    # "aas":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_a2

    .line 1324
    .end local v2    # "aasList":[Ljava/lang/String;
    .end local v3    # "i":I
    :cond_d3
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1325
    :try_start_d6
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 1326
    monitor-exit v2

    .line 1327
    goto/16 :goto_83a

    .line 1326
    :catchall_de
    move-exception v3

    monitor-exit v2
    :try_end_e0
    .catchall {:try_start_d6 .. :try_end_e0} :catchall_de

    throw v3

    .line 1238
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_e1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1240
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_12f

    .line 1241
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    iput-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSneInfo:[I

    .line 1242
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSneInfo:[I

    if-nez v2, :cond_f9

    .line 1243
    const-string v2, "mSneInfo Null!"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    goto :goto_12f

    .line 1245
    :cond_f9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mSneInfo = "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSneInfo:[I

    aget v5, v6, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSneInfo:[I

    aget v4, v5, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSneInfo:[I

    aget v3, v4, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1250
    :cond_12f
    :goto_12f
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1251
    :try_start_132
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 1252
    monitor-exit v2

    .line 1253
    goto/16 :goto_83a

    .line 1252
    :catchall_13a
    move-exception v3

    monitor-exit v2
    :try_end_13c
    .catchall {:try_start_132 .. :try_end_13c} :catchall_13a

    throw v3

    .line 1215
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_13d
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1216
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    .line 1218
    .local v2, "tmpAnrInfo":[I
    iget-object v6, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v6, :cond_19f

    .line 1219
    if-nez v2, :cond_151

    .line 1220
    const-string v3, "tmpAnrInfo Null!"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    goto :goto_19f

    .line 1222
    :cond_151
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "tmpAnrInfo = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v5, v2, v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v4, v2, v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v3, v2, v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1224
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    if-nez v3, :cond_18d

    .line 1225
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    goto :goto_19a

    .line 1226
    :cond_18d
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_19a

    .line 1227
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 1229
    :cond_19a
    :goto_19a
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1233
    :cond_19f
    :goto_19f
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 1234
    :try_start_1a2
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 1235
    monitor-exit v6

    .line 1236
    goto/16 :goto_83a

    .line 1235
    :catchall_1aa
    move-exception v3

    monitor-exit v6
    :try_end_1ac
    .catchall {:try_start_1a2 .. :try_end_1ac} :catchall_1aa

    throw v3

    .line 1199
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "tmpAnrInfo":[I
    :sswitch_1ad
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1200
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_1fb

    .line 1201
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    iput-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    .line 1202
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    if-nez v2, :cond_1c5

    .line 1203
    const-string v2, "mEmailInfo Null!"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    goto :goto_1fb

    .line 1205
    :cond_1c5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mEmailInfo = "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    aget v5, v6, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    aget v4, v5, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    aget v3, v4, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1210
    :cond_1fb
    :goto_1fb
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1211
    :try_start_1fe
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 1212
    monitor-exit v2

    .line 1213
    goto/16 :goto_83a

    .line 1212
    :catchall_206
    move-exception v3

    monitor-exit v2
    :try_end_208
    .catchall {:try_start_1fe .. :try_end_208} :catchall_206

    throw v3

    .line 1255
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_209
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1256
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    move-object v0, v2

    check-cast v0, [I

    .line 1257
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    .line 1259
    .local v2, "sneResult":Ljava/lang/String;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    .line 1260
    .local v3, "isNotify":Z
    if-eqz v2, :cond_241

    iget-object v6, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v6, :cond_241

    .line 1261
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->decodeGas(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1262
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Loading USIM Sne record done result is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1263
    aget v6, v0, v4

    invoke-direct {p0, v6, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updatePhoneAdnRecordWithSneByIndexOptmz(ILjava/lang/String;)V

    .line 1266
    :cond_241
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingSneNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 1267
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "haman, mReadingSneNum when load done after minus: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingSneNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1268
    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", mNeedNotify:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", sne index:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v7, v0, v5

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", adn i:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v4, v0, v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1267
    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1271
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingSneNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    if-nez v4, :cond_83a

    .line 1272
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_2ac

    .line 1273
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1274
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 1275
    :try_start_2a2
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v5}, Ljava/lang/Object;->notify()V

    .line 1276
    monitor-exit v4

    goto :goto_2ac

    :catchall_2a9
    move-exception v5

    monitor-exit v4
    :try_end_2ab
    .catchall {:try_start_2a2 .. :try_end_2ab} :catchall_2a9

    throw v5

    .line 1278
    :cond_2ac
    :goto_2ac
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_SNE_RECORD_LOAD_OPTMZ_DONE end mLock.notify:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    goto/16 :goto_83a

    .line 1282
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "sneResult":Ljava/lang/String;
    .end local v3    # "isNotify":Z
    :sswitch_2c4
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1283
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    move-object v0, v2

    check-cast v0, [I

    .line 1284
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [Lcom/mediatek/internal/telephony/phb/PhbEntry;

    .line 1285
    .local v2, "anrResult":[Lcom/mediatek/internal/telephony/phb/PhbEntry;
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    .line 1287
    .local v6, "isNotify":Z
    if-eqz v2, :cond_300

    iget-object v7, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v7, :cond_300

    .line 1288
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Loading USIM Anr record done result is "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v2, v5

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1289
    aget v7, v0, v5

    aget v8, v0, v4

    aget v9, v0, v3

    aget-object v10, v2, v5

    invoke-direct {p0, v7, v8, v9, v10}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updatePhoneAdnRecordWithAnrByIndexOptmz(IIILcom/mediatek/internal/telephony/phb/PhbEntry;)V

    .line 1293
    :cond_300
    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingAnrNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 1294
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "haman, mReadingAnrNum when load done after minus: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingAnrNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1295
    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", mNeedNotify:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", anr index:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget v3, v0, v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, ", adn i:"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, v0, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1294
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1297
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingAnrNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    if-nez v3, :cond_83a

    .line 1298
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_36b

    .line 1299
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1300
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1301
    :try_start_361
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->notify()V

    .line 1302
    monitor-exit v3

    goto :goto_36b

    :catchall_368
    move-exception v4

    monitor-exit v3
    :try_end_36a
    .catchall {:try_start_361 .. :try_end_36a} :catchall_368

    throw v4

    .line 1304
    :cond_36b
    :goto_36b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_ANR_RECORD_LOAD_OPTMZ_DONE end mLock.notify:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    goto/16 :goto_83a

    .line 1172
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "anrResult":[Lcom/mediatek/internal/telephony/phb/PhbEntry;
    .end local v6    # "isNotify":Z
    :sswitch_383
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1173
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    move-object v0, v2

    check-cast v0, [I

    .line 1174
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    .line 1175
    .local v2, "emailResult":Ljava/lang/String;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    .line 1177
    .restart local v3    # "isNotify":Z
    if-eqz v2, :cond_3b9

    iget-object v6, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v6, :cond_3b9

    .line 1178
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Loading USIM Email record done result is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1179
    aget v6, v0, v5

    aget v7, v0, v4

    invoke-direct {p0, v6, v7, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updatePhoneAdnRecordWithEmailByIndexOptmz(IILjava/lang/String;)V

    .line 1183
    :cond_3b9
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingEmailNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 1184
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "haman, mReadingEmailNum when load done after minus: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingEmailNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1185
    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", mNeedNotify:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", email index:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v7, v0, v5

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", adn i:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget v4, v0, v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1184
    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1188
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingEmailNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    if-nez v4, :cond_83a

    .line 1189
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_424

    .line 1190
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1191
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 1192
    :try_start_41a
    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v5}, Ljava/lang/Object;->notify()V

    .line 1193
    monitor-exit v4

    goto :goto_424

    :catchall_421
    move-exception v5

    monitor-exit v4
    :try_end_423
    .catchall {:try_start_41a .. :try_end_423} :catchall_421

    throw v5

    .line 1195
    :cond_424
    :goto_424
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_EMAIL_RECORD_LOAD_OPTMZ_DONE end mLock.notify:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    goto/16 :goto_83a

    .line 868
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "emailResult":Ljava/lang/String;
    .end local v3    # "isNotify":Z
    :sswitch_43c
    const-string v1, "EVENT_QUERY_PHB_ADN_INFO"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 870
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 872
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_4c9

    .line 873
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    .line 874
    .local v2, "info":[I
    const/4 v6, 0x4

    const/4 v7, 0x3

    if-eqz v2, :cond_4b5

    array-length v8, v2

    if-ne v8, v6, :cond_4b5

    .line 875
    new-array v6, v6, [I

    iput-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    .line 876
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aget v8, v2, v5

    aput v8, v6, v5

    .line 877
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aget v8, v2, v4

    aput v8, v6, v4

    .line 878
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aget v8, v2, v3

    aput v8, v6, v3

    .line 879
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aget v8, v2, v7

    aput v8, v6, v7

    .line 880
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "recordSize[0]="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aget v5, v8, v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",recordSize[1]="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aget v4, v6, v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",recordSize[2]="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aget v3, v5, v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",recordSize[3]="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aget v4, v4, v7

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    goto :goto_4c9

    .line 885
    :cond_4b5
    new-array v6, v6, [I

    iput-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    .line 886
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aput v5, v6, v5

    .line 887
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aput v5, v6, v4

    .line 888
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aput v5, v4, v3

    .line 889
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    aput v5, v3, v7

    .line 893
    .end local v2    # "info":[I
    :cond_4c9
    :goto_4c9
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 894
    :try_start_4cc
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 895
    monitor-exit v2

    .line 896
    goto/16 :goto_83a

    .line 895
    :catchall_4d4
    move-exception v3

    monitor-exit v2
    :try_end_4d6
    .catchall {:try_start_4cc .. :try_end_4d6} :catchall_4d4

    throw v3

    .line 1159
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_4d7
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1161
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_4e6

    .line 1162
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/mediatek/internal/telephony/uicc/EFResponseData;

    iput-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEfData:Lcom/mediatek/internal/telephony/uicc/EFResponseData;

    goto :goto_500

    .line 1164
    :cond_4e6
    const-string v2, "MtkUsimPhoneBookManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Select EF file fail"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1167
    :goto_500
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1168
    :try_start_503
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 1169
    monitor-exit v2

    .line 1170
    goto/16 :goto_83a

    .line 1169
    :catchall_50b
    move-exception v3

    monitor-exit v2
    :try_end_50d
    .catchall {:try_start_503 .. :try_end_50d} :catchall_50b

    throw v3

    .line 1032
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_50e
    const-string v1, "Query UPB capability done"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1034
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1036
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_521

    .line 1037
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    iput-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    .line 1040
    :cond_521
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1041
    :try_start_524
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 1042
    monitor-exit v2

    .line 1043
    goto/16 :goto_83a

    .line 1042
    :catchall_52c
    move-exception v3

    monitor-exit v2
    :try_end_52e
    .catchall {:try_start_524 .. :try_end_52e} :catchall_52c

    throw v3

    .line 1005
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_52f
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1006
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    move-object v0, v2

    check-cast v0, [I

    .line 1007
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    .line 1009
    .local v2, "isNotify":Z
    iget-object v3, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v3, :cond_550

    .line 1010
    iget-object v3, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, [I

    .line 1012
    .local v3, "grpIds":[I
    array-length v6, v3

    if-lez v6, :cond_550

    .line 1013
    aget v6, v0, v5

    aget v4, v0, v4

    invoke-direct {p0, v6, v4, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updatePhoneAdnRecordWithGrpByIndex(II[I)V

    .line 1017
    .end local v3    # "grpIds":[I
    :cond_550
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingGrpNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 1018
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "haman, mReadingGrpNum when load done after minus: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingGrpNum:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1019
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",mNeedNotify:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1018
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1021
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadingGrpNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    if-nez v3, :cond_83a

    .line 1022
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_59d

    .line 1023
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mNeedNotify:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1024
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1025
    :try_start_593
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->notify()V

    .line 1026
    monitor-exit v3

    goto :goto_59d

    :catchall_59a
    move-exception v4

    monitor-exit v3
    :try_end_59c
    .catchall {:try_start_593 .. :try_end_59c} :catchall_59a

    throw v4

    .line 1028
    :cond_59d
    :goto_59d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_GRP_RECORD_LOAD_DONE end mLock.notify:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    goto/16 :goto_83a

    .line 1068
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "isNotify":Z
    :sswitch_5b5
    const-string v1, "update UPB GAS done"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1070
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1072
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v3, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_5c5

    .line 1073
    iput v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    goto :goto_5e5

    .line 1075
    :cond_5c5
    iget-object v3, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v3, Lcom/android/internal/telephony/CommandException;

    .line 1077
    .local v3, "e":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v3}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v4

    sget-object v5, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_2:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v4, v5, :cond_5d6

    .line 1078
    const/16 v2, -0xa

    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    goto :goto_5e5

    .line 1079
    :cond_5d6
    invoke-virtual {v3}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v4

    sget-object v5, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_3:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v4, v5, :cond_5e3

    .line 1080
    const/16 v2, -0x14

    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    goto :goto_5e5

    .line 1082
    :cond_5e3
    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    .line 1086
    .end local v3    # "e":Lcom/android/internal/telephony/CommandException;
    :goto_5e5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "update UPB GAS done mResult is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1088
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1089
    :try_start_600
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notify()V

    .line 1090
    monitor-exit v3

    .line 1091
    goto/16 :goto_83a

    .line 1090
    :catchall_608
    move-exception v2

    monitor-exit v3
    :try_end_60a
    .catchall {:try_start_600 .. :try_end_60a} :catchall_608

    throw v2

    .line 1093
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_60b
    const-string v1, "update UPB GRP done"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1095
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1097
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v3, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_61b

    .line 1098
    iput v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    goto :goto_61d

    .line 1100
    :cond_61b
    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    .line 1103
    :goto_61d
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1104
    :try_start_620
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 1105
    monitor-exit v2

    .line 1106
    goto/16 :goto_83a

    .line 1105
    :catchall_628
    move-exception v3

    monitor-exit v2
    :try_end_62a
    .catchall {:try_start_620 .. :try_end_62a} :catchall_628

    throw v3

    .line 1137
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_62b
    const-string v1, "update UPB SNE done"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1138
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1139
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_664

    .line 1140
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v3, "EVENT_SNE_UPDATE_DONE exception"

    iget-object v4, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v2, v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1141
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    check-cast v2, Lcom/android/internal/telephony/CommandException;

    .line 1143
    .local v2, "e":Lcom/android/internal/telephony/CommandException;
    invoke-virtual {v2}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v3

    sget-object v4, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_2:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v3, v4, :cond_652

    .line 1144
    const/16 v3, -0x28

    iput v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    goto :goto_663

    .line 1145
    :cond_652
    invoke-virtual {v2}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object v3

    sget-object v4, Lcom/android/internal/telephony/CommandException$Error;->OEM_ERROR_3:Lcom/android/internal/telephony/CommandException$Error;

    if-ne v3, v4, :cond_65f

    .line 1146
    const/16 v3, -0x1e

    iput v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    goto :goto_663

    .line 1148
    :cond_65f
    const/16 v3, -0x32

    iput v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    .line 1150
    .end local v2    # "e":Lcom/android/internal/telephony/CommandException;
    :goto_663
    goto :goto_666

    .line 1151
    :cond_664
    iput v5, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    .line 1154
    :goto_666
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1155
    :try_start_669
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 1156
    monitor-exit v2

    .line 1157
    goto/16 :goto_83a

    .line 1156
    :catchall_671
    move-exception v3

    monitor-exit v2
    :try_end_673
    .catchall {:try_start_669 .. :try_end_673} :catchall_671

    throw v3

    .line 1108
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_674
    const-string v1, "EVENT_AAS_UPDATE_DONE done."

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1110
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1111
    :try_start_67c
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notify()V

    .line 1112
    monitor-exit v1

    .line 1113
    goto/16 :goto_83a

    .line 1112
    :catchall_684
    move-exception v2

    monitor-exit v1
    :try_end_686
    .catchall {:try_start_67c .. :try_end_686} :catchall_684

    throw v2

    .line 979
    :sswitch_687
    const-string v1, "Updating USIM ANR records done"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 981
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 983
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/android/internal/telephony/uicc/IccIoResult;

    .line 985
    .local v2, "res":Lcom/android/internal/telephony/uicc/IccIoResult;
    iget-object v3, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v3, :cond_6a2

    .line 986
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "EVENT_ANR_UPDATE_DONE exception"

    iget-object v5, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v3, v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_6b4

    .line 988
    :cond_6a2
    if-eqz v2, :cond_6b2

    .line 989
    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/IccIoResult;->getException()Lcom/android/internal/telephony/uicc/IccException;

    move-result-object v3

    .line 991
    .local v3, "exception":Lcom/android/internal/telephony/uicc/IccException;
    if-nez v3, :cond_6b1

    .line 992
    const-string v5, "Updating USIM ANR records successfully!"

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 993
    iput-boolean v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAnrInfo:Z

    .line 995
    .end local v3    # "exception":Lcom/android/internal/telephony/uicc/IccException;
    :cond_6b1
    goto :goto_6b4

    .line 996
    :cond_6b2
    iput-boolean v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAnrInfo:Z

    .line 1000
    :goto_6b4
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1001
    :try_start_6b7
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->notify()V

    .line 1002
    monitor-exit v3

    .line 1003
    goto/16 :goto_83a

    .line 1002
    :catchall_6bf
    move-exception v4

    monitor-exit v3
    :try_end_6c1
    .catchall {:try_start_6b7 .. :try_end_6c1} :catchall_6bf

    throw v4

    .line 963
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "res":Lcom/android/internal/telephony/uicc/IccIoResult;
    :sswitch_6c2
    const-string v1, "Updating USIM Email records done"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 965
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 967
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_6d7

    .line 968
    const-string v2, "Updating USIM Email records successfully!"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 969
    iput-boolean v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshEmailInfo:Z

    goto :goto_6e0

    .line 971
    :cond_6d7
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v3, "EVENT_EMAIL_UPDATE_DONE exception"

    iget-object v4, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-static {v2, v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 974
    :goto_6e0
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 975
    :try_start_6e3
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 976
    monitor-exit v2

    .line 977
    goto/16 :goto_83a

    .line 976
    :catchall_6eb
    move-exception v3

    monitor-exit v2
    :try_end_6ed
    .catchall {:try_start_6e3 .. :try_end_6ed} :catchall_6eb

    throw v3

    .line 1045
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_6ee
    const-string v1, "Load UPB GAS done"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1047
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1049
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_744

    .line 1050
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [Ljava/lang/String;

    .line 1051
    .local v2, "gasList":[Ljava/lang/String;
    if-eqz v2, :cond_744

    array-length v3, v2

    if-lez v3, :cond_744

    .line 1052
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    .line 1053
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_70c
    array-length v4, v2

    if-ge v3, v4, :cond_744

    .line 1054
    aget-object v4, v2, v3

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->decodeGas(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1056
    .local v4, "gas":Ljava/lang/String;
    new-instance v5, Lcom/mediatek/internal/telephony/phb/UsimGroup;

    add-int/lit8 v6, v3, 0x1

    invoke-direct {v5, v6, v4}, Lcom/mediatek/internal/telephony/phb/UsimGroup;-><init>(ILjava/lang/String;)V

    .line 1057
    .local v5, "uGasEntry":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1058
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Load UPB GAS done i is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", gas is "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1053
    .end local v4    # "gas":Ljava/lang/String;
    .end local v5    # "uGasEntry":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    add-int/lit8 v3, v3, 0x1

    goto :goto_70c

    .line 1063
    .end local v2    # "gasList":[Ljava/lang/String;
    .end local v3    # "i":I
    :cond_744
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1064
    :try_start_747
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 1065
    monitor-exit v2

    .line 1066
    goto/16 :goto_83a

    .line 1065
    :catchall_74f
    move-exception v3

    monitor-exit v2
    :try_end_751
    .catchall {:try_start_747 .. :try_end_751} :catchall_74f

    throw v3

    .line 950
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_752
    const-string v1, "Loading USIM Email records done"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 952
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 954
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_765

    .line 955
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    iput-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailFileRecord:Ljava/util/ArrayList;

    .line 958
    :cond_765
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 959
    :try_start_768
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 960
    monitor-exit v2

    .line 961
    goto/16 :goto_83a

    .line 960
    :catchall_770
    move-exception v3

    monitor-exit v2
    :try_end_772
    .catchall {:try_start_768 .. :try_end_772} :catchall_770

    throw v3

    .line 937
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_773
    const-string v1, "Loading USIM IAP records done"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 939
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 941
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_786

    .line 942
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    iput-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIapFileRecord:Ljava/util/ArrayList;

    .line 945
    :cond_786
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 946
    :try_start_789
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 947
    monitor-exit v2

    .line 948
    goto/16 :goto_83a

    .line 947
    :catchall_791
    move-exception v3

    monitor-exit v2
    :try_end_793
    .catchall {:try_start_789 .. :try_end_793} :catchall_791

    throw v3

    .line 917
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_794
    const-string v1, "Loading USIM ADN records done"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 919
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 921
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_7e8

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    if-eqz v2, :cond_7e8

    .line 922
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_7cf

    .line 923
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    iget-object v3, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 924
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Loading USIM ADN records "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    goto :goto_7ef

    .line 926
    :cond_7cf
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Loading USIM ADN records ar.result:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    goto :goto_7ef

    .line 929
    :cond_7e8
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v3, "Loading USIM ADN records fail."

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    :goto_7ef
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 933
    :try_start_7f2
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notify()V

    .line 934
    monitor-exit v3

    .line 935
    goto :goto_83a

    .line 934
    :catchall_7f9
    move-exception v2

    monitor-exit v3
    :try_end_7fb
    .catchall {:try_start_7f2 .. :try_end_7fb} :catchall_7f9

    throw v2

    .line 898
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_7fc
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleMessage: EVENT_PBR_LOAD_DONE:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 901
    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    if-ne v1, v2, :cond_819

    .line 902
    goto :goto_83a

    .line 905
    :cond_819
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 907
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_828

    .line 908
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->createPbrFile(Ljava/util/ArrayList;)V

    .line 911
    :cond_828
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 912
    :try_start_82b
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 913
    monitor-exit v2
    :try_end_831
    .catchall {:try_start_82b .. :try_end_831} :catchall_837

    .line 914
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    sub-int/2addr v2, v4

    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    .line 915
    goto :goto_83a

    .line 913
    :catchall_837
    move-exception v3

    :try_start_838
    monitor-exit v2
    :try_end_839
    .catchall {:try_start_838 .. :try_end_839} :catchall_837

    throw v3

    .line 1332
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :cond_83a
    :goto_83a
    return-void

    nop

    :sswitch_data_83c
    .sparse-switch
        0x1 -> :sswitch_7fc
        0x2 -> :sswitch_794
        0x3 -> :sswitch_773
        0x4 -> :sswitch_752
        0x6 -> :sswitch_6ee
        0x8 -> :sswitch_6c2
        0x9 -> :sswitch_687
        0xa -> :sswitch_674
        0xb -> :sswitch_62b
        0xc -> :sswitch_60b
        0xd -> :sswitch_5b5
        0x11 -> :sswitch_52f
        0x13 -> :sswitch_50e
        0x14 -> :sswitch_4d7
        0x15 -> :sswitch_43c
        0x16 -> :sswitch_383
        0x17 -> :sswitch_2c4
        0x18 -> :sswitch_209
        0x19 -> :sswitch_1ad
        0x1a -> :sswitch_13d
        0x1b -> :sswitch_e1
        0x1c -> :sswitch_84
        0x3e9 -> :sswitch_26
    .end sparse-switch
.end method

.method public blacklist hasExistGroup(Ljava/lang/String;)I
    .registers 7
    .param p1, "grpName"    # Ljava/lang/String;

    .line 2021
    const/4 v0, -0x1

    .line 2023
    .local v0, "grpId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hasExistGroup grpName is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2025
    if-nez p1, :cond_1a

    .line 2026
    return v0

    .line 2029
    :cond_1a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    if-eqz v1, :cond_6f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_6f

    .line 2030
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_27
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_6f

    .line 2031
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/phb/UsimGroup;

    .line 2033
    .local v2, "uGas":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    if-eqz v2, :cond_6c

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->getAlphaTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6c

    .line 2034
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getUsimGroupById index is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->getRecordIndex()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", name is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2036
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->getRecordIndex()I

    move-result v0

    .line 2037
    goto :goto_6f

    .line 2030
    .end local v2    # "uGas":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    :cond_6c
    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    .line 2042
    .end local v1    # "i":I
    :cond_6f
    :goto_6f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hasExistGroup grpId is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2043
    return v0
.end method

.method public blacklist hasSne()Z
    .registers 6

    .line 3097
    const-string v0, "hasSne begin"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3099
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3100
    :try_start_8
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    if-gez v1, :cond_2e

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkIsPhbReady()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 3101
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0x13

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->queryUPBCapability(Landroid/os/Message;)V
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_53

    .line 3104
    :try_start_20
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUPBCapabilityLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_25
    .catch Ljava/lang/InterruptedException; {:try_start_20 .. :try_end_25} :catch_26
    .catchall {:try_start_20 .. :try_end_25} :catchall_53

    .line 3107
    goto :goto_2e

    .line 3105
    :catch_26
    move-exception v1

    .line 3106
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_27
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "Interrupted Exception in hasSne"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3109
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :cond_2e
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_27 .. :try_end_2f} :catchall_53

    .line 3111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hasSne done: N_Sne is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3112
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v0, v0, v2

    if-lez v0, :cond_51

    const/4 v0, 0x1

    goto :goto_52

    :cond_51
    const/4 v0, 0x0

    :goto_52
    return v0

    .line 3109
    :catchall_53
    move-exception v1

    :try_start_54
    monitor-exit v0
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_53

    throw v1
.end method

.method public blacklist insertUsimAas(Ljava/lang/String;)I
    .registers 22
    .param p1, "aasName"    # Ljava/lang/String;

    .line 2828
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insertUsimAas begin"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ",mPbrNeedNotify "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2830
    const/4 v0, 0x0

    if-eqz v2, :cond_119

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_31

    goto/16 :goto_119

    .line 2834
    :cond_31
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->loadAasFiles()Z

    move-result v3

    const/4 v4, -0x1

    if-nez v3, :cond_39

    return v4

    .line 2836
    :cond_39
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimAasMaxNameLen()I

    move-result v3

    .line 2837
    .local v3, "limit":I
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v5

    .line 2839
    .local v5, "len":I
    if-le v5, v3, :cond_44

    .line 2840
    return v0

    .line 2843
    :cond_44
    const/4 v6, -0x1

    .line 2845
    .local v6, "index":I
    iget-object v7, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasLock:Ljava/lang/Object;

    monitor-enter v7

    .line 2846
    const/4 v0, 0x0

    .line 2847
    .local v0, "aasIndex":I
    const/4 v8, 0x0

    .line 2849
    .local v8, "found":Z
    :try_start_4a
    iget-object v9, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    .line 2851
    .local v9, "allAas":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v10, -0x2

    if-nez v9, :cond_58

    .line 2852
    const-string v4, "MtkUsimPhoneBookManager"

    const-string v11, "insertUsimAas, mAasForAnr is null"

    invoke-static {v4, v11}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2853
    monitor-exit v7

    return v10

    .line 2856
    :cond_58
    const/4 v11, 0x0

    .local v11, "j":I
    :goto_59
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v11, v12, :cond_77

    .line 2857
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 2858
    .local v12, "value":Ljava/lang/String;
    if-eqz v12, :cond_71

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_6e

    goto :goto_71

    .line 2856
    .end local v12    # "value":Ljava/lang/String;
    :cond_6e
    add-int/lit8 v11, v11, 0x1

    goto :goto_59

    .line 2859
    .restart local v12    # "value":Ljava/lang/String;
    :cond_71
    :goto_71
    const/4 v8, 0x1

    .line 2860
    add-int/lit8 v0, v11, 0x1

    .line 2861
    move v11, v8

    move v8, v0

    goto :goto_79

    .line 2856
    .end local v12    # "value":Ljava/lang/String;
    :cond_77
    move v11, v8

    move v8, v0

    .line 2865
    .end local v0    # "aasIndex":I
    .local v8, "aasIndex":I
    .local v11, "found":Z
    :goto_79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "insertUsimAas aasIndex:"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, ",found:"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2866
    if-nez v11, :cond_9d

    .line 2868
    monitor-exit v7

    return v10

    .line 2871
    :cond_9d
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->encodeToUcs2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 2872
    .local v17, "temp":Ljava/lang/String;
    const/16 v0, 0xa

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    move-object v10, v0

    .line 2873
    .local v10, "msg":Landroid/os/Message;
    iget-object v13, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/4 v14, 0x3

    move/from16 v16, v8

    move-object/from16 v19, v10

    invoke-virtual/range {v13 .. v19}, Lcom/mediatek/internal/telephony/MtkRIL;->editUPBEntry(IIILjava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    :try_end_b5
    .catchall {:try_start_4a .. :try_end_b5} :catchall_116

    .line 2876
    :try_start_b5
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_ba
    .catch Ljava/lang/InterruptedException; {:try_start_b5 .. :try_end_ba} :catch_bb
    .catchall {:try_start_b5 .. :try_end_ba} :catchall_116

    .line 2879
    goto :goto_c3

    .line 2877
    :catch_bb
    move-exception v0

    .line 2878
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_bc
    const-string v12, "MtkUsimPhoneBookManager"

    const-string v13, "Interrupted Exception in insertUsimAas"

    invoke-static {v12, v13}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2881
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_c3
    iget-object v0, v10, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 2882
    .local v0, "ar":Landroid/os/AsyncResult;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "insertUsimAas UPB_EF_AAS: ar "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v1, v12}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2884
    if-eqz v0, :cond_100

    iget-object v12, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v12, :cond_e4

    goto :goto_100

    .line 2894
    :cond_e4
    const-string v12, "MtkUsimPhoneBookManager"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "insertUsimAas exception "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2895
    monitor-exit v7

    return v4

    .line 2885
    :cond_100
    :goto_100
    iget-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    .line 2886
    .local v4, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-eqz v4, :cond_10f

    .line 2887
    add-int/lit8 v12, v8, -0x1

    invoke-virtual {v4, v12, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 2888
    const-string v12, "insertUsimAas update mAasForAnr done"

    invoke-direct {v1, v12}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    goto :goto_114

    .line 2890
    :cond_10f
    const-string v12, "insertUsimAas mAasForAnr is null"

    invoke-direct {v1, v12}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2892
    :goto_114
    monitor-exit v7

    return v8

    .line 2897
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v4    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v8    # "aasIndex":I
    .end local v9    # "allAas":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v10    # "msg":Landroid/os/Message;
    .end local v11    # "found":Z
    .end local v17    # "temp":Ljava/lang/String;
    :catchall_116
    move-exception v0

    monitor-exit v7
    :try_end_118
    .catchall {:try_start_bc .. :try_end_118} :catchall_116

    throw v0

    .line 2831
    .end local v3    # "limit":I
    .end local v5    # "len":I
    .end local v6    # "index":I
    :cond_119
    :goto_119
    return v0
.end method

.method public declared-synchronized blacklist insertUsimGroup(Ljava/lang/String;)I
    .registers 13
    .param p1, "grpName"    # Ljava/lang/String;

    monitor-enter p0

    .line 1542
    const/4 v0, -0x1

    .line 1544
    .local v0, "index":I
    :try_start_2
    const-string v1, "insertUsimGroup grpName"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1546
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_aa

    .line 1547
    :try_start_a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    if-eqz v2, :cond_9b

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_18

    goto/16 :goto_9b

    .line 1550
    :cond_18
    const/4 v2, 0x0

    .line 1551
    .local v2, "gasEntry":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    const/4 v3, 0x0

    .line 1553
    .local v3, "i":I
    const/4 v3, 0x0

    :goto_1b
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_53

    .line 1554
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/internal/telephony/phb/UsimGroup;

    move-object v2, v4

    .line 1555
    if-eqz v2, :cond_50

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->getAlphaTag()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_50

    .line 1556
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->getRecordIndex()I

    move-result v4

    move v0, v4

    .line 1557
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "insertUsimGroup index is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1558
    goto :goto_53

    .line 1553
    :cond_50
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 1562
    :cond_53
    :goto_53
    if-gez v0, :cond_61

    .line 1563
    const-string v4, "MtkUsimPhoneBookManager"

    const-string v5, "insertUsimGroup fail: gas file is full."

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1564
    const/16 v0, -0x14

    .line 1565
    monitor-exit v1
    :try_end_5f
    .catchall {:try_start_a .. :try_end_5f} :catchall_a5

    monitor-exit p0

    return v0

    .line 1568
    :cond_61
    :try_start_61
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->encodeToUcs2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1570
    .local v8, "temp":Ljava/lang/String;
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1571
    const/16 v5, 0xd

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v10

    .line 1570
    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v9, 0x0

    move v7, v0

    invoke-virtual/range {v4 .. v10}, Lcom/mediatek/internal/telephony/MtkRIL;->editUPBEntry(IIILjava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    :try_end_74
    .catchall {:try_start_61 .. :try_end_74} :catchall_a5

    .line 1574
    :try_start_74
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->wait()V
    :try_end_79
    .catch Ljava/lang/InterruptedException; {:try_start_74 .. :try_end_79} :catch_7a
    .catchall {:try_start_74 .. :try_end_79} :catchall_a5

    .line 1577
    goto :goto_82

    .line 1575
    :catch_7a
    move-exception v4

    .line 1576
    .local v4, "e":Ljava/lang/InterruptedException;
    :try_start_7b
    const-string v5, "MtkUsimPhoneBookManager"

    const-string v6, "Interrupted Exception in insertUsimGroup"

    invoke-static {v5, v6}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1579
    .end local v4    # "e":Ljava/lang/InterruptedException;
    :goto_82
    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    if-gez v4, :cond_92

    .line 1580
    const-string v4, "MtkUsimPhoneBookManager"

    const-string v5, "result is negative. insertUsimGroup"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1581
    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    monitor-exit v1
    :try_end_90
    .catchall {:try_start_7b .. :try_end_90} :catchall_a5

    monitor-exit p0

    return v4

    .line 1583
    :cond_92
    :try_start_92
    invoke-virtual {v2, p1}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->setAlphaTag(Ljava/lang/String;)V

    .line 1584
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v4, v3, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_a2

    .line 1548
    .end local v2    # "gasEntry":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    .end local v3    # "i":I
    .end local v8    # "temp":Ljava/lang/String;
    :cond_9b
    :goto_9b
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v3, "insertUsimGroup fail "

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1587
    :goto_a2
    monitor-exit v1
    :try_end_a3
    .catchall {:try_start_92 .. :try_end_a3} :catchall_a5

    .line 1588
    monitor-exit p0

    return v0

    .line 1587
    :catchall_a5
    move-exception v2

    :goto_a6
    :try_start_a6
    monitor-exit v1
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a8

    :try_start_a7
    throw v2
    :try_end_a8
    .catchall {:try_start_a7 .. :try_end_a8} :catchall_aa

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :catchall_a8
    move-exception v2

    goto :goto_a6

    .line 1541
    .end local v0    # "index":I
    .end local p1    # "grpName":Ljava/lang/String;
    :catchall_aa
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public blacklist isAdnAccessible()Z
    .registers 7

    .line 3805
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    const/4 v1, 0x1

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCurrentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v0

    sget-object v2, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;->APPTYPE_SIM:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    if-ne v0, v2, :cond_42

    .line 3806
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3807
    const/16 v2, 0x14

    :try_start_14
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 3809
    .local v2, "response":Landroid/os/Message;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    const/16 v4, 0x6f3a

    invoke-virtual {v3, v4, v2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->selectEFFile(ILandroid/os/Message;)V
    :try_end_1f
    .catchall {:try_start_14 .. :try_end_1f} :catchall_3f

    .line 3811
    :try_start_1f
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->wait()V
    :try_end_24
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_24} :catch_25
    .catchall {:try_start_1f .. :try_end_24} :catchall_3f

    .line 3814
    goto :goto_2d

    .line 3812
    :catch_25
    move-exception v3

    .line 3813
    .local v3, "e":Ljava/lang/InterruptedException;
    :try_start_26
    const-string v4, "MtkUsimPhoneBookManager"

    const-string v5, "Interrupted Exception in isAdnAccessible"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3815
    .end local v2    # "response":Landroid/os/Message;
    .end local v3    # "e":Ljava/lang/InterruptedException;
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_26 .. :try_end_2e} :catchall_3f

    .line 3817
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEfData:Lcom/mediatek/internal/telephony/uicc/EFResponseData;

    if-eqz v0, :cond_42

    .line 3818
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEfData:Lcom/mediatek/internal/telephony/uicc/EFResponseData;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/uicc/EFResponseData;->getFileStatus()I

    move-result v0

    .line 3826
    .local v0, "fs":I
    and-int/lit8 v2, v0, 0x5

    if-lez v2, :cond_3d

    .line 3827
    return v1

    .line 3829
    :cond_3d
    const/4 v1, 0x0

    return v1

    .line 3815
    .end local v0    # "fs":I
    :catchall_3f
    move-exception v1

    :try_start_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw v1

    .line 3833
    :cond_42
    return v1
.end method

.method public blacklist isAnrCapacityFree(Ljava/lang/String;IILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)Z
    .registers 12
    .param p1, "anr"    # Ljava/lang/String;
    .param p2, "adnIndex"    # I
    .param p3, "anrIndex"    # I
    .param p4, "oldAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 2104
    const/4 v0, 0x0

    .line 2106
    .local v0, "oldAnr":Ljava/lang/String;
    if-eqz p4, :cond_7

    .line 2107
    invoke-virtual {p4, p3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAdditionalNumber(I)Ljava/lang/String;

    move-result-object v0

    .line 2110
    :cond_7
    const/4 v1, 0x1

    if-eqz p1, :cond_72

    const-string v2, ""

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_72

    if-ltz p3, :cond_72

    .line 2111
    const/16 v2, 0xc4

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimEfType(I)I

    move-result v2

    const/16 v3, 0xa8

    if-eq v2, v3, :cond_72

    if-eqz v0, :cond_29

    const-string v2, ""

    .line 2112
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    goto :goto_72

    .line 2120
    :cond_29
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2121
    :try_start_2c
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    const/4 v4, 0x0

    if-eqz v3, :cond_39

    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt p3, v3, :cond_54

    .line 2122
    :cond_39
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    add-int/lit8 v5, p3, 0x1

    .line 2123
    const/16 v6, 0x1a

    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    .line 2122
    invoke-virtual {v3, v4, v5, v6}, Lcom/mediatek/internal/telephony/MtkRIL;->queryUPBAvailable(IILandroid/os/Message;)V
    :try_end_46
    .catchall {:try_start_2c .. :try_end_46} :catchall_6f

    .line 2126
    :try_start_46
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->wait()V
    :try_end_4b
    .catch Ljava/lang/InterruptedException; {:try_start_46 .. :try_end_4b} :catch_4c
    .catchall {:try_start_46 .. :try_end_4b} :catchall_6f

    .line 2129
    goto :goto_54

    .line 2127
    :catch_4c
    move-exception v3

    .line 2128
    .local v3, "e":Ljava/lang/InterruptedException;
    :try_start_4d
    const-string v5, "MtkUsimPhoneBookManager"

    const-string v6, "Interrupted Exception in isAnrCapacityFree"

    invoke-static {v5, v6}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2131
    .end local v3    # "e":Ljava/lang/InterruptedException;
    :cond_54
    :goto_54
    monitor-exit v2
    :try_end_55
    .catchall {:try_start_4d .. :try_end_55} :catchall_6f

    .line 2133
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    if-eqz v2, :cond_6e

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_6e

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    .line 2134
    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    aget v2, v2, v1

    if-lez v2, :cond_6e

    .line 2135
    return v1

    .line 2137
    :cond_6e
    return v4

    .line 2131
    :catchall_6f
    move-exception v1

    :try_start_70
    monitor-exit v2
    :try_end_71
    .catchall {:try_start_70 .. :try_end_71} :catchall_6f

    throw v1

    .line 2117
    :cond_72
    :goto_72
    return v1
.end method

.method public blacklist isUsimPhbEfAndNeedReset(I)Z
    .registers 9
    .param p1, "fileId"    # I

    .line 3841
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isUsimPhbEfAndNeedReset, fileId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3842
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3841
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3844
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_a0

    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_2f

    goto/16 :goto_a0

    .line 3849
    :cond_2f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 3851
    .local v0, "numRecs":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_36
    if-ge v2, v0, :cond_9a

    .line 3852
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v3, v3, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 3853
    .local v3, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    const/16 v4, 0xc0

    .local v4, "j":I
    :goto_44
    const/16 v5, 0xcb

    if-gt v4, v5, :cond_97

    .line 3854
    const/16 v6, 0xc5

    if-eq v4, v6, :cond_7d

    const/16 v6, 0xc9

    if-eq v4, v6, :cond_7d

    if-ne v4, v5, :cond_53

    goto :goto_7d

    .line 3858
    :cond_53
    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_94

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    invoke-virtual {v5}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v5

    if-ne p1, v5, :cond_94

    .line 3859
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isUsimPhbEfAndNeedReset, return true with EF: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3860
    const/4 v1, 0x1

    return v1

    .line 3856
    :cond_7d
    :goto_7d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isUsimPhbEfAndNeedReset, not reset EF: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3857
    nop

    .line 3853
    :cond_94
    add-int/lit8 v4, v4, 0x1

    goto :goto_44

    .line 3851
    .end local v3    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v4    # "j":I
    :cond_97
    add-int/lit8 v2, v2, 0x1

    goto :goto_36

    .line 3865
    .end local v2    # "i":I
    :cond_9a
    const-string v2, "isUsimPhbEfAndNeedReset, return false."

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3866
    return v1

    .line 3845
    .end local v0    # "numRecs":I
    :cond_a0
    :goto_a0
    const-string v0, "MtkUsimPhoneBookManager"

    const-string v2, "isUsimPhbEfAndNeedReset, No PBR files"

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3846
    return v1
.end method

.method public blacklist loadEfFilesFromUsim(Ljava/lang/Object;)Ljava/util/ArrayList;
    .registers 12
    .param p1, "object"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;",
            ">;"
        }
    .end annotation

    .line 274
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 275
    .local v0, "prevTime":J
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 276
    const/4 v3, 0x0

    :try_start_8
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsReset:Z

    .line 277
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1f

    .line 278
    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshCache:Z

    if-eqz v4, :cond_1b

    .line 279
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshCache:Z

    .line 280
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->refreshCache()V

    .line 282
    :cond_1b
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mMtkPhoneBookRecords:Ljava/util/ArrayList;

    monitor-exit v2

    return-object v3

    .line 285
    :cond_1f
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsPbrPresent:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_2a

    monitor-exit v2

    return-object v5

    .line 289
    :cond_2a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "loadEfFilesFromUsim, mPbrNeedNotify ="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 290
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v6, 0x1

    if-eqz v4, :cond_4f

    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-nez v4, :cond_57

    .line 291
    :cond_4f
    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    add-int/2addr v4, v6

    iput v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    .line 292
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readPbrFileAndWait()V

    .line 294
    :cond_57
    monitor-exit v2
    :try_end_58
    .catchall {:try_start_8 .. :try_end_58} :catchall_1fc

    .line 296
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v2, :cond_1b7

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_66

    goto/16 :goto_1b7

    .line 314
    :cond_66
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "loadEfFilesFromUsim mPbrNeedNotify:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 315
    const/4 v2, -0x1

    .line 316
    .local v2, "adnEf":I
    const/4 v4, -0x1

    .line 317
    .local v4, "sneEf":I
    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    .line 319
    .local v7, "numRecs":I
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v8, v8, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    const/16 v9, 0xc0

    invoke-virtual {v8, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_ac

    .line 320
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v8, v8, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    invoke-virtual {v8, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    invoke-virtual {v8}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v2

    .line 323
    :cond_ac
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v8, v8, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    const/16 v9, 0xc3

    invoke-virtual {v8, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_d2

    .line 324
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v8, v8, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    invoke-virtual {v8, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    invoke-virtual {v8}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v4

    .line 327
    :cond_d2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "loadEfFilesFromUsim adnEf:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", sneEf:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", numRecs:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", mEmailRecordSize:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", mAnrRecordSize:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 330
    iget v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    if-gez v8, :cond_11b

    .line 331
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEmailRecordSize()V

    .line 334
    :cond_11b
    iget v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    if-gez v8, :cond_122

    .line 335
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readAnrRecordSize()V

    .line 338
    :cond_122
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v8, :cond_1b1

    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-nez v8, :cond_130

    goto/16 :goto_1b1

    .line 343
    :cond_130
    if-lez v2, :cond_141

    .line 344
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    move-result-object v5

    .line 345
    .local v5, "size":[I
    if-eqz v5, :cond_141

    array-length v8, v5

    const/4 v9, 0x3

    if-ne v8, v9, :cond_141

    .line 346
    const/4 v8, 0x2

    aget v8, v5, v8

    iput v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    .line 350
    .end local v5    # "size":[I
    :cond_141
    if-lez v4, :cond_146

    .line 351
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEFLinearRecordSize(I)[I

    .line 356
    :cond_146
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readAasFileAndWaitOptmz()V

    .line 357
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readAdnFileAndWait(I)Z

    .line 359
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_15c

    .line 360
    const-string v3, "loadEfFilesFromUsim mPhoneBookRecords Empty"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 361
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mMtkPhoneBookRecords:Ljava/util/ArrayList;

    return-object v3

    .line 365
    :cond_15c
    const-string v3, "loadEfFilesFromUsim Speed up read begin"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 366
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readSneFileAndWaitOptmz()V

    .line 367
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readAnrFileAndWaitOptmz()V

    .line 368
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readEmailFileAndWaitOptmz()V

    .line 369
    const-string v3, "loadEfFilesFromUsim Speed up read end"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 371
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readGrpIdsAndWait()V

    .line 373
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v3, :cond_178

    .line 374
    iput v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbDone:I

    .line 382
    :cond_178
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v3, :cond_1a9

    .line 383
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 384
    .local v5, "endTime":J
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "loadEfFilesFromUsim Time: "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-long v8, v5, v0

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " AppType: "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCurrentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 385
    invoke-virtual {v8}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 384
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 386
    .end local v5    # "endTime":J
    goto :goto_1ae

    .line 387
    :cond_1a9
    const-string v3, "loadEfFilesFromUsim end"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 390
    :goto_1ae
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mMtkPhoneBookRecords:Ljava/util/ArrayList;

    return-object v3

    .line 339
    :cond_1b1
    :goto_1b1
    const-string v3, "loadEfFilesFromUsim mPbrRecords is null"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 340
    return-object v5

    .line 299
    .end local v2    # "adnEf":I
    .end local v4    # "sneEf":I
    .end local v7    # "numRecs":I
    :cond_1b7
    :goto_1b7
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->checkIsPhbReady()Z

    move-result v2

    if-eqz v2, :cond_1f6

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsReset:Z

    if-nez v2, :cond_1f6

    .line 300
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readAdnFileAndWait(I)Z

    move-result v2

    if-ne v6, v2, :cond_1d3

    .line 301
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsPbrPresent:Ljava/lang/Boolean;

    .line 302
    iput v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    .line 303
    iput v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    .line 304
    iput v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbDone:I

    .line 306
    :cond_1d3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loadEfFilesFromUsim getRecordIfLoaded EF_ADN pbrP:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsPbrPresent:Ljava/lang/Boolean;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 307
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    check-cast v2, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    const/16 v3, 0x6f3a

    invoke-virtual {v2, v3, v5}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getRecordsIfLoaded(ILjava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v2

    return-object v2

    .line 310
    :cond_1f6
    const-string v2, "loadEfFilesFromUsim phb not ready and Reset"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 311
    return-object v5

    .line 294
    :catchall_1fc
    move-exception v3

    :try_start_1fd
    monitor-exit v2
    :try_end_1fe
    .catchall {:try_start_1fd .. :try_end_1fe} :catchall_1fc

    throw v3
.end method

.method public blacklist loadPBRFiles()V
    .registers 3

    .line 3033
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsPbrPresent:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_9

    .line 3034
    return-void

    .line 3037
    :cond_9
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3040
    :try_start_c
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v1, :cond_18

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_21

    .line 3041
    :cond_18
    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    .line 3042
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->readPbrFileAndWait()V

    .line 3044
    :cond_21
    monitor-exit v0

    .line 3045
    return-void

    .line 3044
    :catchall_23
    move-exception v1

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_c .. :try_end_25} :catchall_23

    throw v1
.end method

.method public blacklist moveContactFromGroupsToGroups(I[I[I)Z
    .registers 20
    .param p1, "adnIndex"    # I
    .param p2, "fromGrpIdList"    # [I
    .param p3, "toGrpIdList"    # [I

    .line 1840
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    const/4 v5, 0x0

    .line 1842
    .local v5, "ret":Z
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    const/4 v6, 0x0

    if-eqz v0, :cond_158

    if-lez v2, :cond_158

    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v2, v0, :cond_1a

    goto/16 :goto_158

    .line 1847
    :cond_1a
    iget-object v7, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v7

    .line 1848
    :try_start_1d
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    add-int/lit8 v8, v2, -0x1

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    move-object v8, v0

    .line 1850
    .local v8, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    if-eqz v8, :cond_153

    .line 1853
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v9, 0x7

    aget v0, v0, v9

    move v10, v0

    .line 1854
    .local v10, "grpCount":I
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v0, v0, v9

    iget-object v11, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v12, 0x5

    aget v11, v11, v12

    if-le v0, v11, :cond_40

    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v0, v0, v12

    goto :goto_44

    :cond_40
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aget v0, v0, v9

    :goto_44
    move v9, v0

    .line 1855
    .local v9, "grpMaxCount":I
    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getGrpIds()Ljava/lang/String;

    move-result-object v0

    move-object v11, v0

    .line 1857
    .local v11, "grpIds":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " moveContactFromGroupsToGroups the adn index is "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getRecId()I

    move-result v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, " original grpIds is "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, ", fromGrpIdList: "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1860
    if-nez v3, :cond_72

    const-string v12, "null"

    goto :goto_73

    :cond_72
    move-object v12, v3

    :goto_73
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, ", toGrpIdList: "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1861
    if-nez v4, :cond_82

    const-string v12, "null"

    goto :goto_83

    :cond_82
    move-object v12, v4

    :goto_83
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1857
    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1863
    new-array v0, v10, [I

    move-object v12, v0

    .line 1865
    .local v12, "grpIdIntArray":[I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_92
    if-ge v0, v10, :cond_99

    .line 1866
    aput v6, v12, v0

    .line 1865
    add-int/lit8 v0, v0, 0x1

    goto :goto_92

    .line 1870
    .end local v0    # "i":I
    :cond_99
    if-eqz v11, :cond_af

    .line 1871
    const-string v0, ","

    invoke-virtual {v11, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1872
    .local v0, "grpIdStrArray":[Ljava/lang/String;
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_a2
    if-ge v13, v9, :cond_af

    .line 1873
    aget-object v14, v0, v13

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    aput v14, v12, v13

    .line 1872
    add-int/lit8 v13, v13, 0x1

    goto :goto_a2

    .line 1878
    .end local v0    # "grpIdStrArray":[Ljava/lang/String;
    .end local v13    # "i":I
    :cond_af
    if-eqz v3, :cond_c6

    .line 1879
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_b2
    array-length v13, v3

    if-ge v0, v13, :cond_c6

    .line 1880
    const/4 v13, 0x0

    .local v13, "j":I
    :goto_b6
    if-ge v13, v9, :cond_c3

    .line 1881
    aget v14, v12, v13

    aget v15, v3, v0

    if-ne v14, v15, :cond_c0

    .line 1882
    aput v6, v12, v13

    .line 1880
    :cond_c0
    add-int/lit8 v13, v13, 0x1

    goto :goto_b6

    .line 1879
    .end local v13    # "j":I
    :cond_c3
    add-int/lit8 v0, v0, 0x1

    goto :goto_b2

    .line 1889
    .end local v0    # "i":I
    :cond_c6
    if-eqz v4, :cond_113

    .line 1890
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_c9
    array-length v13, v4

    if-ge v0, v13, :cond_113

    .line 1891
    const/4 v13, 0x0

    .line 1892
    .local v13, "bEmpty":Z
    const/4 v14, 0x0

    .line 1895
    .local v14, "bExist":Z
    const/4 v15, 0x0

    .local v15, "k":I
    :goto_cf
    if-ge v15, v9, :cond_df

    .line 1896
    aget v6, v12, v15

    aget v3, v4, v0

    if-ne v6, v3, :cond_d9

    .line 1897
    const/4 v14, 0x1

    .line 1898
    goto :goto_df

    .line 1895
    :cond_d9
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v3, p2

    const/4 v6, 0x0

    goto :goto_cf

    .line 1902
    .end local v15    # "k":I
    :cond_df
    :goto_df
    const/4 v3, 0x1

    if-ne v14, v3, :cond_ea

    .line 1903
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v6, "moveContactFromGroupsToGroups the adn isalready in the group."

    invoke-static {v3, v6}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1905
    goto :goto_10d

    .line 1909
    :cond_ea
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_eb
    if-ge v3, v9, :cond_101

    .line 1910
    aget v6, v12, v3

    if-eqz v6, :cond_fb

    aget v6, v12, v3

    const/16 v15, 0xff

    if-ne v6, v15, :cond_f8

    goto :goto_fb

    .line 1909
    :cond_f8
    add-int/lit8 v3, v3, 0x1

    goto :goto_eb

    .line 1911
    :cond_fb
    :goto_fb
    const/4 v13, 0x1

    .line 1912
    aget v6, v4, v0

    aput v6, v12, v3

    .line 1913
    nop

    .line 1917
    .end local v3    # "j":I
    :cond_101
    if-nez v13, :cond_10d

    .line 1918
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v6, "moveContactFromGroupsToGroups no empty to add."

    invoke-static {v3, v6}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1919
    monitor-exit v7

    const/4 v3, 0x0

    return v3

    .line 1890
    .end local v13    # "bEmpty":Z
    .end local v14    # "bExist":Z
    :cond_10d
    :goto_10d
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v3, p2

    const/4 v6, 0x0

    goto :goto_c9

    .line 1924
    .end local v0    # "i":I
    :cond_113
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1925
    const/16 v3, 0xc

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    .line 1924
    invoke-virtual {v0, v2, v12, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->writeUPBGrpEntry(I[ILandroid/os/Message;)V
    :try_end_11e
    .catchall {:try_start_1d .. :try_end_11e} :catchall_155

    .line 1927
    :try_start_11e
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_123
    .catch Ljava/lang/InterruptedException; {:try_start_11e .. :try_end_123} :catch_124
    .catchall {:try_start_11e .. :try_end_123} :catchall_155

    .line 1930
    goto :goto_12c

    .line 1928
    :catch_124
    move-exception v0

    .line 1929
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_125
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v6, "Interrupted Exception in moveContactFromGroupsToGroups"

    invoke-static {v3, v6}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1932
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_12c
    iget v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    if-nez v0, :cond_153

    .line 1933
    const/4 v5, 0x1

    .line 1934
    add-int/lit8 v0, v2, -0x1

    invoke-direct {v1, v0, v2, v12}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updatePhoneAdnRecordWithGrpByIndex(II[I)V

    .line 1935
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "moveContactFromGroupsToGroups the adn index is "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1936
    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getRecId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1935
    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1937
    const/4 v0, -0x1

    iput v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    .line 1940
    .end local v8    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v9    # "grpMaxCount":I
    .end local v10    # "grpCount":I
    .end local v11    # "grpIds":Ljava/lang/String;
    .end local v12    # "grpIdIntArray":[I
    :cond_153
    monitor-exit v7

    .line 1941
    return v5

    .line 1940
    :catchall_155
    move-exception v0

    monitor-exit v7
    :try_end_157
    .catchall {:try_start_125 .. :try_end_157} :catchall_155

    throw v0

    .line 1843
    :cond_158
    :goto_158
    const-string v0, "MtkUsimPhoneBookManager"

    const-string v3, "moveContactFromGroupsToGroups no records or invalid index."

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1844
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist readEFLinearRecordSize(I)[I
    .registers 9
    .param p1, "fileId"    # I

    .line 3679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "readEFLinearRecordSize fileid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3680
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",recordNum:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadEFLinerRecordSizeNum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3679
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3683
    new-instance v0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;-><init>()V

    .line 3684
    .local v0, "getSizeRequest":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;
    monitor-enter v0

    .line 3685
    :try_start_32
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mBaseHandler:Landroid/os/Handler;

    const/16 v2, 0x3e8

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 3686
    .local v1, "msg":Landroid/os/Message;
    iput p1, v1, Landroid/os/Message;->arg1:I

    .line 3687
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    const/4 v3, 0x1

    if-eqz v2, :cond_4f

    .line 3689
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadEFLinerRecordSizeNum:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadEFLinerRecordSizeNum:I

    .line 3690
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {v2, p1, v1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->getEFLinearRecordSize(ILandroid/os/Message;)V

    .line 3691
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->waitForResult(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;)V

    goto :goto_56

    .line 3693
    :cond_4f
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v4, "readEFLinearRecordSize-IccFileHandler is null"

    invoke-static {v2, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3696
    :goto_56
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    if-eqz v2, :cond_5f

    .line 3697
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadEFLinerRecordSizeNum:I

    sub-int/2addr v2, v3

    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadEFLinerRecordSizeNum:I

    .line 3700
    :cond_5f
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRecordSize:Landroid/util/SparseArray;

    if-eqz v2, :cond_6c

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRecordSize:Landroid/util/SparseArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    goto :goto_6d

    :cond_6c
    const/4 v2, 0x0

    .line 3702
    .local v2, "recordSize":[I
    :goto_6d
    if-eqz v2, :cond_c2

    .line 3703
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "readEFLinearRecordSize fileid:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 3704
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",len:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x0

    aget v5, v2, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",total:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v3, v2, v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",count:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x2

    aget v4, v2, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",recordNum:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mReadEFLinerRecordSizeNum:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 3703
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    goto :goto_e8

    .line 3708
    :cond_c2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "readEFLinearRecordSize fileid:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 3709
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",recordSize: null"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 3708
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3712
    :goto_e8
    monitor-exit v0

    return-object v2

    .line 3713
    .end local v1    # "msg":Landroid/os/Message;
    .end local v2    # "recordSize":[I
    :catchall_ea
    move-exception v1

    monitor-exit v0
    :try_end_ec
    .catchall {:try_start_32 .. :try_end_ec} :catchall_ea

    throw v1
.end method

.method public declared-synchronized blacklist removeContactFromGroup(II)Z
    .registers 15
    .param p1, "adnIndex"    # I
    .param p2, "grpIndex"    # I

    monitor-enter p0

    .line 1714
    const/4 v0, 0x0

    .line 1716
    .local v0, "ret":Z
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeContactFromGroup begin adnIndex is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to grp "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1718
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    const/4 v2, 0x0

    if-eqz v1, :cond_113

    if-lez p1, :cond_113

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-le p1, v1, :cond_33

    goto/16 :goto_113

    .line 1723
    :cond_33
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_36
    .catchall {:try_start_2 .. :try_end_36} :catchall_11c

    .line 1727
    :try_start_36
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    add-int/lit8 v4, p1, -0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_40
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_36 .. :try_end_40} :catch_e2
    .catchall {:try_start_36 .. :try_end_40} :catchall_e0

    .line 1733
    .local v3, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 1735
    if-eqz v3, :cond_bd

    .line 1736
    :try_start_43
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getGrpIds()Ljava/lang/String;

    move-result-object v4

    .line 1737
    .local v4, "grpList":Ljava/lang/String;
    if-nez v4, :cond_53

    .line 1738
    const-string v5, "MtkUsimPhoneBookManager"

    const-string v6, " the adn is not in any group. "

    invoke-static {v5, v6}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1739
    monitor-exit v1
    :try_end_51
    .catchall {:try_start_43 .. :try_end_51} :catchall_110

    monitor-exit p0

    return v2

    .line 1742
    :cond_53
    :try_start_53
    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1743
    .local v5, "grpIds":[Ljava/lang/String;
    const/4 v6, 0x0

    .line 1744
    .local v6, "bExist":Z
    const/4 v7, -0x1

    .line 1745
    .local v7, "nOrder":I
    array-length v8, v5

    new-array v8, v8, [I

    .line 1747
    .local v8, "grpIdArray":[I
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_5f
    array-length v10, v5

    if-ge v9, v10, :cond_89

    .line 1748
    aget-object v10, v5, v9

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    aput v10, v8, v9

    .line 1749
    aget v10, v8, v9

    if-ne p2, v10, :cond_86

    .line 1750
    const/4 v6, 0x1

    .line 1751
    move v7, v9

    .line 1752
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " removeContactFromGroup the adn is in the group. i is "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {p0, v10}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1747
    :cond_86
    add-int/lit8 v9, v9, 0x1

    goto :goto_5f

    .line 1756
    .end local v9    # "i":I
    :cond_89
    if-eqz v6, :cond_b6

    if-ltz v7, :cond_b6

    .line 1757
    aput v2, v8, v7

    .line 1758
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1759
    const/16 v9, 0xc

    invoke-virtual {p0, v9}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v9

    .line 1758
    invoke-virtual {v2, p1, v8, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->writeUPBGrpEntry(I[ILandroid/os/Message;)V
    :try_end_9a
    .catchall {:try_start_53 .. :try_end_9a} :catchall_110

    .line 1761
    :try_start_9a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_9f
    .catch Ljava/lang/InterruptedException; {:try_start_9a .. :try_end_9f} :catch_a0
    .catchall {:try_start_9a .. :try_end_9f} :catchall_110

    .line 1764
    goto :goto_a8

    .line 1762
    :catch_a0
    move-exception v2

    .line 1763
    .local v2, "e":Ljava/lang/InterruptedException;
    :try_start_a1
    const-string v9, "MtkUsimPhoneBookManager"

    const-string v10, "Interrupted Exception in removeContactFromGroup"

    invoke-static {v9, v10}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1766
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_a8
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    if-nez v2, :cond_bd

    .line 1767
    const/4 v0, 0x1

    .line 1768
    add-int/lit8 v2, p1, -0x1

    invoke-direct {p0, v2, p1, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updatePhoneAdnRecordWithGrpByIndex(II[I)V

    .line 1769
    const/4 v2, -0x1

    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    goto :goto_bd

    .line 1773
    :cond_b6
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v9, " removeContactFromGroup the adn is not in the group. "

    invoke-static {v2, v9}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_bd
    .catchall {:try_start_a1 .. :try_end_bd} :catchall_110

    .line 1776
    .end local v3    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v4    # "grpList":Ljava/lang/String;
    .end local v5    # "grpIds":[Ljava/lang/String;
    .end local v6    # "bExist":Z
    .end local v7    # "nOrder":I
    .end local v8    # "grpIdArray":[I
    :cond_bd
    :goto_bd
    :try_start_bd
    monitor-exit v1
    :try_end_be
    .catchall {:try_start_bd .. :try_end_be} :catchall_e0

    .line 1777
    :try_start_be
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeContactFromGroup end adnIndex is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to grp "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V
    :try_end_de
    .catchall {:try_start_be .. :try_end_de} :catchall_11c

    .line 1778
    monitor-exit p0

    return v0

    .line 1776
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :catchall_e0
    move-exception v2

    goto :goto_111

    .line 1728
    :catch_e2
    move-exception v3

    .line 1729
    .local v3, "e":Ljava/lang/IndexOutOfBoundsException;
    :try_start_e3
    const-string v4, "MtkUsimPhoneBookManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "removeContactFromGroup: mPhoneBookRecords IndexOutOfBoundsException mPhoneBookRecords.size() is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 1731
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "index is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, p1, -0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1729
    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1732
    monitor-exit v1
    :try_end_10e
    .catchall {:try_start_e3 .. :try_end_10e} :catchall_110

    monitor-exit p0

    return v2

    .line 1776
    .end local v3    # "e":Ljava/lang/IndexOutOfBoundsException;
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :catchall_110
    move-exception v2

    :goto_111
    :try_start_111
    monitor-exit v1
    :try_end_112
    .catchall {:try_start_111 .. :try_end_112} :catchall_e0

    :try_start_112
    throw v2

    .line 1719
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :cond_113
    :goto_113
    const-string v1, "MtkUsimPhoneBookManager"

    const-string v3, "removeContactFromGroup no records or invalid index."

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11a
    .catchall {:try_start_112 .. :try_end_11a} :catchall_11c

    .line 1720
    monitor-exit p0

    return v2

    .line 1713
    .end local v0    # "ret":Z
    .end local p1    # "adnIndex":I
    .end local p2    # "grpIndex":I
    :catchall_11c
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public blacklist removeContactGroup(I)Z
    .registers 12
    .param p1, "adnIndex"    # I

    .line 1950
    const/4 v0, 0x0

    .line 1952
    .local v0, "ret":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeContactsGroup adnIndex is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1954
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    if-eqz v1, :cond_f5

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_25

    goto/16 :goto_f5

    .line 1958
    :cond_25
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1962
    const/4 v2, 0x0

    :try_start_29
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    add-int/lit8 v4, p1, -0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_33
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_29 .. :try_end_33} :catch_c6
    .catchall {:try_start_29 .. :try_end_33} :catchall_c4

    .line 1968
    .local v3, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 1970
    if-nez v3, :cond_38

    .line 1971
    :try_start_36
    monitor-exit v1

    return v0

    .line 1974
    :cond_38
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "removeContactsGroup rec is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1976
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getGrpIds()Ljava/lang/String;

    move-result-object v4

    .line 1978
    .local v4, "grpList":Ljava/lang/String;
    if-nez v4, :cond_56

    .line 1979
    monitor-exit v1

    return v0

    .line 1982
    :cond_56
    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1983
    .local v5, "grpIds":[Ljava/lang/String;
    const/4 v6, 0x0

    .line 1985
    .local v6, "hasGroup":Z
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_5e
    array-length v8, v5

    if-ge v7, v8, :cond_72

    .line 1986
    aget-object v8, v5, v7

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 1987
    .local v8, "value":I
    if-lez v8, :cond_6f

    const/16 v9, 0xff

    if-ge v8, v9, :cond_6f

    .line 1988
    const/4 v6, 0x1

    .line 1989
    goto :goto_72

    .line 1985
    .end local v8    # "value":I
    :cond_6f
    add-int/lit8 v7, v7, 0x1

    goto :goto_5e

    .line 1993
    .end local v7    # "i":I
    :cond_72
    :goto_72
    if-eqz v6, :cond_c2

    .line 1994
    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    new-array v8, v2, [I

    .line 1995
    const/16 v9, 0xc

    invoke-virtual {p0, v9}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v9

    .line 1994
    invoke-virtual {v7, p1, v8, v9}, Lcom/mediatek/internal/telephony/MtkRIL;->writeUPBGrpEntry(I[ILandroid/os/Message;)V
    :try_end_81
    .catchall {:try_start_36 .. :try_end_81} :catchall_c4

    .line 1998
    :try_start_81
    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v7}, Ljava/lang/Object;->wait()V
    :try_end_86
    .catch Ljava/lang/InterruptedException; {:try_start_81 .. :try_end_86} :catch_87
    .catchall {:try_start_81 .. :try_end_86} :catchall_c4

    .line 2001
    goto :goto_8f

    .line 1999
    :catch_87
    move-exception v7

    .line 2000
    .local v7, "e":Ljava/lang/InterruptedException;
    :try_start_88
    const-string v8, "MtkUsimPhoneBookManager"

    const-string v9, "Interrupted Exception in removeContactGroup"

    invoke-static {v8, v9}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2003
    .end local v7    # "e":Ljava/lang/InterruptedException;
    :goto_8f
    iget v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    if-nez v7, :cond_c2

    .line 2004
    const/4 v0, 0x1

    .line 2005
    array-length v7, v5

    new-array v7, v7, [I

    .line 2007
    .local v7, "grpIdArray":[I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_98
    array-length v9, v5

    if-ge v8, v9, :cond_a0

    .line 2008
    aput v2, v7, v8

    .line 2007
    add-int/lit8 v8, v8, 0x1

    goto :goto_98

    .line 2010
    .end local v8    # "i":I
    :cond_a0
    add-int/lit8 v2, p1, -0x1

    invoke-direct {p0, v2, p1, v7}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updatePhoneAdnRecordWithGrpByIndex(II[I)V

    .line 2011
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " removeContactGroup the adn index is "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2012
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getRecId()I

    move-result v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2011
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2013
    const/4 v2, -0x1

    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    .line 2016
    .end local v7    # "grpIdArray":[I
    :cond_c2
    monitor-exit v1

    return v0

    .line 2017
    .end local v3    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v4    # "grpList":Ljava/lang/String;
    .end local v5    # "grpIds":[Ljava/lang/String;
    .end local v6    # "hasGroup":Z
    :catchall_c4
    move-exception v2

    goto :goto_f3

    .line 1963
    :catch_c6
    move-exception v3

    .line 1964
    .local v3, "e":Ljava/lang/IndexOutOfBoundsException;
    const-string v4, "MtkUsimPhoneBookManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "removeContactGroup: mPhoneBookRecords IndexOutOfBoundsException mPhoneBookRecords.size() is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 1966
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "index is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, p1, -0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1964
    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1967
    monitor-exit v1

    return v2

    .line 2017
    .end local v3    # "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_f3
    monitor-exit v1
    :try_end_f4
    .catchall {:try_start_88 .. :try_end_f4} :catchall_c4

    throw v2

    .line 1955
    :cond_f5
    :goto_f5
    return v0
.end method

.method public blacklist removeUsimAasById(II)Z
    .registers 15
    .param p1, "index"    # I
    .param p2, "pbrIndex"    # I

    .line 2771
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "removeUsimAasById by id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",pbrIndex "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mPbrNeedNotify "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2774
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->loadAasFiles()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_34

    return v1

    .line 2776
    :cond_34
    move v0, p1

    .line 2777
    .local v0, "aasIndex":I
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v2, v2, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 2779
    .local v2, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-eqz v2, :cond_fd

    const/16 v3, 0xc7

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_4b

    goto/16 :goto_fd

    .line 2784
    :cond_4b
    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    invoke-virtual {v3}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v3

    .line 2785
    .local v3, "efid":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "removeUsimAasById result,efid:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2787
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    if-eqz v4, :cond_f5

    .line 2788
    const/16 v4, 0xa

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 2789
    .local v4, "msg":Landroid/os/Message;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimAasMaxNameLen()I

    move-result v5

    .line 2790
    .local v5, "len":I
    new-array v6, v5, [B

    .line 2792
    .local v6, "aasString":[B
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_7c
    if-ge v7, v5, :cond_84

    .line 2793
    const/4 v8, -0x1

    aput-byte v8, v6, v7

    .line 2792
    add-int/lit8 v7, v7, 0x1

    goto :goto_7c

    .line 2796
    .end local v7    # "i":I
    :cond_84
    iget-object v7, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasLock:Ljava/lang/Object;

    monitor-enter v7

    .line 2798
    :try_start_87
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v9, 0x3

    const/4 v10, 0x1

    invoke-virtual {v8, v9, v10, v0, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->deleteUPBEntry(IIILandroid/os/Message;)V
    :try_end_8e
    .catchall {:try_start_87 .. :try_end_8e} :catchall_f2

    .line 2800
    :try_start_8e
    iget-object v8, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasLock:Ljava/lang/Object;

    invoke-virtual {v8}, Ljava/lang/Object;->wait()V
    :try_end_93
    .catch Ljava/lang/InterruptedException; {:try_start_8e .. :try_end_93} :catch_94
    .catchall {:try_start_8e .. :try_end_93} :catchall_f2

    .line 2803
    goto :goto_9c

    .line 2801
    :catch_94
    move-exception v8

    .line 2802
    .local v8, "e":Ljava/lang/InterruptedException;
    :try_start_95
    const-string v9, "MtkUsimPhoneBookManager"

    const-string v11, "Interrupted Exception in removesimAasById"

    invoke-static {v9, v11}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2804
    .end local v8    # "e":Ljava/lang/InterruptedException;
    :goto_9c
    monitor-exit v7
    :try_end_9d
    .catchall {:try_start_95 .. :try_end_9d} :catchall_f2

    .line 2806
    iget-object v7, v4, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v7, Landroid/os/AsyncResult;

    .line 2808
    .local v7, "ar":Landroid/os/AsyncResult;
    if-eqz v7, :cond_c3

    iget-object v8, v7, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v8, :cond_a8

    goto :goto_c3

    .line 2818
    :cond_a8
    const-string v8, "MtkUsimPhoneBookManager"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "removeUsimAasById exception "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v7, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2819
    return v1

    .line 2809
    :cond_c3
    :goto_c3
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    .line 2810
    .local v1, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-eqz v1, :cond_ec

    .line 2811
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "remove aas done "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    add-int/lit8 v9, v0, -0x1

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2812
    add-int/lit8 v8, v0, -0x1

    const/4 v9, 0x0

    invoke-virtual {v1, v8, v9}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_f1

    .line 2814
    :cond_ec
    const-string v8, "remove aas mAasForAnr is null "

    invoke-direct {p0, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2816
    :goto_f1
    return v10

    .line 2804
    .end local v1    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v7    # "ar":Landroid/os/AsyncResult;
    :catchall_f2
    move-exception v1

    :try_start_f3
    monitor-exit v7
    :try_end_f4
    .catchall {:try_start_f3 .. :try_end_f4} :catchall_f2

    throw v1

    .line 2822
    .end local v4    # "msg":Landroid/os/Message;
    .end local v5    # "len":I
    .end local v6    # "aasString":[B
    :cond_f5
    const-string v4, "MtkUsimPhoneBookManager"

    const-string v5, "removeUsimAasById-IccFileHandler is null"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2823
    return v1

    .line 2780
    .end local v3    # "efid":I
    :cond_fd
    :goto_fd
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "removeUsimAasById-PBR have no AAS EF file"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2781
    return v1
.end method

.method public declared-synchronized blacklist removeUsimGroupById(I)Z
    .registers 9
    .param p1, "nGasId"    # I

    monitor-enter p0

    .line 1464
    const/4 v0, 0x0

    .line 1466
    .local v0, "ret":Z
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeUsimGroupById nGasId is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1468
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_af

    .line 1469
    :try_start_1b
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;
    :try_end_1d
    .catchall {:try_start_1b .. :try_end_1d} :catchall_ac

    if-eqz v2, :cond_8c

    :try_start_1f
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le p1, v2, :cond_28

    goto :goto_8c

    .line 1472
    :cond_28
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    add-int/lit8 v3, p1, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/phb/UsimGroup;

    .line 1474
    .local v2, "uGas":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    if-eqz v2, :cond_4e

    .line 1475
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " removeUsimGroupById index is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->getRecordIndex()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1478
    :cond_4e
    if-eqz v2, :cond_82

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->getAlphaTag()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_82

    .line 1479
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1480
    const/16 v4, 0xd

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 1479
    const/4 v5, 0x4

    const/4 v6, 0x0

    invoke-virtual {v3, v5, v6, p1, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->deleteUPBEntry(IIILandroid/os/Message;)V
    :try_end_63
    .catchall {:try_start_1f .. :try_end_63} :catchall_8a

    .line 1483
    :try_start_63
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->wait()V
    :try_end_68
    .catch Ljava/lang/InterruptedException; {:try_start_63 .. :try_end_68} :catch_69
    .catchall {:try_start_63 .. :try_end_68} :catchall_8a

    .line 1486
    goto :goto_71

    .line 1484
    :catch_69
    move-exception v3

    .line 1485
    .local v3, "e":Ljava/lang/InterruptedException;
    :try_start_6a
    const-string v4, "MtkUsimPhoneBookManager"

    const-string v5, "Interrupted Exception in removeUsimGroupById"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1488
    .end local v3    # "e":Ljava/lang/InterruptedException;
    :goto_71
    iget v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    if-nez v3, :cond_93

    .line 1489
    const/4 v0, 0x1

    .line 1490
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->setAlphaTag(Ljava/lang/String;)V

    .line 1491
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    add-int/lit8 v4, p1, -0x1

    invoke-virtual {v3, v4, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_93

    .line 1494
    :cond_82
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "removeUsimGroupById fail: this gas doesn\'t exist "

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_89
    .catchall {:try_start_6a .. :try_end_89} :catchall_8a

    goto :goto_93

    .line 1497
    .end local v2    # "uGas":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    :catchall_8a
    move-exception v2

    goto :goto_ad

    .line 1470
    :cond_8c
    :goto_8c
    :try_start_8c
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v3, "removeUsimGroupById fail "

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1497
    :cond_93
    :goto_93
    monitor-exit v1
    :try_end_94
    .catchall {:try_start_8c .. :try_end_94} :catchall_ac

    .line 1498
    :try_start_94
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeUsimGroupById result is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V
    :try_end_aa
    .catchall {:try_start_94 .. :try_end_aa} :catchall_af

    .line 1499
    monitor-exit p0

    return v0

    .line 1497
    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :catchall_ac
    move-exception v2

    :goto_ad
    :try_start_ad
    monitor-exit v1
    :try_end_ae
    .catchall {:try_start_ad .. :try_end_ae} :catchall_ac

    :try_start_ae
    throw v2
    :try_end_af
    .catchall {:try_start_ae .. :try_end_af} :catchall_af

    .line 1463
    .end local v0    # "ret":Z
    .end local p1    # "nGasId":I
    :catchall_af
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public blacklist reset()V
    .registers 5

    .line 242
    invoke-super {p0}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager;->reset()V

    .line 245
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 246
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    .line 248
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mIsReset:Z

    .line 249
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 250
    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    .line 251
    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mExt1FileList:Ljava/util/ArrayList;

    .line 252
    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailInfo:[I

    .line 253
    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mSneInfo:[I

    .line 254
    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrInfo:Ljava/util/ArrayList;

    .line 255
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1e
    const/16 v2, 0x8

    const/4 v3, -0x1

    if-ge v1, v2, :cond_2a

    .line 256
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    aput v3, v2, v1

    .line 255
    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    .line 258
    .end local v1    # "i":I
    :cond_2a
    iput v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mEmailRecordSize:I

    .line 259
    iput v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAnrRecordSize:I

    .line 260
    iput v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbDone:I

    .line 261
    iput-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnRecordSize:[I

    .line 262
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshEmailInfo:Z

    .line 263
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAnrInfo:Z

    .line 264
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAdnInfo:Z

    .line 265
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 266
    :try_start_3c
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 267
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_3c .. :try_end_42} :catchall_5d

    .line 268
    iput v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    .line 269
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reset finished, mPbrNeedNotify = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 270
    return-void

    .line 267
    :catchall_5d
    move-exception v1

    :try_start_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_5d

    throw v1
.end method

.method public blacklist updateAdnAas(II)Z
    .registers 8
    .param p1, "adnIndex"    # I
    .param p2, "aasIndex"    # I

    .line 2971
    add-int/lit8 v0, p1, -0x1

    iget v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    div-int/2addr v0, v1

    .line 2972
    .local v0, "pbrRecNum":I
    add-int/lit8 v1, p1, -0x1

    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    rem-int/2addr v1, v2

    .line 2976
    .local v1, "index":I
    :try_start_a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    add-int/lit8 v3, p1, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_14
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_a .. :try_end_14} :catch_28

    .line 2982
    .local v2, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 2984
    invoke-virtual {v2, p2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setAasIndex(I)V

    .line 2986
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_19
    const/4 v4, 0x3

    if-ge v3, v4, :cond_26

    .line 2987
    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAdditionalNumber(I)Ljava/lang/String;

    move-result-object v4

    .line 2988
    .local v4, "anr":Ljava/lang/String;
    invoke-virtual {p0, v4, p1, v3, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updateAnrByAdnIndex(Ljava/lang/String;IILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)V

    .line 2986
    .end local v4    # "anr":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    .line 2991
    .end local v3    # "i":I
    :cond_26
    const/4 v3, 0x1

    return v3

    .line 2977
    .end local v2    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :catch_28
    move-exception v2

    .line 2978
    .local v2, "e":Ljava/lang/IndexOutOfBoundsException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateADNAAS: mPhoneBookRecords IndexOutOfBoundsException mPhoneBookRecords.size() is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 2980
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "index is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v4, p1, -0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2978
    const-string v4, "MtkUsimPhoneBookManager"

    invoke-static {v4, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2981
    const/4 v3, 0x0

    return v3
.end method

.method public blacklist updateAnrByAdnIndex(Ljava/lang/String;IILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)V
    .registers 31
    .param p1, "anr"    # Ljava/lang/String;
    .param p2, "adnIndex"    # I
    .param p3, "anrIndex"    # I
    .param p4, "oldAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 2151
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v11, p2

    move/from16 v12, p3

    move-object/from16 v13, p4

    add-int/lit8 v0, v11, -0x1

    iget v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    div-int v14, v0, v3

    .line 2152
    .local v14, "pbrRecNum":I
    add-int/lit8 v0, v11, -0x1

    iget v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    rem-int v15, v0, v3

    .line 2154
    .local v15, "anrRecNum":I
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    if-eqz v0, :cond_18b

    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_24

    goto/16 :goto_18b

    .line 2158
    :cond_24
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v10, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 2160
    .local v10, "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-nez v10, :cond_36

    .line 2161
    const-string v0, "updateAnrByAdnIndex: No anr tag in pbr record 0"

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2162
    return-void

    .line 2165
    :cond_36
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    if-eqz v0, :cond_181

    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_46

    move-object/from16 v20, v10

    goto/16 :goto_183

    .line 2170
    :cond_46
    const/16 v0, 0xc4

    invoke-virtual {v10, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 2172
    .local v9, "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-nez v9, :cond_57

    .line 2173
    const-string v0, "updateAnrByAdnIndex no efFile"

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2174
    return-void

    .line 2177
    :cond_57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateAnrByAdnIndex begin effile "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2179
    const/4 v0, 0x0

    .line 2180
    .local v0, "oldAnr":Ljava/lang/String;
    const/4 v3, 0x0

    .line 2182
    .local v3, "oldAas":I
    if-eqz v13, :cond_7e

    .line 2183
    invoke-virtual {v13, v12}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAdditionalNumber(I)Ljava/lang/String;

    move-result-object v0

    .line 2184
    invoke-virtual/range {p4 .. p4}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAasIndex()I

    move-result v3

    move-object/from16 v16, v0

    move/from16 v17, v3

    goto :goto_82

    .line 2182
    :cond_7e
    move-object/from16 v16, v0

    move/from16 v17, v3

    .line 2190
    .end local v0    # "oldAnr":Ljava/lang/String;
    .end local v3    # "oldAas":I
    .local v16, "oldAnr":Ljava/lang/String;
    .local v17, "oldAas":I
    :goto_82
    :try_start_82
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    add-int/lit8 v3, v11, -0x1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :try_end_8c
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_82 .. :try_end_8c} :catch_152

    move-object/from16 v18, v0

    .line 2196
    .local v18, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    nop

    .line 2198
    invoke-virtual/range {v18 .. v18}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getAasIndex()I

    move-result v8

    .line 2199
    .local v8, "aas":I
    const/16 v0, 0x9

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    .line 2201
    .local v7, "msg":Landroid/os/Message;
    iget-object v6, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 2202
    const/4 v0, 0x0

    if-eqz v2, :cond_f3

    :try_start_9f
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_b0

    move-object/from16 v22, v6

    move-object/from16 v23, v7

    move/from16 v24, v8

    move-object/from16 v25, v9

    move-object/from16 v20, v10

    goto :goto_fd

    .line 2212
    :cond_b0
    invoke-direct {v1, v2, v8}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->buildAnrRecordOptmz(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    move-object/from16 v19, v3

    .line 2213
    .local v19, "param":[Ljava/lang/String;
    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    add-int/lit8 v5, v12, 0x1

    aget-object v0, v19, v0

    const/4 v4, 0x1

    aget-object v20, v19, v4

    const/4 v4, 0x2

    aget-object v21, v19, v4
    :try_end_c2
    .catchall {:try_start_9f .. :try_end_c2} :catchall_e3

    const/4 v4, 0x0

    move-object/from16 v22, v6

    move/from16 v6, p2

    move-object/from16 v23, v7

    .end local v7    # "msg":Landroid/os/Message;
    .local v23, "msg":Landroid/os/Message;
    move-object v7, v0

    move/from16 v24, v8

    .end local v8    # "aas":I
    .local v24, "aas":I
    move-object/from16 v8, v20

    move-object/from16 v25, v9

    .end local v9    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .local v25, "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    move-object/from16 v9, v21

    move-object/from16 v20, v10

    .end local v10    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .local v20, "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    move-object/from16 v10, v23

    :try_start_d6
    invoke-virtual/range {v3 .. v10}, Lcom/mediatek/internal/telephony/MtkRIL;->editUPBEntry(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    :try_end_d9
    .catchall {:try_start_d6 .. :try_end_d9} :catchall_dc

    move-object/from16 v5, v23

    goto :goto_113

    .line 2221
    .end local v19    # "param":[Ljava/lang/String;
    :catchall_dc
    move-exception v0

    move-object/from16 v5, v23

    move-object/from16 v3, v25

    goto/16 :goto_150

    .end local v20    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v23    # "msg":Landroid/os/Message;
    .end local v24    # "aas":I
    .end local v25    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v7    # "msg":Landroid/os/Message;
    .restart local v8    # "aas":I
    .restart local v9    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v10    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    :catchall_e3
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v23, v7

    move/from16 v24, v8

    move-object/from16 v25, v9

    move-object/from16 v20, v10

    move-object/from16 v5, v23

    move-object/from16 v3, v25

    .end local v7    # "msg":Landroid/os/Message;
    .end local v8    # "aas":I
    .end local v9    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v10    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .restart local v20    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .restart local v23    # "msg":Landroid/os/Message;
    .restart local v24    # "aas":I
    .restart local v25    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    goto :goto_150

    .line 2202
    .end local v20    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v23    # "msg":Landroid/os/Message;
    .end local v24    # "aas":I
    .end local v25    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v7    # "msg":Landroid/os/Message;
    .restart local v8    # "aas":I
    .restart local v9    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v10    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    :cond_f3
    move-object/from16 v22, v6

    move-object/from16 v23, v7

    move/from16 v24, v8

    move-object/from16 v25, v9

    move-object/from16 v20, v10

    .line 2203
    .end local v7    # "msg":Landroid/os/Message;
    .end local v8    # "aas":I
    .end local v9    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v10    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .restart local v20    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .restart local v23    # "msg":Landroid/os/Message;
    .restart local v24    # "aas":I
    .restart local v25    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :goto_fd
    if-eqz v16, :cond_149

    :try_start_ff
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_10a

    move-object/from16 v5, v23

    move-object/from16 v3, v25

    goto :goto_14d

    .line 2206
    :cond_10a
    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;
    :try_end_10c
    .catchall {:try_start_ff .. :try_end_10c} :catchall_143

    add-int/lit8 v4, v12, 0x1

    move-object/from16 v5, v23

    .end local v23    # "msg":Landroid/os/Message;
    .local v5, "msg":Landroid/os/Message;
    :try_start_110
    invoke-virtual {v3, v0, v4, v11, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->deleteUPBEntry(IIILandroid/os/Message;)V
    :try_end_113
    .catchall {:try_start_110 .. :try_end_113} :catchall_13f

    .line 2217
    :goto_113
    :try_start_113
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_118
    .catch Ljava/lang/InterruptedException; {:try_start_113 .. :try_end_118} :catch_11d
    .catchall {:try_start_113 .. :try_end_118} :catchall_119

    .line 2220
    goto :goto_125

    .line 2221
    :catchall_119
    move-exception v0

    move-object/from16 v3, v25

    goto :goto_150

    .line 2218
    :catch_11d
    move-exception v0

    .line 2219
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_11e
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "Interrupted Exception in updateAnrByAdnIndexOptmz"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2221
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_125
    monitor-exit v22
    :try_end_126
    .catchall {:try_start_11e .. :try_end_126} :catchall_13f

    .line 2222
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateAnrByAdnIndex end effile "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v3, v25

    .end local v25    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .local v3, "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2223
    return-void

    .line 2221
    .end local v3    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v25    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :catchall_13f
    move-exception v0

    move-object/from16 v3, v25

    .end local v25    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v3    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    goto :goto_150

    .end local v3    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v5    # "msg":Landroid/os/Message;
    .restart local v23    # "msg":Landroid/os/Message;
    .restart local v25    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :catchall_143
    move-exception v0

    move-object/from16 v5, v23

    move-object/from16 v3, v25

    .end local v23    # "msg":Landroid/os/Message;
    .end local v25    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v3    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v5    # "msg":Landroid/os/Message;
    goto :goto_150

    .line 2203
    .end local v3    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v5    # "msg":Landroid/os/Message;
    .restart local v23    # "msg":Landroid/os/Message;
    .restart local v25    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    :cond_149
    move-object/from16 v5, v23

    move-object/from16 v3, v25

    .line 2204
    .end local v23    # "msg":Landroid/os/Message;
    .end local v25    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v3    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v5    # "msg":Landroid/os/Message;
    :goto_14d
    :try_start_14d
    monitor-exit v22

    return-void

    .line 2221
    :catchall_14f
    move-exception v0

    :goto_150
    monitor-exit v22
    :try_end_151
    .catchall {:try_start_14d .. :try_end_151} :catchall_14f

    throw v0

    .line 2191
    .end local v3    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v5    # "msg":Landroid/os/Message;
    .end local v18    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v20    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .end local v24    # "aas":I
    .restart local v9    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v10    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    :catch_152
    move-exception v0

    move-object v3, v9

    move-object/from16 v20, v10

    .line 2192
    .end local v9    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v10    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    .restart local v3    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .restart local v20    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    const-string v4, "MtkUsimPhoneBookManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateAnrByAdnIndexOptmz: mPhoneBookRecords IndexOutOfBoundsException size() is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 2193
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "index is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, v11, -0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2192
    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2195
    return-void

    .line 2165
    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    .end local v3    # "anrFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v16    # "oldAnr":Ljava/lang/String;
    .end local v17    # "oldAas":I
    .end local v20    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .restart local v10    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    :cond_181
    move-object/from16 v20, v10

    .line 2166
    .end local v10    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    .restart local v20    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    :goto_183
    const-string v0, "MtkUsimPhoneBookManager"

    const-string v3, "updateAnrByAdnIndex: mPhoneBookRecords is empty"

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2167
    return-void

    .line 2155
    .end local v20    # "fileIds":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    :cond_18b
    :goto_18b
    return-void
.end method

.method public blacklist updateContactToGroups(I[I)Z
    .registers 12
    .param p1, "adnIndex"    # I
    .param p2, "grpIdList"    # [I

    .line 1782
    const/4 v0, 0x0

    .line 1784
    .local v0, "ret":Z
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    const/4 v2, 0x0

    if-eqz v1, :cond_120

    if-lez p1, :cond_120

    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    .line 1785
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gt p1, v1, :cond_120

    if-nez p2, :cond_14

    goto/16 :goto_120

    .line 1790
    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateContactToGroups begin grpIdList is "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " to grp list count "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1793
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1794
    :try_start_38
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    add-int/lit8 v4, p1, -0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 1796
    .local v3, "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    if-eqz v3, :cond_fa

    .line 1797
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " updateContactToGroups the adn index is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getRecId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " old grpList is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1798
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getGrpIds()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1797
    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1800
    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mUpbCap:[I

    const/4 v5, 0x7

    aget v4, v4, v5

    .line 1802
    .local v4, "grpCount":I
    array-length v5, p2

    if-le v5, v4, :cond_7d

    .line 1803
    const-string v5, "MtkUsimPhoneBookManager"

    const-string v6, "updateContactToGroups length of grpIdList > grpCount."

    invoke-static {v5, v6}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1804
    monitor-exit v1

    return v2

    .line 1807
    :cond_7d
    new-array v5, v4, [I

    .line 1809
    .local v5, "grpIdArray":[I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_80
    if-ge v6, v4, :cond_ba

    .line 1810
    array-length v7, p2

    if-ge v6, v7, :cond_88

    aget v7, p2, v6

    goto :goto_89

    :cond_88
    move v7, v2

    :goto_89
    aput v7, v5, v6

    .line 1811
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "updateContactToGroups i:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ",grpIdArray["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "]:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget v8, v5, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1809
    add-int/lit8 v6, v6, 0x1

    goto :goto_80

    .line 1814
    .end local v6    # "i":I
    :cond_ba
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1815
    const/16 v6, 0xc

    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    .line 1814
    invoke-virtual {v2, p1, v5, v6}, Lcom/mediatek/internal/telephony/MtkRIL;->writeUPBGrpEntry(I[ILandroid/os/Message;)V
    :try_end_c5
    .catchall {:try_start_38 .. :try_end_c5} :catchall_11d

    .line 1817
    :try_start_c5
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_ca
    .catch Ljava/lang/InterruptedException; {:try_start_c5 .. :try_end_ca} :catch_cb
    .catchall {:try_start_c5 .. :try_end_ca} :catchall_11d

    .line 1820
    goto :goto_d3

    .line 1818
    :catch_cb
    move-exception v2

    .line 1819
    .local v2, "e":Ljava/lang/InterruptedException;
    :try_start_cc
    const-string v6, "MtkUsimPhoneBookManager"

    const-string v7, "Interrupted Exception in updateContactToGroups"

    invoke-static {v6, v7}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1822
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_d3
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    if-nez v2, :cond_fa

    .line 1823
    const/4 v0, 0x1

    .line 1824
    add-int/lit8 v2, p1, -0x1

    invoke-direct {p0, v2, p1, v5}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->updatePhoneAdnRecordWithGrpByIndex(II[I)V

    .line 1825
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " updateContactToGroups the adn index is "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1826
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getRecId()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1825
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1827
    const/4 v2, -0x1

    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    .line 1830
    .end local v3    # "rec":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    .end local v4    # "grpCount":I
    .end local v5    # "grpIdArray":[I
    :cond_fa
    monitor-exit v1
    :try_end_fb
    .catchall {:try_start_cc .. :try_end_fb} :catchall_11d

    .line 1832
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateContactToGroups end grpIdList is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to grp list count "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1834
    return v0

    .line 1830
    :catchall_11d
    move-exception v2

    :try_start_11e
    monitor-exit v1
    :try_end_11f
    .catchall {:try_start_11e .. :try_end_11f} :catchall_11d

    throw v2

    .line 1786
    :cond_120
    :goto_120
    const-string v1, "MtkUsimPhoneBookManager"

    const-string v3, "updateContactToGroups no records or invalid index."

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1787
    return v2
.end method

.method public blacklist updateEmailsByAdnIndex([Ljava/lang/String;ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)I
    .registers 28
    .param p1, "emails"    # [Ljava/lang/String;
    .param p2, "adnIndex"    # I
    .param p3, "oldAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 2459
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v10, p2

    add-int/lit8 v0, v10, -0x1

    iget v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    div-int v11, v0, v3

    .line 2460
    .local v11, "pbrRecNum":I
    add-int/lit8 v0, v10, -0x1

    iget v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    rem-int v12, v0, v3

    .line 2463
    .local v12, "adnRecNum":I
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v13, 0x0

    if-eqz v0, :cond_152

    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_21

    goto/16 :goto_152

    .line 2467
    :cond_21
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v14, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 2469
    .local v14, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-eqz v14, :cond_151

    invoke-virtual {v14}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_35

    goto/16 :goto_151

    .line 2473
    :cond_35
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    if-eqz v0, :cond_150

    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_43

    goto/16 :goto_150

    .line 2477
    :cond_43
    const/16 v0, 0xca

    invoke-virtual {v14, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 2478
    .local v15, "efFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    if-nez v15, :cond_54

    .line 2479
    const-string v0, "updateEmailsByAdnIndex: No email tag in pbr record 0"

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2480
    return v13

    .line 2483
    :cond_54
    const/4 v0, 0x0

    .line 2484
    .local v0, "oldEmails":[Ljava/lang/String;
    const/4 v3, 0x0

    .line 2486
    .local v3, "oldEmail":Ljava/lang/String;
    if-eqz p3, :cond_5e

    .line 2487
    invoke-virtual/range {p3 .. p3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getEmails()[Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    goto :goto_5f

    .line 2486
    :cond_5e
    move-object v9, v0

    .line 2490
    .end local v0    # "oldEmails":[Ljava/lang/String;
    .local v9, "oldEmails":[Ljava/lang/String;
    :goto_5f
    if-eqz v9, :cond_70

    array-length v0, v9

    if-eqz v0, :cond_70

    aget-object v0, v9, v13

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_70

    .line 2491
    aget-object v3, v9, v13

    move-object v8, v3

    goto :goto_71

    .line 2494
    :cond_70
    move-object v8, v3

    .end local v3    # "oldEmail":Ljava/lang/String;
    .local v8, "oldEmail":Ljava/lang/String;
    :goto_71
    invoke-virtual {v15}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v16

    .line 2495
    .local v16, "efid":I
    invoke-virtual {v15}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getParentTag()I

    move-result v0

    const/16 v3, 0xa9

    const/4 v4, 0x1

    if-ne v0, v3, :cond_80

    move v0, v4

    goto :goto_81

    :cond_80
    move v0, v13

    :goto_81
    move/from16 v17, v0

    .line 2496
    .local v17, "emailType2":Z
    invoke-virtual {v15}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getIndex()I

    move-result v18

    .line 2498
    .local v18, "emailType2Index":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateEmailsByAdnIndex: pbrrecNum is "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " EF_EMAIL id is "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2499
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2498
    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2501
    const/4 v6, 0x1

    .line 2502
    .local v6, "emailIndex":I
    const/16 v0, 0x8

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    .line 2504
    .local v5, "msg":Landroid/os/Message;
    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 2505
    if-eqz v2, :cond_11a

    :try_start_bd
    array-length v0, v2

    if-eqz v0, :cond_11a

    aget-object v0, v2, v13

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d3

    move-object/from16 v20, v3

    move-object/from16 v21, v5

    move/from16 v22, v6

    move-object/from16 v23, v8

    move-object/from16 v19, v9

    goto :goto_124

    .line 2512
    :cond_d3
    aget-object v0, v2, v13

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_d9
    .catchall {:try_start_bd .. :try_end_d9} :catchall_10c

    if-eqz v0, :cond_e7

    .line 2513
    :try_start_db
    monitor-exit v3
    :try_end_dc
    .catchall {:try_start_db .. :try_end_dc} :catchall_dd

    return v13

    .line 2525
    :catchall_dd
    move-exception v0

    move-object/from16 v20, v3

    move v3, v6

    move-object/from16 v23, v8

    move-object/from16 v19, v9

    goto/16 :goto_14e

    .line 2515
    :cond_e7
    :try_start_e7
    aget-object v0, v2, v13

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->encodeToUcs2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2516
    .local v7, "temp":Ljava/lang/String;
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;
    :try_end_ef
    .catchall {:try_start_e7 .. :try_end_ef} :catchall_10c

    const/4 v4, 0x1

    const/16 v19, 0x0

    move-object/from16 v20, v3

    move-object v3, v0

    move-object/from16 v21, v5

    .end local v5    # "msg":Landroid/os/Message;
    .local v21, "msg":Landroid/os/Message;
    move v5, v6

    move/from16 v22, v6

    .end local v6    # "emailIndex":I
    .local v22, "emailIndex":I
    move/from16 v6, p2

    move-object/from16 v23, v8

    .end local v8    # "oldEmail":Ljava/lang/String;
    .local v23, "oldEmail":Ljava/lang/String;
    move-object/from16 v8, v19

    move-object/from16 v19, v9

    .end local v9    # "oldEmails":[Ljava/lang/String;
    .local v19, "oldEmails":[Ljava/lang/String;
    move-object/from16 v9, v21

    :try_start_104
    invoke-virtual/range {v3 .. v9}, Lcom/mediatek/internal/telephony/MtkRIL;->editUPBEntry(IIILjava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    move-object/from16 v5, v21

    move/from16 v3, v22

    goto :goto_137

    .line 2525
    .end local v7    # "temp":Ljava/lang/String;
    .end local v19    # "oldEmails":[Ljava/lang/String;
    .end local v21    # "msg":Landroid/os/Message;
    .end local v22    # "emailIndex":I
    .end local v23    # "oldEmail":Ljava/lang/String;
    .restart local v5    # "msg":Landroid/os/Message;
    .restart local v6    # "emailIndex":I
    .restart local v8    # "oldEmail":Ljava/lang/String;
    .restart local v9    # "oldEmails":[Ljava/lang/String;
    :catchall_10c
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v21, v5

    move/from16 v22, v6

    move-object/from16 v23, v8

    move-object/from16 v19, v9

    move/from16 v3, v22

    .end local v5    # "msg":Landroid/os/Message;
    .end local v6    # "emailIndex":I
    .end local v8    # "oldEmail":Ljava/lang/String;
    .end local v9    # "oldEmails":[Ljava/lang/String;
    .restart local v19    # "oldEmails":[Ljava/lang/String;
    .restart local v21    # "msg":Landroid/os/Message;
    .restart local v22    # "emailIndex":I
    .restart local v23    # "oldEmail":Ljava/lang/String;
    goto :goto_14e

    .line 2505
    .end local v19    # "oldEmails":[Ljava/lang/String;
    .end local v21    # "msg":Landroid/os/Message;
    .end local v22    # "emailIndex":I
    .end local v23    # "oldEmail":Ljava/lang/String;
    .restart local v5    # "msg":Landroid/os/Message;
    .restart local v6    # "emailIndex":I
    .restart local v8    # "oldEmail":Ljava/lang/String;
    .restart local v9    # "oldEmails":[Ljava/lang/String;
    :cond_11a
    move-object/from16 v20, v3

    move-object/from16 v21, v5

    move/from16 v22, v6

    move-object/from16 v23, v8

    move-object/from16 v19, v9

    .line 2506
    .end local v5    # "msg":Landroid/os/Message;
    .end local v6    # "emailIndex":I
    .end local v8    # "oldEmail":Ljava/lang/String;
    .end local v9    # "oldEmails":[Ljava/lang/String;
    .restart local v19    # "oldEmails":[Ljava/lang/String;
    .restart local v21    # "msg":Landroid/os/Message;
    .restart local v22    # "emailIndex":I
    .restart local v23    # "oldEmail":Ljava/lang/String;
    :goto_124
    if-nez v23, :cond_12e

    .line 2507
    monitor-exit v20
    :try_end_127
    .catchall {:try_start_104 .. :try_end_127} :catchall_128

    return v13

    .line 2525
    :catchall_128
    move-exception v0

    move-object/from16 v5, v21

    move/from16 v3, v22

    goto :goto_14e

    .line 2510
    :cond_12e
    :try_start_12e
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;
    :try_end_130
    .catchall {:try_start_12e .. :try_end_130} :catchall_149

    move-object/from16 v5, v21

    move/from16 v3, v22

    .end local v21    # "msg":Landroid/os/Message;
    .end local v22    # "emailIndex":I
    .local v3, "emailIndex":I
    .restart local v5    # "msg":Landroid/os/Message;
    :try_start_134
    invoke-virtual {v0, v4, v3, v10, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->deleteUPBEntry(IIILandroid/os/Message;)V
    :try_end_137
    .catchall {:try_start_134 .. :try_end_137} :catchall_147

    .line 2520
    :goto_137
    :try_start_137
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_13c
    .catch Ljava/lang/InterruptedException; {:try_start_137 .. :try_end_13c} :catch_13d
    .catchall {:try_start_137 .. :try_end_13c} :catchall_147

    .line 2523
    goto :goto_145

    .line 2521
    :catch_13d
    move-exception v0

    .line 2522
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_13e
    const-string v4, "MtkUsimPhoneBookManager"

    const-string v6, "Interrupted Exception in updateEmailsByAdnIndex"

    invoke-static {v4, v6}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2524
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_145
    monitor-exit v20

    return v13

    .line 2525
    :catchall_147
    move-exception v0

    goto :goto_14e

    .end local v3    # "emailIndex":I
    .end local v5    # "msg":Landroid/os/Message;
    .restart local v21    # "msg":Landroid/os/Message;
    .restart local v22    # "emailIndex":I
    :catchall_149
    move-exception v0

    move-object/from16 v5, v21

    move/from16 v3, v22

    .end local v21    # "msg":Landroid/os/Message;
    .end local v22    # "emailIndex":I
    .restart local v3    # "emailIndex":I
    .restart local v5    # "msg":Landroid/os/Message;
    :goto_14e
    monitor-exit v20
    :try_end_14f
    .catchall {:try_start_13e .. :try_end_14f} :catchall_147

    throw v0

    .line 2474
    .end local v3    # "emailIndex":I
    .end local v5    # "msg":Landroid/os/Message;
    .end local v15    # "efFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v16    # "efid":I
    .end local v17    # "emailType2":Z
    .end local v18    # "emailType2Index":I
    .end local v19    # "oldEmails":[Ljava/lang/String;
    .end local v23    # "oldEmail":Ljava/lang/String;
    :cond_150
    :goto_150
    return v13

    .line 2470
    :cond_151
    :goto_151
    return v13

    .line 2464
    .end local v14    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    :cond_152
    :goto_152
    return v13
.end method

.method public blacklist updateSneByAdnIndex(Ljava/lang/String;ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)I
    .registers 22
    .param p1, "sne"    # Ljava/lang/String;
    .param p2, "adnIndex"    # I
    .param p3, "oldAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 3193
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v10, p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateSneByAdnIndex begin, adnIndex "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3194
    add-int/lit8 v0, v10, -0x1

    iget v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAdnFileSize:I

    div-int v11, v0, v3

    .line 3196
    .local v11, "pbrRecNum":I
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    const/4 v3, -0x1

    if-eqz v0, :cond_123

    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_31

    goto/16 :goto_123

    .line 3200
    :cond_31
    const/16 v0, 0xb

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v12

    .line 3201
    .local v12, "msg":Landroid/os/Message;
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;

    iget-object v13, v0, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$PbrRecord;->mFileIds:Landroid/util/SparseArray;

    .line 3203
    .local v13, "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    if-eqz v13, :cond_11d

    const/16 v0, 0xc3

    invoke-virtual {v13, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_4d

    goto/16 :goto_11d

    .line 3208
    :cond_4d
    iget-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    if-eqz v4, :cond_11c

    iget-object v4, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5b

    goto/16 :goto_11c

    .line 3212
    :cond_5b
    const/4 v3, 0x0

    .line 3214
    .local v3, "oldSne":Ljava/lang/String;
    if-eqz p3, :cond_64

    .line 3215
    invoke-virtual/range {p3 .. p3}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getSne()Ljava/lang/String;

    move-result-object v3

    move-object v14, v3

    goto :goto_65

    .line 3214
    :cond_64
    move-object v14, v3

    .line 3218
    .end local v3    # "oldSne":Ljava/lang/String;
    .local v14, "oldSne":Ljava/lang/String;
    :goto_65
    invoke-virtual {v13, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;

    .line 3219
    .local v15, "sneFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    invoke-virtual {v15}, Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;->getEfid()I

    move-result v16

    .line 3220
    .local v16, "efid":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateSneByAdnIndex: EF_SNE id is "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3221
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3220
    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3222
    const/4 v9, 0x1

    .line 3224
    .local v9, "efIndex":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateSneByAdnIndex: efIndex is "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3226
    iget-object v8, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 3227
    const/4 v0, 0x0

    if-eqz v2, :cond_dd

    :try_start_ad
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_b7

    move-object/from16 v17, v8

    move v2, v9

    goto :goto_e0

    .line 3234
    :cond_b7
    invoke-virtual {v2, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_bb
    .catchall {:try_start_ad .. :try_end_bb} :catchall_d8

    if-eqz v3, :cond_c4

    .line 3235
    :try_start_bd
    monitor-exit v8
    :try_end_be
    .catchall {:try_start_bd .. :try_end_be} :catchall_bf

    return v0

    .line 3247
    :catchall_bf
    move-exception v0

    move-object/from16 v17, v8

    move v2, v9

    goto :goto_11a

    .line 3237
    :cond_c4
    :try_start_c4
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->encodeToUcs2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 3239
    .local v7, "temp":Ljava/lang/String;
    iget-object v3, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;
    :try_end_ca
    .catchall {:try_start_c4 .. :try_end_ca} :catchall_d8

    const/4 v4, 0x2

    const/4 v0, 0x0

    move v5, v9

    move/from16 v6, p2

    move-object/from16 v17, v8

    move-object v8, v0

    move v2, v9

    .end local v9    # "efIndex":I
    .local v2, "efIndex":I
    move-object v9, v12

    :try_start_d4
    invoke-virtual/range {v3 .. v9}, Lcom/mediatek/internal/telephony/MtkRIL;->editUPBEntry(IIILjava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    goto :goto_ef

    .line 3247
    .end local v2    # "efIndex":I
    .end local v7    # "temp":Ljava/lang/String;
    .restart local v9    # "efIndex":I
    :catchall_d8
    move-exception v0

    move-object/from16 v17, v8

    move v2, v9

    .end local v9    # "efIndex":I
    .restart local v2    # "efIndex":I
    goto :goto_11a

    .line 3227
    .end local v2    # "efIndex":I
    .restart local v9    # "efIndex":I
    :cond_dd
    move-object/from16 v17, v8

    move v2, v9

    .line 3228
    .end local v9    # "efIndex":I
    .restart local v2    # "efIndex":I
    :goto_e0
    if-eqz v14, :cond_117

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_e9

    goto :goto_117

    .line 3232
    :cond_e9
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v2, v10, v12}, Lcom/mediatek/internal/telephony/MtkRIL;->deleteUPBEntry(IIILandroid/os/Message;)V
    :try_end_ef
    .catchall {:try_start_d4 .. :try_end_ef} :catchall_119

    .line 3243
    :goto_ef
    :try_start_ef
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_f4
    .catch Ljava/lang/InterruptedException; {:try_start_ef .. :try_end_f4} :catch_f5
    .catchall {:try_start_ef .. :try_end_f4} :catchall_119

    .line 3246
    goto :goto_fd

    .line 3244
    :catch_f5
    move-exception v0

    .line 3245
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_f6
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "Interrupted Exception in updateSneByAdnIndex"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3247
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_fd
    monitor-exit v17
    :try_end_fe
    .catchall {:try_start_f6 .. :try_end_fe} :catchall_119

    .line 3248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateSneByAdnIndex end, adnIndex "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 3249
    iget v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    return v0

    .line 3229
    :cond_117
    :goto_117
    :try_start_117
    monitor-exit v17

    return v0

    .line 3247
    :catchall_119
    move-exception v0

    :goto_11a
    monitor-exit v17
    :try_end_11b
    .catchall {:try_start_117 .. :try_end_11b} :catchall_119

    throw v0

    .line 3209
    .end local v2    # "efIndex":I
    .end local v14    # "oldSne":Ljava/lang/String;
    .end local v15    # "sneFile":Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;
    .end local v16    # "efid":I
    :cond_11c
    :goto_11c
    return v3

    .line 3204
    :cond_11d
    :goto_11d
    const-string v0, "updateSneByAdnIndex: No SNE tag in pbr file 0"

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 3205
    return v3

    .line 3197
    .end local v12    # "msg":Landroid/os/Message;
    .end local v13    # "files":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/telephony/gsm/UsimPhoneBookManager$File;>;"
    :cond_123
    :goto_123
    return v3
.end method

.method public blacklist updateUsimAas(IILjava/lang/String;)Z
    .registers 26
    .param p1, "index"    # I
    .param p2, "pbrIndex"    # I
    .param p3, "aasName"    # Ljava/lang/String;

    .line 2901
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateUsimAas index "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ",pbrIndex "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v4, p2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ",aasName "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ",mPbrNeedNotify "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPbrNeedNotify:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2904
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->loadAasFiles()Z

    move-result v0

    const/4 v5, 0x0

    if-nez v0, :cond_46

    return v5

    .line 2906
    :cond_46
    iget-object v6, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    .line 2907
    .local v6, "map":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-nez v6, :cond_63

    .line 2908
    const-string v0, "MtkUsimPhoneBookManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "updateUsimAas, mAasForAnr is null, index "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2909
    return v5

    .line 2912
    :cond_63
    if-lez v2, :cond_152

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v2, v0, :cond_6d

    goto/16 :goto_152

    .line 2917
    :cond_6d
    add-int/lit8 v0, v2, -0x1

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    .line 2918
    .local v7, "aas":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "updateUsimAas old aas "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2920
    if-eqz v3, :cond_14d

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_96

    goto/16 :goto_14d

    .line 2923
    :cond_96
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->getUsimAasMaxNameLen()I

    move-result v8

    .line 2924
    .local v8, "limit":I
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v9

    .line 2926
    .local v9, "len":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "updateUsimAas aas limit "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2928
    if-le v9, v8, :cond_b7

    .line 2929
    return v5

    .line 2932
    :cond_b7
    const/4 v10, 0x0

    .line 2933
    .local v10, "offset":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "updateUsimAas offset "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 2934
    add-int v18, v2, v10

    .line 2935
    .local v18, "aasIndex":I
    invoke-direct {v1, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->encodeToUcs2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 2936
    .local v19, "temp":Ljava/lang/String;
    const/16 v0, 0xa

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v15

    .line 2938
    .local v15, "msg":Landroid/os/Message;
    iget-object v14, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasLock:Ljava/lang/Object;

    monitor-enter v14

    .line 2939
    :try_start_dd
    iget-object v11, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;
    :try_end_df
    .catchall {:try_start_dd .. :try_end_df} :catchall_145

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/4 v12, 0x3

    move-object/from16 v20, v14

    move/from16 v14, v18

    move-object/from16 v21, v15

    .end local v15    # "msg":Landroid/os/Message;
    .local v21, "msg":Landroid/os/Message;
    move-object/from16 v15, v19

    move-object/from16 v17, v21

    :try_start_ed
    invoke-virtual/range {v11 .. v17}, Lcom/mediatek/internal/telephony/MtkRIL;->editUPBEntry(IIILjava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    :try_end_f0
    .catchall {:try_start_ed .. :try_end_f0} :catchall_141

    .line 2941
    :try_start_f0
    iget-object v0, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_f5
    .catch Ljava/lang/InterruptedException; {:try_start_f0 .. :try_end_f5} :catch_fa
    .catchall {:try_start_f0 .. :try_end_f5} :catchall_f6

    .line 2944
    goto :goto_102

    .line 2945
    :catchall_f6
    move-exception v0

    move-object/from16 v11, v21

    goto :goto_149

    .line 2942
    :catch_fa
    move-exception v0

    .line 2943
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_fb
    const-string v11, "MtkUsimPhoneBookManager"

    const-string v12, "Interrupted Exception in updateUsimAas"

    invoke-static {v11, v12}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2945
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_102
    monitor-exit v20
    :try_end_103
    .catchall {:try_start_fb .. :try_end_103} :catchall_141

    .line 2947
    move-object/from16 v11, v21

    .end local v21    # "msg":Landroid/os/Message;
    .local v11, "msg":Landroid/os/Message;
    iget-object v0, v11, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 2949
    .local v0, "ar":Landroid/os/AsyncResult;
    if-eqz v0, :cond_12b

    iget-object v12, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v12, :cond_110

    goto :goto_12b

    .line 2959
    :cond_110
    const-string v12, "MtkUsimPhoneBookManager"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "updateUsimAas exception "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2960
    return v5

    .line 2950
    :cond_12b
    :goto_12b
    iget-object v5, v1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mAasForAnr:Ljava/util/ArrayList;

    .line 2951
    .local v5, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-eqz v5, :cond_13a

    .line 2952
    add-int/lit8 v12, v2, -0x1

    invoke-virtual {v5, v12, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 2953
    const-string v12, "updateUsimAas update mAasForAnr done"

    invoke-direct {v1, v12}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    goto :goto_13f

    .line 2955
    :cond_13a
    const-string v12, "updateUsimAas mAasForAnr is null"

    invoke-direct {v1, v12}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2957
    :goto_13f
    const/4 v12, 0x1

    return v12

    .line 2945
    .end local v0    # "ar":Landroid/os/AsyncResult;
    .end local v5    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v11    # "msg":Landroid/os/Message;
    .restart local v21    # "msg":Landroid/os/Message;
    :catchall_141
    move-exception v0

    move-object/from16 v11, v21

    .end local v21    # "msg":Landroid/os/Message;
    .restart local v11    # "msg":Landroid/os/Message;
    goto :goto_149

    .end local v11    # "msg":Landroid/os/Message;
    .restart local v15    # "msg":Landroid/os/Message;
    :catchall_145
    move-exception v0

    move-object/from16 v20, v14

    move-object v11, v15

    .end local v15    # "msg":Landroid/os/Message;
    .restart local v11    # "msg":Landroid/os/Message;
    :goto_149
    :try_start_149
    monitor-exit v20
    :try_end_14a
    .catchall {:try_start_149 .. :try_end_14a} :catchall_14b

    throw v0

    :catchall_14b
    move-exception v0

    goto :goto_149

    .line 2921
    .end local v8    # "limit":I
    .end local v9    # "len":I
    .end local v10    # "offset":I
    .end local v11    # "msg":Landroid/os/Message;
    .end local v18    # "aasIndex":I
    .end local v19    # "temp":Ljava/lang/String;
    :cond_14d
    :goto_14d
    invoke-virtual/range {p0 .. p2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->removeUsimAasById(II)Z

    move-result v0

    return v0

    .line 2913
    .end local v7    # "aas":Ljava/lang/String;
    :cond_152
    :goto_152
    const-string v0, "MtkUsimPhoneBookManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "updateUsimAas not found aas index "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2914
    return v5
.end method

.method public declared-synchronized blacklist updateUsimGroup(ILjava/lang/String;)I
    .registers 13
    .param p1, "nGasId"    # I
    .param p2, "grpName"    # Ljava/lang/String;

    monitor-enter p0

    .line 1592
    const/4 v0, -0x1

    .line 1593
    .local v0, "ret":I
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateUsimGroup nGasId is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 1595
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_98

    .line 1596
    const/4 v2, -0x1

    :try_start_1c
    iput v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    .line 1598
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    if-eqz v2, :cond_4f

    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le p1, v2, :cond_2b

    goto :goto_4f

    .line 1600
    :cond_2b
    if-eqz p2, :cond_56

    .line 1601
    invoke-direct {p0, p2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->encodeToUcs2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1602
    .local v7, "temp":Ljava/lang/String;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1603
    const/16 v2, 0xd

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v9

    .line 1602
    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v8, 0x0

    move v6, p1

    invoke-virtual/range {v3 .. v9}, Lcom/mediatek/internal/telephony/MtkRIL;->editUPBEntry(IIILjava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    :try_end_40
    .catchall {:try_start_1c .. :try_end_40} :catchall_93

    .line 1606
    :try_start_40
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasLock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_45
    .catch Ljava/lang/InterruptedException; {:try_start_40 .. :try_end_45} :catch_46
    .catchall {:try_start_40 .. :try_end_45} :catchall_93

    .line 1609
    goto :goto_56

    .line 1607
    :catch_46
    move-exception v2

    .line 1608
    .local v2, "e":Ljava/lang/InterruptedException;
    :try_start_47
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "Interrupted Exception in updateUsimGroup"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_56

    .line 1599
    .end local v2    # "e":Ljava/lang/InterruptedException;
    .end local v7    # "temp":Ljava/lang/String;
    :cond_4f
    :goto_4f
    const-string v2, "MtkUsimPhoneBookManager"

    const-string v3, "updateUsimGroup fail "

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1612
    :cond_56
    :goto_56
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    if-nez v2, :cond_8d

    .line 1613
    move v0, p1

    .line 1614
    iget-object v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mGasForGrp:Ljava/util/ArrayList;

    add-int/lit8 v3, p1, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/phb/UsimGroup;

    .line 1615
    .local v2, "uGasEntry":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    if-eqz v2, :cond_85

    .line 1616
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateUsimGroup index is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->getRecordIndex()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->log(Ljava/lang/String;)V

    .line 1617
    invoke-virtual {v2, p2}, Lcom/mediatek/internal/telephony/phb/UsimGroup;->setAlphaTag(Ljava/lang/String;)V

    goto :goto_8c

    .line 1619
    :cond_85
    const-string v3, "MtkUsimPhoneBookManager"

    const-string v4, "updateUsimGroup the entry doesn\'t exist "

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1621
    .end local v2    # "uGasEntry":Lcom/mediatek/internal/telephony/phb/UsimGroup;
    :goto_8c
    goto :goto_90

    .line 1622
    :cond_8d
    iget v2, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mResult:I

    move v0, v2

    .line 1624
    :goto_90
    monitor-exit v1
    :try_end_91
    .catchall {:try_start_47 .. :try_end_91} :catchall_93

    .line 1626
    monitor-exit p0

    return v0

    .line 1624
    :catchall_93
    move-exception v2

    :goto_94
    :try_start_94
    monitor-exit v1
    :try_end_95
    .catchall {:try_start_94 .. :try_end_95} :catchall_96

    :try_start_95
    throw v2
    :try_end_96
    .catchall {:try_start_95 .. :try_end_96} :catchall_98

    .end local p0    # "this":Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;
    :catchall_96
    move-exception v2

    goto :goto_94

    .line 1591
    .end local v0    # "ret":I
    .end local p1    # "nGasId":I
    .end local p2    # "grpName":Ljava/lang/String;
    :catchall_98
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public blacklist updateUsimPhonebookRecordsList(ILcom/mediatek/internal/telephony/phb/MtkAdnRecord;)V
    .registers 5
    .param p1, "index"    # I
    .param p2, "newAdn"    # Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 2537
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateUsimPhonebookRecordsList update the "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "th record."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->logi(Ljava/lang/String;)V

    .line 2539
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_43

    .line 2540
    iget-object v0, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;

    .line 2541
    .local v0, "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getGrpIds()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3b

    .line 2542
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->getGrpIds()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;->setGrpIds(Ljava/lang/String;)V

    .line 2544
    :cond_3b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mPhoneBookRecords:Ljava/util/ArrayList;

    invoke-virtual {v1, p1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 2545
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->mRefreshAdnInfo:Z

    .line 2547
    .end local v0    # "oldAdn":Lcom/mediatek/internal/telephony/phb/MtkAdnRecord;
    :cond_43
    return-void
.end method

.method protected blacklist waitForResult(Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;)V
    .registers 5
    .param p1, "request"    # Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;

    .line 3717
    monitor-enter p1

    .line 3718
    :goto_1
    :try_start_1
    iget-object v0, p1, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager$Request;->mStatus:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_19

    if-nez v0, :cond_17

    .line 3720
    :try_start_9
    invoke-virtual {p1}, Ljava/lang/Object;->wait()V
    :try_end_c
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_c} :catch_d
    .catchall {:try_start_9 .. :try_end_c} :catchall_19

    .line 3723
    goto :goto_1

    .line 3721
    :catch_d
    move-exception v0

    .line 3722
    .local v0, "e":Ljava/lang/InterruptedException;
    :try_start_e
    const-string v1, "MtkUsimPhoneBookManager"

    const-string v2, "interrupted while trying to update by search"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3723
    nop

    .end local v0    # "e":Ljava/lang/InterruptedException;
    goto :goto_1

    .line 3725
    :cond_17
    monitor-exit p1

    .line 3726
    return-void

    .line 3725
    :catchall_19
    move-exception v0

    monitor-exit p1
    :try_end_1b
    .catchall {:try_start_e .. :try_end_1b} :catchall_19

    throw v0
.end method
