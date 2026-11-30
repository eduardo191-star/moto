.class public final Landroid/bluetooth/le/ScanSettings;
.super Ljava/lang/Object;
.source "ScanSettings.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/le/ScanSettings$Builder;
    }
.end annotation


# static fields
.field public static final whitelist AUTO_BATCH_MIN_REPORT_DELAY_MILLIS:J = 0x927c0L

.field public static final whitelist CALLBACK_TYPE_ALL_MATCHES:I = 0x1

.field public static final whitelist CALLBACK_TYPE_ALL_MATCHES_AUTO_BATCH:I = 0x8

.field public static final whitelist CALLBACK_TYPE_FIRST_MATCH:I = 0x2

.field public static final whitelist CALLBACK_TYPE_MATCH_LOST:I = 0x4

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/bluetooth/le/ScanSettings;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist MATCH_MODE_AGGRESSIVE:I = 0x1

.field public static final whitelist MATCH_MODE_STICKY:I = 0x2

.field public static final whitelist MATCH_NUM_FEW_ADVERTISEMENT:I = 0x2

.field public static final whitelist MATCH_NUM_MAX_ADVERTISEMENT:I = 0x3

.field public static final whitelist MATCH_NUM_ONE_ADVERTISEMENT:I = 0x1

.field public static final whitelist PHY_LE_ALL_SUPPORTED:I = 0xff

.field public static final whitelist SCAN_MODE_AMBIENT_DISCOVERY:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist SCAN_MODE_BALANCED:I = 0x1

.field public static final whitelist SCAN_MODE_LOW_LATENCY:I = 0x2

.field public static final whitelist SCAN_MODE_LOW_POWER:I = 0x0

.field public static final whitelist SCAN_MODE_OPPORTUNISTIC:I = -0x1

.field public static final blacklist SCAN_MODE_SCREEN_OFF:I = 0x4

.field public static final blacklist SCAN_MODE_SCREEN_OFF_BALANCED:I = 0x5

.field public static final blacklist SCAN_MODE_TA:I = 0x63

.field public static final whitelist SCAN_RESULT_TYPE_ABBREVIATED:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist SCAN_RESULT_TYPE_FULL:I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field


# instance fields
.field private greylist-max-o mCallbackType:I

.field private greylist-max-o mLegacy:Z

.field private greylist-max-o mMatchMode:I

.field private greylist-max-o mNumOfMatchesPerFilter:I

.field private greylist-max-o mPhy:I

.field private greylist-max-o mReportDelayMillis:J

.field private blacklist mRssiThreshold:I

.field private greylist-max-o mScanMode:I

.field private greylist-max-o mScanResultType:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 304
    new-instance v0, Landroid/bluetooth/le/ScanSettings$1;

    invoke-direct {v0}, Landroid/bluetooth/le/ScanSettings$1;-><init>()V

    sput-object v0, Landroid/bluetooth/le/ScanSettings;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(IIIJIIZII)V
    .registers 11
    .param p1, "scanMode"    # I
    .param p2, "callbackType"    # I
    .param p3, "scanResultType"    # I
    .param p4, "reportDelayMillis"    # J
    .param p6, "matchMode"    # I
    .param p7, "numOfMatchesPerFilter"    # I
    .param p8, "legacy"    # Z
    .param p9, "phy"    # I
    .param p10, "rssiThreshold"    # I

    .line 262
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 263
    iput p1, p0, Landroid/bluetooth/le/ScanSettings;->mScanMode:I

    .line 264
    iput p2, p0, Landroid/bluetooth/le/ScanSettings;->mCallbackType:I

    .line 265
    iput p3, p0, Landroid/bluetooth/le/ScanSettings;->mScanResultType:I

    .line 266
    iput-wide p4, p0, Landroid/bluetooth/le/ScanSettings;->mReportDelayMillis:J

    .line 267
    iput p7, p0, Landroid/bluetooth/le/ScanSettings;->mNumOfMatchesPerFilter:I

    .line 268
    iput p6, p0, Landroid/bluetooth/le/ScanSettings;->mMatchMode:I

    .line 269
    iput-boolean p8, p0, Landroid/bluetooth/le/ScanSettings;->mLegacy:Z

    .line 270
    iput p9, p0, Landroid/bluetooth/le/ScanSettings;->mPhy:I

    .line 271
    iput p10, p0, Landroid/bluetooth/le/ScanSettings;->mRssiThreshold:I

    .line 272
    return-void
.end method

.method synthetic constructor blacklist <init>(IIIJIIZIILandroid/bluetooth/le/ScanSettings-IA;)V
    .registers 12

    invoke-direct/range {p0 .. p10}, Landroid/bluetooth/le/ScanSettings;-><init>(IIIJIIZII)V

    return-void
.end method

.method private constructor greylist-max-o <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 274
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/le/ScanSettings;->mScanMode:I

    .line 276
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/le/ScanSettings;->mCallbackType:I

    .line 277
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/le/ScanSettings;->mScanResultType:I

    .line 278
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/le/ScanSettings;->mReportDelayMillis:J

    .line 279
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/le/ScanSettings;->mMatchMode:I

    .line 280
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/le/ScanSettings;->mNumOfMatchesPerFilter:I

    .line 281
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_2f

    const/4 v0, 0x1

    goto :goto_30

    :cond_2f
    const/4 v0, 0x0

    :goto_30
    iput-boolean v0, p0, Landroid/bluetooth/le/ScanSettings;->mLegacy:Z

    .line 282
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/le/ScanSettings;->mPhy:I

    .line 283
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/le/ScanSettings;->mRssiThreshold:I

    .line 284
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/bluetooth/le/ScanSettings-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/bluetooth/le/ScanSettings;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 301
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getCallbackType()I
    .registers 2

    .line 208
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mCallbackType:I

    return v0
.end method

.method public whitelist getLegacy()Z
    .registers 2

    .line 230
    iget-boolean v0, p0, Landroid/bluetooth/le/ScanSettings;->mLegacy:Z

    return v0
.end method

.method public greylist-max-o getMatchMode()I
    .registers 2

    .line 217
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mMatchMode:I

    return v0
.end method

.method public greylist-max-o getNumOfMatches()I
    .registers 2

    .line 222
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mNumOfMatchesPerFilter:I

    return v0
.end method

.method public whitelist getPhy()I
    .registers 2

    .line 235
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mPhy:I

    return v0
.end method

.method public whitelist getReportDelayMillis()J
    .registers 3

    .line 240
    iget-wide v0, p0, Landroid/bluetooth/le/ScanSettings;->mReportDelayMillis:J

    return-wide v0
.end method

.method public whitelist getRssiThreshold()I
    .registers 2

    .line 249
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mRssiThreshold:I

    return v0
.end method

.method public whitelist getScanMode()I
    .registers 2

    .line 204
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mScanMode:I

    return v0
.end method

.method public whitelist getScanResultType()I
    .registers 2

    .line 212
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mScanResultType:I

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 288
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mScanMode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 289
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mCallbackType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 290
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mScanResultType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 291
    iget-wide v0, p0, Landroid/bluetooth/le/ScanSettings;->mReportDelayMillis:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 292
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mMatchMode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 293
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mNumOfMatchesPerFilter:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 294
    iget-boolean v0, p0, Landroid/bluetooth/le/ScanSettings;->mLegacy:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 295
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mPhy:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 296
    iget v0, p0, Landroid/bluetooth/le/ScanSettings;->mRssiThreshold:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 297
    return-void
.end method
