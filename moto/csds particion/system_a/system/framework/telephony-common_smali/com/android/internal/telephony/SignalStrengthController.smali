.class public Lcom/android/internal/telephony/SignalStrengthController;
.super Landroid/os/Handler;
.source "SignalStrengthController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;,
        Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;
    }
.end annotation


# static fields
.field private static final blacklist DBG_SIGNAL_SMOOTHING:Z

.field public static final blacklist EVENT_POLL_SIGNAL_STRENGTH_DONE:I = 0x9

.field private static final blacklist FEATURE_SIGNAL_SMOOTHING:Z

.field private static final blacklist POLL_PERIOD_MILLIS:J

.field private static final blacklist SIGNAL_STRENGTH_REFRESH_THRESHOLD_IN_MS:J


# instance fields
.field protected blacklist mCarrierConfig:Landroid/os/PersistableBundle;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mCdma:Landroid/telephony/CellSignalStrengthCdma;

.field private blacklist mCdmaDbm:I

.field private final blacklist mCi:Lcom/android/internal/telephony/CommandsInterface;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mCustomSignalStrength:Landroid/telephony/SignalStrength;

.field private blacklist mDifferDbm:I

.field private blacklist mEarfcnPairListForRsrpBoost:Ljava/util/ArrayList;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mEvdoDbm:I

.field private blacklist mGsm:Landroid/telephony/CellSignalStrengthGsm;

.field private blacklist mGsmDbm:I

.field private blacklist mHandler_SignalStrengthCustom:Landroid/os/Handler;

.field private blacklist mLastSignalStrength:Landroid/telephony/SignalStrength;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mLte:Landroid/telephony/CellSignalStrengthLte;

.field private blacklist mLteRsrp:I

.field private blacklist mLteRsrpBoost:I

.field private final blacklist mNTNConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private blacklist mNewRilVoiceRadioTechnology:I

.field private blacklist mNewSignalStrengthForSmooth:Landroid/telephony/SignalStrength;

.field private blacklist mNr:Landroid/telephony/CellSignalStrengthNr;

.field private blacklist mNrRsrpBoost:[I
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mNrarfcnRangeListForRsrpBoost:Ljava/util/ArrayList;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mOldRilVoiceRadioTechnology:I

.field protected final blacklist mPhone:Lcom/android/internal/telephony/Phone;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mRsrpBoostLock:Ljava/lang/Object;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSignalRequestRecords:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist mSignalStrength:Landroid/telephony/SignalStrength;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSignalStrengthChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mSignalStrengthUpdatedTime:J

.field private blacklist mTdScdmaRscp:I

.field private blacklist mTdscdma:Landroid/telephony/CellSignalStrengthTdscdma;

.field private blacklist mWcdma:Landroid/telephony/CellSignalStrengthWcdma;

.field private blacklist mWcdmaDbm:I

.field private blacklist newSignalStrengthDbm:I

.field private blacklist oldSignalStrengthDbm:I


# direct methods
.method public static synthetic blacklist $r8$lambda$3ab7jdXS7yyfbCNCA9jhrT6c0Z4(ILcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->lambda$updateAlwaysReportSignalStrength$4(ILcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$BHo4qyiF2lMWm-WtdRmeLKgOJLk(Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->lambda$handleMessage$1(Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$Pz2aXYJs5pfiFRl_aqMzGKEFgJ0(ILcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->lambda$shouldHonorSystemThresholds$3(ILcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$mHsdxhdo_O3rsbeExrHsUbGvWbY(ILjava/lang/Integer;Ljava/lang/Integer;)I
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/SignalStrengthController;->lambda$getConsolidatedSignalThresholds$2(ILjava/lang/Integer;Ljava/lang/Integer;)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$xpn0JUCwYcdRZnbUJw4F5I0XulM(Lcom/android/internal/telephony/SignalStrengthController;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/SignalStrengthController;->lambda$new$0(IIII)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthCdma;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCdma:Landroid/telephony/CellSignalStrengthCdma;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCdmaDbm:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/SignalStrength;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCustomSignalStrength:Landroid/telephony/SignalStrength;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDifferDbm(Lcom/android/internal/telephony/SignalStrengthController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mDifferDbm:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEvdoDbm(Lcom/android/internal/telephony/SignalStrengthController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mEvdoDbm:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGsm(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthGsm;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mGsm:Landroid/telephony/CellSignalStrengthGsm;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGsmDbm(Lcom/android/internal/telephony/SignalStrengthController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mGsmDbm:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLte(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthLte;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLte:Landroid/telephony/CellSignalStrengthLte;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLteRsrp(Lcom/android/internal/telephony/SignalStrengthController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLteRsrp:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNr(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthNr;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNr:Landroid/telephony/CellSignalStrengthNr;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTdScdmaRscp(Lcom/android/internal/telephony/SignalStrengthController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mTdScdmaRscp:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTdscdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthTdscdma;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mTdscdma:Landroid/telephony/CellSignalStrengthTdscdma;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmWcdma(Lcom/android/internal/telephony/SignalStrengthController;)Landroid/telephony/CellSignalStrengthWcdma;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mWcdma:Landroid/telephony/CellSignalStrengthWcdma;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmWcdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mWcdmaDbm:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetoldSignalStrengthDbm(Lcom/android/internal/telephony/SignalStrengthController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->oldSignalStrengthDbm:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCdma(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthCdma;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCdma:Landroid/telephony/CellSignalStrengthCdma;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCdmaDbm:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCustomSignalStrength(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/SignalStrength;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCustomSignalStrength:Landroid/telephony/SignalStrength;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDifferDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mDifferDbm:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmEvdoDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mEvdoDbm:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmGsm(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthGsm;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mGsm:Landroid/telephony/CellSignalStrengthGsm;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmGsmDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mGsmDbm:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmLte(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthLte;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLte:Landroid/telephony/CellSignalStrengthLte;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmLteRsrp(Lcom/android/internal/telephony/SignalStrengthController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLteRsrp:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmNr(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthNr;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNr:Landroid/telephony/CellSignalStrengthNr;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmTdScdmaRscp(Lcom/android/internal/telephony/SignalStrengthController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mTdScdmaRscp:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmTdscdma(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthTdscdma;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mTdscdma:Landroid/telephony/CellSignalStrengthTdscdma;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWcdma(Lcom/android/internal/telephony/SignalStrengthController;Landroid/telephony/CellSignalStrengthWcdma;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mWcdma:Landroid/telephony/CellSignalStrengthWcdma;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWcdmaDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mWcdmaDbm:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputoldSignalStrengthDbm(Lcom/android/internal/telephony/SignalStrengthController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->oldSignalStrengthDbm:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlocalLog(Lcom/android/internal/telephony/SignalStrengthController;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDBG_SIGNAL_SMOOTHING()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/android/internal/telephony/SignalStrengthController;->DBG_SIGNAL_SMOOTHING:Z

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$smlog(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 88
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0xa

    .line 89
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    sput-wide v1, Lcom/android/internal/telephony/SignalStrengthController;->SIGNAL_STRENGTH_REFRESH_THRESHOLD_IN_MS:J

    const-wide/16 v1, 0x14

    .line 91
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/internal/telephony/SignalStrengthController;->POLL_PERIOD_MILLIS:J

    .line 340
    const-string v0, "persist.sys.dbg.signal.smoothing"

    const/4 v1, 0x0

    .line 341
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/internal/telephony/SignalStrengthController;->DBG_SIGNAL_SMOOTHING:Z

    .line 342
    const-string v0, "persist.sys.signal.smoothing"

    const/4 v1, 0x1

    .line 343
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/internal/telephony/SignalStrengthController;->FEATURE_SIGNAL_SMOOTHING:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 170
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 124
    new-instance v0, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v0}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrengthChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    const/4 v0, 0x0

    .line 131
    iput-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLastSignalStrength:Landroid/telephony/SignalStrength;

    .line 139
    iput-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mEarfcnPairListForRsrpBoost:Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 144
    iput v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLteRsrpBoost:I

    .line 150
    iput-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNrarfcnRangeListForRsrpBoost:Ljava/util/ArrayList;

    .line 152
    iput-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNrRsrpBoost:[I

    .line 154
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mRsrpBoostLock:Ljava/lang/Object;

    .line 157
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalRequestRecords:Ljava/util/List;

    .line 165
    new-instance v2, Lcom/android/internal/telephony/LocalLog;

    const/16 v3, 0x40

    invoke-direct {v2, v3}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 168
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNTNConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 329
    new-instance v2, Landroid/telephony/SignalStrength;

    invoke-direct {v2}, Landroid/telephony/SignalStrength;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewSignalStrengthForSmooth:Landroid/telephony/SignalStrength;

    .line 330
    new-instance v2, Landroid/telephony/SignalStrength;

    invoke-direct {v2}, Landroid/telephony/SignalStrength;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCustomSignalStrength:Landroid/telephony/SignalStrength;

    .line 345
    new-instance v2, Landroid/telephony/CellSignalStrengthCdma;

    invoke-direct {v2}, Landroid/telephony/CellSignalStrengthCdma;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCdma:Landroid/telephony/CellSignalStrengthCdma;

    .line 346
    new-instance v2, Landroid/telephony/CellSignalStrengthGsm;

    invoke-direct {v2}, Landroid/telephony/CellSignalStrengthGsm;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mGsm:Landroid/telephony/CellSignalStrengthGsm;

    .line 347
    new-instance v2, Landroid/telephony/CellSignalStrengthWcdma;

    invoke-direct {v2}, Landroid/telephony/CellSignalStrengthWcdma;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mWcdma:Landroid/telephony/CellSignalStrengthWcdma;

    .line 348
    new-instance v2, Landroid/telephony/CellSignalStrengthTdscdma;

    invoke-direct {v2}, Landroid/telephony/CellSignalStrengthTdscdma;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mTdscdma:Landroid/telephony/CellSignalStrengthTdscdma;

    .line 349
    new-instance v2, Landroid/telephony/CellSignalStrengthLte;

    invoke-direct {v2}, Landroid/telephony/CellSignalStrengthLte;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLte:Landroid/telephony/CellSignalStrengthLte;

    .line 350
    new-instance v2, Landroid/telephony/CellSignalStrengthNr;

    invoke-direct {v2}, Landroid/telephony/CellSignalStrengthNr;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNr:Landroid/telephony/CellSignalStrengthNr;

    .line 352
    iput v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->oldSignalStrengthDbm:I

    .line 353
    iput v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->newSignalStrengthDbm:I

    .line 354
    iput v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mOldRilVoiceRadioTechnology:I

    .line 355
    iput v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewRilVoiceRadioTechnology:I

    .line 356
    new-instance v1, Lcom/android/internal/telephony/SignalStrengthController$1;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/SignalStrengthController$1;-><init>(Lcom/android/internal/telephony/SignalStrengthController;)V

    iput-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mHandler_SignalStrengthCustom:Landroid/os/Handler;

    .line 171
    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 172
    iget-object v1, p1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iput-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v2, 0x4

    .line 174
    invoke-interface {v1, p0, v2, v0}, Lcom/android/internal/telephony/CommandsInterface;->registerForRilConnected(Landroid/os/Handler;ILjava/lang/Object;)V

    const/4 v2, 0x5

    .line 175
    invoke-interface {v1, p0, v2, v0}, Lcom/android/internal/telephony/CommandsInterface;->registerForAvailable(Landroid/os/Handler;ILjava/lang/Object;)V

    const/16 v2, 0x8

    .line 176
    invoke-interface {v1, p0, v2, v0}, Lcom/android/internal/telephony/CommandsInterface;->setOnSignalStrengthUpdate(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 177
    invoke-virtual {p0}, Lcom/android/internal/telephony/SignalStrengthController;->setSignalStrengthDefaultValues()V

    .line 179
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/CarrierConfigManager;

    .line 180
    invoke-direct {p0}, Lcom/android/internal/telephony/SignalStrengthController;->getCarrierConfig()Landroid/os/PersistableBundle;

    move-result-object v2

    iput-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    .line 182
    new-instance v2, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/SignalStrengthController;)V

    new-instance v3, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/SignalStrengthController;)V

    invoke-virtual {v1, v2, v3}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    const/16 v1, 0xa

    .line 186
    invoke-virtual {p1, p0, v1, v0}, Lcom/android/internal/telephony/Phone;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    return-void
.end method

.method private blacklist computeHysteresisDbOnSmallestThresholdDelta(I[I)I
    .registers 7

    .line 990
    array-length p0, p2

    const/4 v0, 0x1

    if-le p0, v0, :cond_17

    const/4 p0, 0x0

    .line 991
    :goto_5
    array-length v1, p2

    sub-int/2addr v1, v0

    if-eq p0, v1, :cond_17

    add-int/lit8 v1, p0, 0x1

    .line 992
    aget v2, p2, v1

    aget p0, p2, p0

    sub-int v3, v2, p0

    if-ge v3, p1, :cond_15

    sub-int/2addr v2, p0

    move p1, v2

    :cond_15
    move p0, v1

    goto :goto_5

    :cond_17
    return p1
.end method

.method private blacklist consolidatedAndSetReportingCriteria(Ljava/util/List;)V
    .registers 12
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/SignalThresholdInfo;",
            ">;)V"
        }
    .end annotation

    .line 844
    new-instance v0, Ljava/util/ArrayList;

    .line 845
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 846
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SignalThresholdInfo;

    .line 847
    invoke-virtual {v1}, Landroid/telephony/SignalThresholdInfo;->getRadioAccessNetworkType()I

    move-result v2

    .line 848
    invoke-virtual {v1}, Landroid/telephony/SignalThresholdInfo;->getSignalMeasurementType()I

    move-result v3

    .line 850
    invoke-virtual {v1}, Landroid/telephony/SignalThresholdInfo;->isEnabled()Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_31

    invoke-virtual {p0}, Lcom/android/internal/telephony/SignalStrengthController;->shouldHonorSystemThresholds()Z

    move-result v4

    if-eqz v4, :cond_31

    move v4, v6

    goto :goto_32

    :cond_31
    move v4, v5

    :goto_32
    if-eqz v4, :cond_39

    .line 856
    invoke-virtual {v1}, Landroid/telephony/SignalThresholdInfo;->getThresholds()[I

    move-result-object v1

    goto :goto_3b

    .line 857
    :cond_39
    new-array v1, v5, [I

    .line 852
    :goto_3b
    invoke-virtual {p0, v2, v3, v1, v6}, Lcom/android/internal/telephony/SignalStrengthController;->getConsolidatedSignalThresholds(II[II)[I

    move-result-object v1

    .line 859
    iget-object v7, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 863
    invoke-virtual {v7}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v7

    iget-object v8, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 864
    invoke-virtual {v8}, Lcom/android/internal/telephony/Phone;->isDeviceIdle()Z

    move-result v8

    .line 860
    invoke-virtual {p0, v2, v3, v7, v8}, Lcom/android/internal/telephony/SignalStrengthController;->shouldEnableSignalThresholdForAppRequest(IIIZ)Z

    move-result v7

    .line 865
    invoke-virtual {p0, v7, v2, v3, v1}, Lcom/android/internal/telephony/SignalStrengthController;->getMinimumHysteresisDb(ZII[I)I

    move-result v8

    .line 867
    new-instance v9, Landroid/telephony/SignalThresholdInfo$Builder;

    invoke-direct {v9}, Landroid/telephony/SignalThresholdInfo$Builder;-><init>()V

    .line 869
    invoke-virtual {v9, v2}, Landroid/telephony/SignalThresholdInfo$Builder;->setRadioAccessNetworkType(I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v2

    .line 870
    invoke-virtual {v2, v3}, Landroid/telephony/SignalThresholdInfo$Builder;->setSignalMeasurementType(I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v2

    const/16 v3, 0xbb8

    .line 871
    invoke-virtual {v2, v3}, Landroid/telephony/SignalThresholdInfo$Builder;->setHysteresisMs(I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v2

    .line 872
    invoke-virtual {v2, v8}, Landroid/telephony/SignalThresholdInfo$Builder;->setHysteresisDb(I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v2

    .line 873
    invoke-virtual {v2, v1, v6}, Landroid/telephony/SignalThresholdInfo$Builder;->setThresholds([IZ)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v1

    if-nez v4, :cond_72

    if-eqz v7, :cond_73

    :cond_72
    move v5, v6

    .line 874
    :cond_73
    invoke-virtual {v1, v5}, Landroid/telephony/SignalThresholdInfo$Builder;->setIsEnabled(Z)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v1

    .line 875
    invoke-virtual {v1}, Landroid/telephony/SignalThresholdInfo$Builder;->build()Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 867
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 877
    :cond_7f
    iget-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lcom/android/internal/telephony/CommandsInterface;->setSignalStrengthReportingCriteria(Ljava/util/List;Landroid/os/Message;)V

    .line 879
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSignalStrengthReportingCriteria consolidatedSignalThresholdInfos="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method private static blacklist containsEarfcnInEarfcnRange(Ljava/util/ArrayList;I)I
    .registers 5
    .param p0    # Ljava/util/ArrayList;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;I)I"
        }
    .end annotation

    if-eqz p0, :cond_2b

    .line 1350
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 1351
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lt p1, v2, :cond_28

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gt p1, v1, :cond_28

    return v0

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_2b
    const/4 p0, -0x1

    return p0
.end method

.method private static blacklist convertEarfcnStringArrayToPairList([Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 9
    .param p0    # [Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 1370
    const-string v0, "Invalid earfcn range format"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_4f

    const/4 v2, 0x0

    move v3, v2

    .line 1375
    :goto_b
    array-length v4, p0

    if-ge v3, v4, :cond_4f

    const/4 v4, 0x0

    .line 1377
    :try_start_f
    aget-object v5, p0, v3

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1378
    array-length v6, v5

    const/4 v7, 0x2

    if-eq v6, v7, :cond_1f

    .line 1380
    invoke-static {v0}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    return-object v4

    .line 1385
    :cond_1f
    aget-object v6, v5, v2

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x1

    .line 1386
    aget-object v5, v5, v7

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-le v6, v5, :cond_32

    .line 1390
    invoke-static {v0}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    return-object v4

    .line 1395
    :cond_32
    new-instance v7, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v7, v6, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_42
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_f .. :try_end_42} :catch_4b
    .catch Ljava/lang/NumberFormatException; {:try_start_f .. :try_end_42} :catch_45

    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 1403
    :catch_45
    const-string p0, "Invalid earfcn number format"

    invoke-static {p0}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    return-object v4

    .line 1398
    :catch_4b
    invoke-static {v0}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    return-object v4

    :cond_4f
    return-object v1
.end method

.method private static blacklist createSignalThresholdsInfo(I[IIZ)Landroid/telephony/SignalThresholdInfo;
    .registers 5
    .param p1    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1426
    new-instance v0, Landroid/telephony/SignalThresholdInfo$Builder;

    invoke-direct {v0}, Landroid/telephony/SignalThresholdInfo$Builder;-><init>()V

    .line 1427
    invoke-virtual {v0, p0}, Landroid/telephony/SignalThresholdInfo$Builder;->setSignalMeasurementType(I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object p0

    .line 1428
    invoke-virtual {p0, p1}, Landroid/telephony/SignalThresholdInfo$Builder;->setThresholds([I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object p0

    .line 1429
    invoke-virtual {p0, p2}, Landroid/telephony/SignalThresholdInfo$Builder;->setRadioAccessNetworkType(I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object p0

    .line 1430
    invoke-virtual {p0, p3}, Landroid/telephony/SignalThresholdInfo$Builder;->setIsEnabled(Z)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object p0

    .line 1431
    invoke-virtual {p0}, Landroid/telephony/SignalThresholdInfo$Builder;->build()Landroid/telephony/SignalThresholdInfo;

    move-result-object p0

    return-object p0
.end method

.method private blacklist getCarrierConfig()Landroid/os/PersistableBundle;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1227
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "carrier_config"

    .line 1228
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    if-eqz v0, :cond_1d

    .line 1231
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object p0

    if-eqz p0, :cond_1d

    return-object p0

    .line 1237
    :cond_1d
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method

.method private blacklist getHysteresisDbFromCarrierConfig(II)I
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eq p1, v0, :cond_41

    if-eq p1, v1, :cond_35

    const/4 v0, 0x3

    if-eq p1, v0, :cond_24

    const/4 v0, 0x6

    if-eq p1, v0, :cond_12

    .line 969
    const-string p1, "No matching configuration"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->localLog(Ljava/lang/String;)V

    goto :goto_46

    :cond_12
    if-ne p2, v0, :cond_17

    .line 961
    const-string p1, "ngran_ssrsrp_hysteresis_db_int"

    goto :goto_47

    :cond_17
    const/4 p1, 0x7

    if-ne p2, p1, :cond_1d

    .line 963
    const-string p1, "ngran_ssrsrq_hysteresis_db_int"

    goto :goto_47

    :cond_1d
    const/16 p1, 0x8

    if-ne p2, p1, :cond_46

    .line 965
    const-string p1, "ngran_sssinr_hysteresis_db_int"

    goto :goto_47

    :cond_24
    if-ne p2, v0, :cond_29

    .line 952
    const-string p1, "eutran_rsrp_hysteresis_db_int"

    goto :goto_47

    :cond_29
    const/4 p1, 0x4

    if-ne p2, p1, :cond_2f

    .line 954
    const-string p1, "eutran_rsrq_hysteresis_db_int"

    goto :goto_47

    :cond_2f
    const/4 p1, 0x5

    if-ne p2, p1, :cond_46

    .line 956
    const-string p1, "eutran_rssnr_hysteresis_db_int"

    goto :goto_47

    :cond_35
    if-ne p2, v1, :cond_3a

    .line 945
    const-string p1, "utran_rscp_hysteresis_db_int"

    goto :goto_47

    :cond_3a
    const/16 p1, 0x9

    if-ne p2, p1, :cond_46

    .line 947
    const-string p1, "utran_ecno_hysteresis_db_int"

    goto :goto_47

    :cond_41
    if-ne p2, v0, :cond_46

    .line 940
    const-string p1, "geran_rssi_hysteresis_db_int"

    goto :goto_47

    :cond_46
    :goto_46
    const/4 p1, 0x0

    :goto_47
    if-eqz p1, :cond_50

    .line 972
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    invoke-virtual {p0, p1, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    goto :goto_51

    :cond_50
    move p0, v1

    :goto_51
    if-ltz p0, :cond_54

    move v1, p0

    :cond_54
    return v1
.end method

.method private blacklist getHysteresisDbFromSignalThresholdInfoRequests(II)I
    .registers 7

    .line 921
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalRequestRecords:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x2

    :cond_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;

    .line 922
    iget-object v1, v1, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mRequest:Landroid/telephony/SignalStrengthUpdateRequest;

    invoke-virtual {v1}, Landroid/telephony/SignalStrengthUpdateRequest;->getSignalThresholdInfos()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1d
    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SignalThresholdInfo;

    .line 923
    invoke-static {p1, p2, v2}, Lcom/android/internal/telephony/SignalStrengthController;->isRanAndSignalMeasurementTypeMatch(IILandroid/telephony/SignalThresholdInfo;)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 924
    invoke-virtual {v2}, Landroid/telephony/SignalThresholdInfo;->getHysteresisDb()I

    move-result v3

    if-ltz v3, :cond_1d

    .line 925
    invoke-virtual {v2}, Landroid/telephony/SignalThresholdInfo;->getHysteresisDb()I

    move-result v0

    goto :goto_1d

    :cond_3a
    return v0
.end method

.method private static blacklist isRanAndSignalMeasurementTypeMatch(IILandroid/telephony/SignalThresholdInfo;)Z
    .registers 4
    .param p2    # Landroid/telephony/SignalThresholdInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1209
    invoke-virtual {p2}, Landroid/telephony/SignalThresholdInfo;->getRadioAccessNetworkType()I

    move-result v0

    if-ne p0, v0, :cond_e

    .line 1210
    invoke-virtual {p2}, Landroid/telephony/SignalThresholdInfo;->getSignalMeasurementType()I

    move-result p0

    if-ne p1, p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static blacklist isSignalReportRequestedWhileIdle(Landroid/telephony/SignalStrengthUpdateRequest;)Z
    .registers 2
    .param p0    # Landroid/telephony/SignalStrengthUpdateRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1215
    invoke-virtual {p0}, Landroid/telephony/SignalStrengthUpdateRequest;->isSystemThresholdReportingRequestedWhileIdle()Z

    move-result v0

    if-nez v0, :cond_f

    .line 1216
    invoke-virtual {p0}, Landroid/telephony/SignalStrengthUpdateRequest;->isReportingRequestedWhileIdle()Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 p0, 0x1

    :goto_10
    return p0
.end method

.method private blacklist isUsingNonTerrestrialNetwork()Z
    .registers 2

    .line 1609
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 1612
    :cond_a
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$getConsolidatedSignalThresholds$2(ILjava/lang/Integer;Ljava/lang/Integer;)I
    .registers 5

    .line 1118
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v1, p0

    if-lt v0, v1, :cond_18

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v1, p0

    if-gt v0, v1, :cond_18

    const/4 p0, 0x0

    return p0

    .line 1121
    :cond_18
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$handleMessage$1(Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;)Z
    .registers 4

    .line 208
    iget v0, p1, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mCallingUid:I

    iget v1, p0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mCallingUid:I

    if-ne v0, v1, :cond_e

    iget p1, p1, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mSubId:I

    iget p0, p0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mSubId:I

    if-ne p1, p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private synthetic blacklist lambda$new$0(IIII)V
    .registers 5

    .line 184
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->onCarrierConfigurationChanged(I)V

    return-void
.end method

.method private static synthetic blacklist lambda$shouldHonorSystemThresholds$3(ILcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;)Z
    .registers 3

    .line 1168
    iget v0, p1, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mSubId:I

    if-ne p0, v0, :cond_e

    iget-object p0, p1, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mRequest:Landroid/telephony/SignalStrengthUpdateRequest;

    .line 1169
    invoke-virtual {p0}, Landroid/telephony/SignalStrengthUpdateRequest;->isSystemThresholdReportingRequestedWhileIdle()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static synthetic blacklist lambda$updateAlwaysReportSignalStrength$4(ILcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;)Z
    .registers 3

    .line 1271
    iget v0, p1, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mSubId:I

    if-ne v0, p0, :cond_e

    iget-object p0, p1, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mRequest:Landroid/telephony/SignalStrengthUpdateRequest;

    invoke-static {p0}, Lcom/android/internal/telephony/SignalStrengthController;->isSignalReportRequestedWhileIdle(Landroid/telephony/SignalStrengthUpdateRequest;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private blacklist localLog(Ljava/lang/String;)V
    .registers 4

    .line 1625
    const-string v0, "SSCtr"

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1626
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SSCtr: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 2

    .line 1616
    const-string v0, "SSCtr"

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2

    .line 1620
    const-string v0, "SSCtr"

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist maybeOverrideSignalStrengthForTest(Landroid/telephony/SignalStrength;)Landroid/telephony/SignalStrength;
    .registers 3
    .param p1    # Landroid/telephony/SignalStrength;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 590
    sget-boolean v0, Lcom/android/internal/telephony/util/TelephonyUtils;->IS_DEBUGGABLE:Z

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getTelephonyTester()Lcom/android/internal/telephony/TelephonyTester;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 591
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getTelephonyTester()Lcom/android/internal/telephony/TelephonyTester;

    move-result-object p0

    .line 592
    invoke-virtual {p0}, Lcom/android/internal/telephony/TelephonyTester;->getOverriddenSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object p0

    .line 591
    invoke-static {p0, p1}, Ljava/util/Objects;->requireNonNullElse(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object p1, p0

    check-cast p1, Landroid/telephony/SignalStrength;

    :cond_1d
    return-object p1
.end method

.method private blacklist onCarrierConfigurationChanged(I)V
    .registers 3

    .line 1414
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    if-eq p1, v0, :cond_9

    return-void

    .line 1416
    :cond_9
    invoke-direct {p0}, Lcom/android/internal/telephony/SignalStrengthController;->getCarrierConfig()Landroid/os/PersistableBundle;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    .line 1417
    const-string p1, "Carrier Config changed."

    invoke-static {p1}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 1419
    invoke-virtual {p0}, Lcom/android/internal/telephony/SignalStrengthController;->updateArfcnLists()V

    .line 1420
    invoke-virtual {p0}, Lcom/android/internal/telephony/SignalStrengthController;->updateReportingCriteria()V

    .line 1421
    new-instance p1, Landroid/telephony/SignalStrength;

    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    invoke-direct {p1, v0}, Landroid/telephony/SignalStrength;-><init>(Landroid/telephony/SignalStrength;)V

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->updateSignalStrength(Landroid/telephony/SignalStrength;)V

    return-void
.end method

.method private blacklist onReset()V
    .registers 1

    .line 319
    invoke-direct {p0}, Lcom/android/internal/telephony/SignalStrengthController;->setDefaultSignalStrengthReportingCriteria()V

    return-void
.end method

.method private blacklist onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 4

    .line 1597
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1601
    :cond_7
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNTNConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v1

    if-eq v0, v1, :cond_37

    .line 1602
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onServiceStateChanged: update it to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 1603
    invoke-virtual {p0}, Lcom/android/internal/telephony/SignalStrengthController;->updateReportingCriteria()V

    .line 1604
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNTNConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_37
    return-void
.end method

.method private blacklist setDefaultSignalStrengthReportingCriteria()V
    .registers 8

    .line 771
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 773
    sget-object v1, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->GERAN:[I

    const/4 v2, 0x1

    .line 774
    invoke-static {v2, v1, v2, v2}, Lcom/android/internal/telephony/SignalStrengthController;->createSignalThresholdsInfo(I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 773
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 779
    sget-object v1, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->UTRAN:[I

    const/4 v3, 0x2

    .line 780
    invoke-static {v3, v1, v3, v2}, Lcom/android/internal/telephony/SignalStrengthController;->createSignalThresholdsInfo(I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 779
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 785
    sget-object v1, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->EUTRAN_RSRP:[I

    const/4 v4, 0x3

    .line 786
    invoke-static {v4, v1, v4, v2}, Lcom/android/internal/telephony/SignalStrengthController;->createSignalThresholdsInfo(I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 785
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 791
    sget-object v1, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->CDMA2000:[I

    const/4 v5, 0x4

    .line 792
    invoke-static {v2, v1, v5, v2}, Lcom/android/internal/telephony/SignalStrengthController;->createSignalThresholdsInfo(I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 791
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 798
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1, v5}, Lcom/android/internal/telephony/Phone;->getHalVersion(I)Lcom/android/internal/telephony/HalVersion;

    move-result-object v1

    sget-object v6, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v1, v6}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v1

    if-eqz v1, :cond_79

    .line 799
    sget-object v1, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->EUTRAN_RSRQ:[I

    const/4 v6, 0x0

    .line 800
    invoke-static {v5, v1, v4, v6}, Lcom/android/internal/telephony/SignalStrengthController;->createSignalThresholdsInfo(I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 799
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x5

    .line 805
    sget-object v5, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->EUTRAN_RSSNR:[I

    .line 806
    invoke-static {v1, v5, v4, v2}, Lcom/android/internal/telephony/SignalStrengthController;->createSignalThresholdsInfo(I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 805
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 813
    sget-object v1, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->NGRAN_SSRSRP:[I

    const/4 v4, 0x6

    .line 814
    invoke-static {v4, v1, v4, v2}, Lcom/android/internal/telephony/SignalStrengthController;->createSignalThresholdsInfo(I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 813
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x7

    .line 819
    sget-object v2, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->NGRAN_SSRSRQ:[I

    .line 820
    invoke-static {v1, v2, v4, v6}, Lcom/android/internal/telephony/SignalStrengthController;->createSignalThresholdsInfo(I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 819
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x8

    .line 825
    sget-object v2, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->NGRAN_SSSINR:[I

    .line 826
    invoke-static {v1, v2, v4, v6}, Lcom/android/internal/telephony/SignalStrengthController;->createSignalThresholdsInfo(I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 825
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x9

    .line 831
    sget-object v2, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->UTRAN_ECNO:[I

    .line 832
    invoke-static {v1, v2, v3, v6}, Lcom/android/internal/telephony/SignalStrengthController;->createSignalThresholdsInfo(I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 831
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 839
    :cond_79
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SignalStrengthController;->consolidatedAndSetReportingCriteria(Ljava/util/List;)V

    return-void
.end method

.method private blacklist shouldRefreshSignalStrength()Z
    .registers 7

    .line 608
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 612
    iget-wide v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrengthUpdatedTime:J

    cmp-long v4, v2, v0

    const/4 v5, 0x0

    if-gtz v4, :cond_14

    sub-long/2addr v0, v2

    sget-wide v2, Lcom/android/internal/telephony/SignalStrengthController;->SIGNAL_STRENGTH_REFRESH_THRESHOLD_IN_MS:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_13

    goto :goto_14

    :cond_13
    return v5

    .line 616
    :cond_14
    :goto_14
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 617
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 618
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 617
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubscriptionInfoList(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    .line 620
    invoke-static {v0}, Lcom/android/internal/telephony/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_6c

    .line 621
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 625
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->isOpportunistic()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 626
    iget-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v2

    .line 627
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v1

    .line 628
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    if-eqz v1, :cond_3b

    .line 630
    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getDataRegistrationState()I

    move-result v1

    if-nez v1, :cond_3b

    return v3

    :cond_6c
    return v5
.end method

.method private blacklist updateAlwaysReportSignalStrength()V
    .registers 4

    .line 1269
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 1270
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalRequestRecords:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda5;-><init>(I)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    .line 1275
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/Phone;->setAlwaysReportSignalStrength(Z)V

    return-void
.end method

.method private blacklist updateSignalStrength(Landroid/telephony/SignalStrength;)V
    .registers 4
    .param p1    # Landroid/telephony/SignalStrength;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 572
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->maybeOverrideSignalStrengthForTest(Landroid/telephony/SignalStrength;)Landroid/telephony/SignalStrength;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    .line 573
    iget-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object p1

    if-eqz p1, :cond_18

    .line 575
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    iget-object p1, p1, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v0, v1, p1}, Landroid/telephony/SignalStrength;->updateLevel(Landroid/os/PersistableBundle;Landroid/telephony/ServiceState;)V

    goto :goto_1d

    .line 577
    :cond_18
    const-string p1, "updateSignalStrength: serviceStateTracker is null"

    invoke-static {p1}, Lcom/android/internal/telephony/SignalStrengthController;->loge(Ljava/lang/String;)V

    .line 579
    :goto_1d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrengthUpdatedTime:J

    .line 580
    invoke-virtual {p0}, Lcom/android/internal/telephony/SignalStrengthController;->notifySignalStrength()V

    return-void
.end method

.method private static blacklist validateAndCreateSignalThresholdInfo(I[I[IIZ)Landroid/telephony/SignalThresholdInfo;
    .registers 9
    .param p1    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1443
    :try_start_0
    new-instance v0, Landroid/telephony/SignalThresholdInfo$Builder;

    invoke-direct {v0}, Landroid/telephony/SignalThresholdInfo$Builder;-><init>()V

    .line 1444
    invoke-virtual {v0, p0}, Landroid/telephony/SignalThresholdInfo$Builder;->setSignalMeasurementType(I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v0

    .line 1445
    invoke-virtual {v0, p1}, Landroid/telephony/SignalThresholdInfo$Builder;->setThresholds([I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v0

    .line 1446
    invoke-virtual {v0, p3}, Landroid/telephony/SignalThresholdInfo$Builder;->setRadioAccessNetworkType(I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v0

    .line 1447
    invoke-virtual {v0, p4}, Landroid/telephony/SignalThresholdInfo$Builder;->setIsEnabled(Z)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v0

    .line 1448
    invoke-virtual {v0}, Landroid/telephony/SignalThresholdInfo$Builder;->build()Landroid/telephony/SignalThresholdInfo;

    move-result-object p0
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_19} :catch_1a

    goto :goto_76

    .line 1453
    :catch_1a
    new-instance v0, Landroid/telephony/SignalThresholdInfo$Builder;

    invoke-direct {v0}, Landroid/telephony/SignalThresholdInfo$Builder;-><init>()V

    .line 1454
    invoke-virtual {v0, p0}, Landroid/telephony/SignalThresholdInfo$Builder;->setSignalMeasurementType(I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v0

    .line 1455
    invoke-virtual {v0, p2}, Landroid/telephony/SignalThresholdInfo$Builder;->setThresholds([I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v0

    .line 1456
    invoke-virtual {v0, p3}, Landroid/telephony/SignalThresholdInfo$Builder;->setRadioAccessNetworkType(I)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v0

    .line 1457
    invoke-virtual {v0, p4}, Landroid/telephony/SignalThresholdInfo$Builder;->setIsEnabled(Z)Landroid/telephony/SignalThresholdInfo$Builder;

    move-result-object v0

    .line 1458
    invoke-virtual {v0}, Landroid/telephony/SignalThresholdInfo$Builder;->build()Landroid/telephony/SignalThresholdInfo;

    move-result-object v0

    .line 1460
    const-string v1, "28232bc4-78ff-447e-b597-7c054c802407"

    .line 1461
    invoke-static {v1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid parameter to generate SignalThresholdInfo: measurementType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", thresholds="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1464
    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", RAN="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", isEnabled="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ". Replaced with default thresholds: "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1467
    invoke-static {p2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1460
    invoke-static {v1, p0}, Landroid/telephony/AnomalyReporter;->reportAnomaly(Ljava/util/UUID;Ljava/lang/String;)V

    move-object p0, v0

    :goto_76
    return-object p0
.end method


# virtual methods
.method public blacklist clearSignalStrengthUpdateRequest(IILandroid/telephony/SignalStrengthUpdateRequest;Landroid/os/Message;)V
    .registers 7
    .param p3    # Landroid/telephony/SignalStrengthUpdateRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/os/Message;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1090
    new-instance v0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;-><init>(Lcom/android/internal/telephony/SignalStrengthController;IILandroid/telephony/SignalStrengthUpdateRequest;)V

    .line 1091
    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, v0, p4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p4, 0x2

    invoke-virtual {p0, p4, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p4

    invoke-virtual {p0, p4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1094
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "clearSignalStrengthUpdateRequest subId="

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " callingUid="

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " request="

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method blacklist dispose()V
    .registers 2

    .line 311
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0, p0}, Lcom/android/internal/telephony/CommandsInterface;->unSetOnSignalStrengthUpdate(Landroid/os/Handler;)V

    return-void
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 1052
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SignalStrengthController - phoneId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1053
    const-string v0, "SignalStrengthController - Log Begin ----"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1054
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1055
    const-string p1, "SignalStrengthController - Log End ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1057
    new-instance p1, Lcom/android/internal/telephony/IndentingPrintWriter;

    const-string p3, "  "

    invoke-direct {p1, p2, p3}, Lcom/android/internal/telephony/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 1058
    invoke-virtual {p1}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 1059
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mSignalRequestRecords="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalRequestRecords:Ljava/util/List;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1060
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " mLastSignalStrength="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLastSignalStrength:Landroid/telephony/SignalStrength;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1061
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " mSignalStrength="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1062
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " mLteRsrpBoost="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLteRsrpBoost:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1063
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " mNrRsrpBoost="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNrRsrpBoost:[I

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1064
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " mEarfcnPairListForRsrpBoost="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mEarfcnPairListForRsrpBoost:Ljava/util/ArrayList;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1065
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " mNrarfcnRangeListForRsrpBoost="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNrarfcnRangeListForRsrpBoost:Ljava/util/ArrayList;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1066
    invoke-virtual {p1}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 1067
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

.method public blacklist getConsolidatedSignalThresholds(II[II)[I
    .registers 12
    .param p3    # [I
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1117
    new-instance v0, Ljava/util/TreeSet;

    new-instance v1, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda4;

    invoke-direct {v1, p4}, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda4;-><init>(I)V

    invoke-direct {v0, v1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    const/4 p4, 0x0

    if-eqz p3, :cond_1d

    .line 1125
    array-length v1, p3

    move v2, p4

    :goto_f
    if-ge v2, v1, :cond_1d

    aget v3, p3, v2

    .line 1126
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 1130
    :cond_1d
    iget-object p3, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p3}, Lcom/android/internal/telephony/Phone;->isDeviceIdle()Z

    move-result p3

    .line 1131
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 1135
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalRequestRecords:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2f
    :goto_2f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;

    .line 1136
    iget v3, v2, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mSubId:I

    if-ne v1, v3, :cond_2f

    if-eqz p3, :cond_4a

    iget-object v3, v2, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mRequest:Landroid/telephony/SignalStrengthUpdateRequest;

    .line 1137
    invoke-virtual {v3}, Landroid/telephony/SignalStrengthUpdateRequest;->isReportingRequestedWhileIdle()Z

    move-result v3

    if-nez v3, :cond_4a

    goto :goto_2f

    .line 1140
    :cond_4a
    iget-object v2, v2, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mRequest:Landroid/telephony/SignalStrengthUpdateRequest;

    invoke-virtual {v2}, Landroid/telephony/SignalStrengthUpdateRequest;->getSignalThresholdInfos()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_54
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/SignalThresholdInfo;

    .line 1141
    invoke-static {p1, p2, v3}, Lcom/android/internal/telephony/SignalStrengthController;->isRanAndSignalMeasurementTypeMatch(IILandroid/telephony/SignalThresholdInfo;)Z

    move-result v4

    if-eqz v4, :cond_54

    .line 1142
    invoke-virtual {v3}, Landroid/telephony/SignalThresholdInfo;->getThresholds()[I

    move-result-object v3

    array-length v4, v3

    move v5, p4

    :goto_6c
    if-ge v5, v4, :cond_54

    aget v6, v3, v5

    .line 1143
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_6c

    .line 1149
    :cond_7a
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result p0

    new-array p0, p0, [I

    .line 1151
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_84
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    add-int/lit8 p3, p4, 0x1

    .line 1152
    aput p2, p0, p4

    move p4, p3

    goto :goto_84

    :cond_9a
    return-object p0
.end method

.method public blacklist getMinimumHysteresisDb(ZII[I)I
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 893
    invoke-direct {p0, p2, p3}, Lcom/android/internal/telephony/SignalStrengthController;->getHysteresisDbFromCarrierConfig(II)I

    move-result v0

    if-eqz p1, :cond_12

    .line 898
    invoke-direct {p0, p2, p3}, Lcom/android/internal/telephony/SignalStrengthController;->getHysteresisDbFromSignalThresholdInfoRequests(II)I

    move-result p1

    .line 901
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 904
    invoke-direct {p0, p1, p4}, Lcom/android/internal/telephony/SignalStrengthController;->computeHysteresisDbOnSmallestThresholdDelta(I[I)I

    move-result v0

    :cond_12
    return v0
.end method

.method public blacklist getSignalStrength()Landroid/telephony/SignalStrength;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 600
    invoke-direct {p0}, Lcom/android/internal/telephony/SignalStrengthController;->shouldRefreshSignalStrength()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 601
    const-string v0, "getSignalStrength() refreshing signal strength."

    invoke-static {v0}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    const/4 v0, 0x7

    .line 602
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 604
    :cond_13
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    return-object p0
.end method

.method public blacklist getSignalStrengthFromCi()V
    .registers 3

    .line 325
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/internal/telephony/CommandsInterface;->getSignalStrength(Landroid/os/Message;)V

    return-void
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 8

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "received event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 194
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_114

    .line 305
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unhandled message with number: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    goto/16 :goto_112

    .line 300
    :pswitch_34
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/telephony/ServiceState;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->onServiceStateChanged(Landroid/telephony/ServiceState;)V

    goto/16 :goto_112

    .line 294
    :pswitch_41
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 295
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->onSignalStrengthResult(Landroid/os/AsyncResult;)V

    goto/16 :goto_112

    .line 287
    :pswitch_4a
    iget-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/android/internal/telephony/CommandsInterface;->getSignalStrength(Landroid/os/Message;)V

    goto/16 :goto_112

    .line 275
    :pswitch_57
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_61

    return-void

    .line 279
    :cond_61
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 280
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->onSignalStrengthResult(Landroid/os/AsyncResult;)V

    goto/16 :goto_112

    .line 197
    :pswitch_6a
    invoke-direct {p0}, Lcom/android/internal/telephony/SignalStrengthController;->onReset()V

    goto/16 :goto_112

    .line 266
    :pswitch_6f
    invoke-virtual {p0}, Lcom/android/internal/telephony/SignalStrengthController;->updateReportingCriteria()V

    goto/16 :goto_112

    .line 236
    :pswitch_74
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 238
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;

    .line 239
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/os/Message;

    .line 242
    iget-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalRequestRecords:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 243
    :cond_86
    :goto_86
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b1

    .line 244
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;

    .line 245
    iget-object v4, v3, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mRequest:Landroid/telephony/SignalStrengthUpdateRequest;

    invoke-virtual {v4}, Landroid/telephony/SignalStrengthUpdateRequest;->getLiveToken()Landroid/os/IBinder;

    move-result-object v4

    iget-object v5, v0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mRequest:Landroid/telephony/SignalStrengthUpdateRequest;

    invoke-virtual {v5}, Landroid/telephony/SignalStrengthUpdateRequest;->getLiveToken()Landroid/os/IBinder;

    move-result-object v5

    invoke-interface {v4, v5}, Landroid/os/IBinder;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_86

    .line 247
    :try_start_a4
    iget-object v4, v3, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mRequest:Landroid/telephony/SignalStrengthUpdateRequest;

    invoke-virtual {v4}, Landroid/telephony/SignalStrengthUpdateRequest;->getLiveToken()Landroid/os/IBinder;

    move-result-object v4

    invoke-interface {v4, v3, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_ad
    .catch Ljava/util/NoSuchElementException; {:try_start_a4 .. :try_end_ad} :catch_ad

    .line 251
    :catch_ad
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_86

    .line 255
    :cond_b1
    invoke-direct {p0}, Lcom/android/internal/telephony/SignalStrengthController;->updateAlwaysReportSignalStrength()V

    .line 256
    invoke-virtual {p0}, Lcom/android/internal/telephony/SignalStrengthController;->updateReportingCriteria()V

    if-eqz p1, :cond_112

    .line 259
    invoke-static {p1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    .line 260
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_112

    .line 200
    :pswitch_c0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 202
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;

    .line 203
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/os/Message;

    .line 204
    invoke-static {p1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v2

    .line 207
    iget-object v3, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalRequestRecords:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda3;

    invoke-direct {v4, v0}, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;)V

    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v3

    if-eqz v3, :cond_ee

    .line 211
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "setSignalStrengthUpdateRequest called again with same subId"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    iput-object p0, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 213
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_112

    .line 218
    :cond_ee
    :try_start_ee
    iget-object v3, v0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mRequest:Landroid/telephony/SignalStrengthUpdateRequest;

    invoke-virtual {v3}, Landroid/telephony/SignalStrengthUpdateRequest;->getLiveToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-interface {v3, v0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_f7
    .catch Landroid/os/RemoteException; {:try_start_ee .. :try_end_f7} :catch_106
    .catch Ljava/lang/NullPointerException; {:try_start_ee .. :try_end_f7} :catch_106

    .line 226
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalRequestRecords:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 228
    invoke-direct {p0}, Lcom/android/internal/telephony/SignalStrengthController;->updateAlwaysReportSignalStrength()V

    .line 229
    invoke-virtual {p0}, Lcom/android/internal/telephony/SignalStrengthController;->updateReportingCriteria()V

    .line 231
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_112

    .line 220
    :catch_106
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Signal request client is already dead."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    iput-object p0, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 222
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_112
    :goto_112
    return-void

    nop

    :pswitch_data_114
    .packed-switch 0x1
        :pswitch_c0
        :pswitch_74
        :pswitch_6f
        :pswitch_6a
        :pswitch_6a
        :pswitch_57
        :pswitch_4a
        :pswitch_41
        :pswitch_57
        :pswitch_34
    .end packed-switch
.end method

.method public blacklist notifySignalStrength()V
    .registers 3

    .line 1013
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLastSignalStrength:Landroid/telephony/SignalStrength;

    invoke-virtual {v0, v1}, Landroid/telephony/SignalStrength;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 1015
    :try_start_a
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrengthChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    .line 1016
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->notifySignalStrength()V

    .line 1017
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    iput-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLastSignalStrength:Landroid/telephony/SignalStrength;
    :try_end_18
    .catch Ljava/lang/NullPointerException; {:try_start_a .. :try_end_18} :catch_19

    goto :goto_33

    :catch_19
    move-exception p0

    .line 1019
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateSignalStrength() Phone already destroyed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "SignalStrength not notified"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/SignalStrengthController;->loge(Ljava/lang/String;)V

    :cond_33
    :goto_33
    return-void
.end method

.method public blacklist onDeviceIdleStateChanged(Z)V
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1177
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDeviceIdleStateChanged isDeviceIdle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method protected blacklist onSignalStrengthResult(Landroid/os/AsyncResult;)V
    .registers 9
    .param p1    # Landroid/os/AsyncResult;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 470
    sget-boolean v0, Lcom/android/internal/telephony/SignalStrengthController;->DBG_SIGNAL_SMOOTHING:Z

    const-string v1, ", raw:"

    if-eqz v0, :cond_3b

    .line 471
    iget-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    if-eqz v2, :cond_36

    .line 472
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "old:{level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    invoke-virtual {v3}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    invoke-virtual {v3}, Landroid/telephony/SignalStrength;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "}, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 473
    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    goto :goto_3d

    .line 475
    :cond_36
    const-string v2, "mSignalStrength == null!)"

    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 479
    :cond_3b
    const-string v2, ""

    :goto_3d
    sget-boolean v3, Lcom/android/internal/telephony/SignalStrengthController;->FEATURE_SIGNAL_SMOOTHING:Z

    if-eqz v3, :cond_1da

    .line 481
    :try_start_41
    iget-object v3, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v3

    .line 483
    iget-object v4, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v4, :cond_60

    iget-object v4, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v4, :cond_60

    .line 484
    check-cast v4, Landroid/telephony/SignalStrength;

    iput-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewSignalStrengthForSmooth:Landroid/telephony/SignalStrength;

    if-eqz v3, :cond_7d

    .line 486
    iget-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    iget-object v5, v3, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v4, p1, v5}, Landroid/telephony/SignalStrength;->updateLevel(Landroid/os/PersistableBundle;Landroid/telephony/ServiceState;)V

    goto :goto_7d

    :catch_5d
    move-exception p0

    goto/16 :goto_1c5

    .line 489
    :cond_60
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onSignalStrengthResult() mNewSignalStrengthForSmooth Exception from RIL : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 490
    new-instance p1, Landroid/telephony/SignalStrength;

    invoke-direct {p1}, Landroid/telephony/SignalStrength;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewSignalStrengthForSmooth:Landroid/telephony/SignalStrength;

    :cond_7d
    :goto_7d
    if-eqz v0, :cond_95

    .line 494
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "signalsmoth onSignalStrengthResult.mNewSignalStrengthForSmooth:"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewSignalStrengthForSmooth:Landroid/telephony/SignalStrength;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 496
    :cond_95
    iget-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result p1

    .line 497
    iget-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v4}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v4

    invoke-virtual {v4}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v5, p1, :cond_af

    if-eq v5, v4, :cond_b2

    :cond_af
    const/4 v4, 0x3

    if-ne v4, p1, :cond_b4

    :cond_b2
    move p1, v5

    goto :goto_b5

    :cond_b4
    move p1, v6

    .line 506
    :goto_b5
    iget-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewSignalStrengthForSmooth:Landroid/telephony/SignalStrength;

    invoke-virtual {v4}, Landroid/telephony/SignalStrength;->getDbm()I

    move-result v4

    iput v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->newSignalStrengthDbm:I

    .line 507
    iget-object v3, v3, Lcom/android/internal/telephony/ServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getRilVoiceRadioTechnology()I

    move-result v3

    iput v3, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewRilVoiceRadioTechnology:I

    .line 508
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "signalsmoth onSignalStrengthResult.oldSignalStrengthDbm:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->oldSignalStrengthDbm:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ". newSignalStrengthDbm:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->newSignalStrengthDbm:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 510
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "signalsmoth onSignalStrengthResult.mOldRilVoiceRadioTechnology:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mOldRilVoiceRadioTechnology:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ". mNewRilVoiceRadioTechnology:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewRilVoiceRadioTechnology:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 512
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "signalsmoth onSignalStrengthResult.mHandler_SignalStrengthCustom.hasMessages: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mHandler_SignalStrengthCustom:Landroid/os/Handler;

    invoke-virtual {v4, v6}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 514
    iget v3, p0, Lcom/android/internal/telephony/SignalStrengthController;->mOldRilVoiceRadioTechnology:I

    iget v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewRilVoiceRadioTechnology:I

    if-ne v3, v4, :cond_163

    if-eq p1, v5, :cond_163

    iget p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->newSignalStrengthDbm:I

    iget v3, p0, Lcom/android/internal/telephony/SignalStrengthController;->oldSignalStrengthDbm:I

    if-gt p1, v3, :cond_163

    const v4, 0x7fffffff

    if-eq v3, v4, :cond_163

    if-ne p1, v3, :cond_13d

    iget-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mHandler_SignalStrengthCustom:Landroid/os/Handler;

    .line 519
    invoke-virtual {p1, v6}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-eqz p1, :cond_13d

    goto :goto_163

    .line 535
    :cond_13d
    iget p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->newSignalStrengthDbm:I

    iget v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->oldSignalStrengthDbm:I

    if-ge p1, v0, :cond_1c0

    iget-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mHandler_SignalStrengthCustom:Landroid/os/Handler;

    .line 536
    invoke-virtual {p1, v6}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_1c0

    .line 538
    const-string p1, "onSignalStrengthResult sendMessageDelayed..."

    invoke-static {p1}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 539
    new-instance p1, Landroid/os/Message;

    invoke-direct {p1}, Landroid/os/Message;-><init>()V

    .line 540
    iput v6, p1, Landroid/os/Message;->what:I

    .line 541
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewSignalStrengthForSmooth:Landroid/telephony/SignalStrength;

    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 542
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mHandler_SignalStrengthCustom:Landroid/os/Handler;

    const-wide/16 v1, 0x4e20

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1c0

    .line 520
    :cond_163
    :goto_163
    iget-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mHandler_SignalStrengthCustom:Landroid/os/Handler;

    invoke-virtual {p1, v6}, Landroid/os/Handler;->removeMessages(I)V

    .line 522
    iget-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewSignalStrengthForSmooth:Landroid/telephony/SignalStrength;

    iput-object p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    if-eqz v0, :cond_1a3

    if-eqz p1, :cond_19b

    .line 525
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "new:{level:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    invoke-virtual {v0}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    .line 526
    invoke-virtual {v0}, Landroid/telephony/SignalStrength;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 528
    :cond_19b
    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 529
    const-string p1, "onSignalStrengthResult no delay notifySignalStrength()..."

    invoke-static {p1}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 531
    :cond_1a3
    invoke-virtual {p0}, Lcom/android/internal/telephony/SignalStrengthController;->notifySignalStrength()V

    .line 532
    iget p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->newSignalStrengthDbm:I

    iput p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->oldSignalStrengthDbm:I

    .line 533
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "signalsmoth onSignalStrengthResult.set oldSignalStrengthDbm:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->oldSignalStrengthDbm:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    .line 546
    :cond_1c0
    :goto_1c0
    iget p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNewRilVoiceRadioTechnology:I

    iput p1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mOldRilVoiceRadioTechnology:I
    :try_end_1c4
    .catch Ljava/lang/NullPointerException; {:try_start_41 .. :try_end_1c4} :catch_5d

    return-void

    .line 549
    :goto_1c5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "signalsmoth onSignalStrengthResult catch:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/SignalStrengthController;->log(Ljava/lang/String;)V

    return-void

    .line 556
    :cond_1da
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_1e5

    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v0, :cond_1e5

    .line 557
    check-cast v0, Landroid/telephony/SignalStrength;

    goto :goto_200

    .line 559
    :cond_1e5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSignalStrengthResult() Exception from RIL : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/SignalStrengthController;->loge(Ljava/lang/String;)V

    .line 560
    new-instance v0, Landroid/telephony/SignalStrength;

    invoke-direct {v0}, Landroid/telephony/SignalStrength;-><init>()V

    .line 562
    :goto_200
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SignalStrengthController;->updateSignalStrength(Landroid/telephony/SignalStrength;)V

    return-void
.end method

.method public blacklist registerForSignalStrengthChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 5

    .line 1032
    new-instance v0, Lcom/android/internal/telephony/Registrant;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/internal/telephony/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1033
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrengthChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/RegistrantList;->add(Lcom/android/internal/telephony/Registrant;)V

    return-void
.end method

.method public blacklist setSignalStrengthDefaultValues()V
    .registers 3

    .line 1006
    new-instance v0, Landroid/telephony/SignalStrength;

    invoke-direct {v0}, Landroid/telephony/SignalStrength;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SignalStrengthController;->maybeOverrideSignalStrengthForTest(Landroid/telephony/SignalStrength;)Landroid/telephony/SignalStrength;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrength:Landroid/telephony/SignalStrength;

    .line 1007
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrengthUpdatedTime:J

    return-void
.end method

.method public blacklist setSignalStrengthUpdateRequest(IILandroid/telephony/SignalStrengthUpdateRequest;Landroid/os/Message;)V
    .registers 7
    .param p3    # Landroid/telephony/SignalStrengthUpdateRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1075
    new-instance v0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;-><init>(Lcom/android/internal/telephony/SignalStrengthController;IILandroid/telephony/SignalStrengthUpdateRequest;)V

    .line 1076
    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, v0, p4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p4, 0x1

    invoke-virtual {p0, p4, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p4

    invoke-virtual {p0, p4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1079
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setSignalStrengthUpdateRequest subId="

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " callingUid="

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " request="

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/SignalStrengthController;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method public blacklist shouldEnableSignalThresholdForAppRequest(IIIZ)Z
    .registers 8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1191
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalRequestRecords:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;

    .line 1192
    iget v1, v0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mSubId:I

    if-eq p3, v1, :cond_17

    goto :goto_6

    .line 1195
    :cond_17
    iget-object v1, v0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mRequest:Landroid/telephony/SignalStrengthUpdateRequest;

    invoke-virtual {v1}, Landroid/telephony/SignalStrengthUpdateRequest;->getSignalThresholdInfos()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SignalThresholdInfo;

    .line 1196
    invoke-static {p1, p2, v2}, Lcom/android/internal/telephony/SignalStrengthController;->isRanAndSignalMeasurementTypeMatch(IILandroid/telephony/SignalThresholdInfo;)Z

    move-result v2

    if-eqz v2, :cond_21

    if-eqz p4, :cond_3d

    iget-object v2, v0, Lcom/android/internal/telephony/SignalStrengthController$SignalRequestRecord;->mRequest:Landroid/telephony/SignalStrengthUpdateRequest;

    .line 1197
    invoke-static {v2}, Lcom/android/internal/telephony/SignalStrengthController;->isSignalReportRequestedWhileIdle(Landroid/telephony/SignalStrengthUpdateRequest;)Z

    move-result v2

    if-eqz v2, :cond_21

    :cond_3d
    const/4 p0, 0x1

    return p0

    :cond_3f
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist shouldHonorSystemThresholds()Z
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1162
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isDeviceIdle()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 1166
    :cond_a
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 1167
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalRequestRecords:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/SignalStrengthController$$ExternalSyntheticLambda2;-><init>(I)V

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public blacklist unregisterForSignalStrengthChanged(Landroid/os/Handler;)V
    .registers 2

    .line 1041
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mSignalStrengthChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    return-void
.end method

.method blacklist updateArfcnLists()V
    .registers 5

    .line 1279
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mRsrpBoostLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1280
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v2, "lte_earfcns_rsrp_boost_int"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLteRsrpBoost:I

    .line 1282
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v2, "boosted_lte_earfcns_string_array"

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1284
    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->convertEarfcnStringArrayToPairList([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mEarfcnPairListForRsrpBoost:Ljava/util/ArrayList;

    .line 1287
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v2, "nrarfcns_rsrp_boost_int_array"

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNrRsrpBoost:[I

    .line 1289
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v2, "boosted_nrarfcns_string_array"

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1291
    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->convertEarfcnStringArrayToPairList([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNrarfcnRangeListForRsrpBoost:Ljava/util/ArrayList;

    .line 1294
    iget-object v2, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNrRsrpBoost:[I

    if-nez v2, :cond_3a

    if-nez v1, :cond_49

    :cond_3a
    if-eqz v2, :cond_3e

    if-eqz v1, :cond_49

    :cond_3e
    if-eqz v2, :cond_56

    if-eqz v1, :cond_56

    array-length v2, v2

    .line 1297
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eq v2, v1, :cond_56

    .line 1298
    :cond_49
    const-string v1, "Invalid parameters for NR RSRP boost"

    invoke-static {v1}, Lcom/android/internal/telephony/SignalStrengthController;->loge(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 1299
    iput-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNrRsrpBoost:[I

    .line 1300
    iput-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNrarfcnRangeListForRsrpBoost:Ljava/util/ArrayList;

    goto :goto_56

    :catchall_54
    move-exception p0

    goto :goto_58

    .line 1302
    :cond_56
    :goto_56
    monitor-exit v0

    return-void

    :goto_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_3 .. :try_end_59} :catchall_54

    throw p0
.end method

.method public blacklist updateReportingCriteria()V
    .registers 12
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 645
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 647
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v2, "gsm_rssi_thresholds_int_array"

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_19

    .line 650
    sget-object v3, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->GERAN:[I

    .line 651
    invoke-static {v2, v1, v3, v2, v2}, Lcom/android/internal/telephony/SignalStrengthController;->validateAndCreateSignalThresholdInfo(I[I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 650
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 659
    :cond_19
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v3, "wcdma_rscp_thresholds_int_array"

    invoke-virtual {v1, v3}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    const/4 v3, 0x2

    if-eqz v1, :cond_2d

    .line 662
    sget-object v4, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->UTRAN:[I

    .line 663
    invoke-static {v3, v1, v4, v3, v2}, Lcom/android/internal/telephony/SignalStrengthController;->validateAndCreateSignalThresholdInfo(I[I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 662
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 671
    :cond_2d
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    invoke-direct {p0}, Lcom/android/internal/telephony/SignalStrengthController;->isUsingNonTerrestrialNetwork()Z

    move-result v4

    if-eqz v4, :cond_38

    .line 672
    const-string v4, "parameters_used_for_ntn_lte_signal_bar_int"

    goto :goto_3a

    .line 673
    :cond_38
    const-string v4, "parameters_used_for_lte_signal_bar_int"

    .line 671
    :goto_3a
    invoke-virtual {v1, v4, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 675
    iget-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    invoke-direct {p0}, Lcom/android/internal/telephony/SignalStrengthController;->isUsingNonTerrestrialNetwork()Z

    move-result v5

    if-eqz v5, :cond_49

    .line 676
    const-string v5, "ntn_lte_rsrp_thresholds_int_array"

    goto :goto_4b

    .line 677
    :cond_49
    const-string v5, "lte_rsrp_thresholds_int_array"

    .line 675
    :goto_4b
    invoke-virtual {v4, v5}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v4

    const/4 v5, 0x3

    const/4 v6, 0x0

    if-eqz v4, :cond_63

    .line 679
    sget-object v7, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->EUTRAN_RSRP:[I

    and-int/lit8 v8, v1, 0x1

    if-eqz v8, :cond_5b

    move v8, v2

    goto :goto_5c

    :cond_5b
    move v8, v6

    .line 680
    :goto_5c
    invoke-static {v5, v4, v7, v5, v8}, Lcom/android/internal/telephony/SignalStrengthController;->validateAndCreateSignalThresholdInfo(I[I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v4

    .line 679
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 688
    :cond_63
    iget-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v7, 0x4

    invoke-virtual {v4, v7}, Lcom/android/internal/telephony/Phone;->getHalVersion(I)Lcom/android/internal/telephony/HalVersion;

    move-result-object v4

    sget-object v8, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_1_5:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v4, v8}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v4

    if-eqz v4, :cond_125

    .line 689
    iget-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    invoke-direct {p0}, Lcom/android/internal/telephony/SignalStrengthController;->isUsingNonTerrestrialNetwork()Z

    move-result v8

    if-eqz v8, :cond_7d

    .line 690
    const-string v8, "ntn_lte_rsrq_thresholds_int_array"

    goto :goto_7f

    .line 691
    :cond_7d
    const-string v8, "lte_rsrq_thresholds_int_array"

    .line 689
    :goto_7f
    invoke-virtual {v4, v8}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v4

    if-eqz v4, :cond_95

    .line 693
    sget-object v8, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->EUTRAN_RSRQ:[I

    and-int/lit8 v9, v1, 0x2

    if-eqz v9, :cond_8d

    move v9, v2

    goto :goto_8e

    :cond_8d
    move v9, v6

    .line 694
    :goto_8e
    invoke-static {v7, v4, v8, v5, v9}, Lcom/android/internal/telephony/SignalStrengthController;->validateAndCreateSignalThresholdInfo(I[I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v4

    .line 693
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 702
    :cond_95
    iget-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    invoke-direct {p0}, Lcom/android/internal/telephony/SignalStrengthController;->isUsingNonTerrestrialNetwork()Z

    move-result v8

    if-eqz v8, :cond_a0

    .line 703
    const-string v8, "ntn_lte_rssnr_thresholds_int_array"

    goto :goto_a2

    .line 704
    :cond_a0
    const-string v8, "lte_rssnr_thresholds_int_array"

    .line 702
    :goto_a2
    invoke-virtual {v4, v8}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v4

    if-eqz v4, :cond_b8

    .line 706
    sget-object v8, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->EUTRAN_RSSNR:[I

    and-int/2addr v1, v7

    if-eqz v1, :cond_af

    move v1, v2

    goto :goto_b0

    :cond_af
    move v1, v6

    :goto_b0
    const/4 v9, 0x5

    .line 707
    invoke-static {v9, v4, v8, v5, v1}, Lcom/android/internal/telephony/SignalStrengthController;->validateAndCreateSignalThresholdInfo(I[I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 706
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 715
    :cond_b8
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v4, "parameters_use_for_5g_nr_signal_bar_int"

    invoke-virtual {v1, v4, v2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 717
    iget-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v5, "5g_nr_ssrsrp_thresholds_int_array"

    invoke-virtual {v4, v5}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v4

    const/4 v5, 0x6

    if-eqz v4, :cond_db

    .line 720
    sget-object v8, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->NGRAN_SSRSRP:[I

    and-int/lit8 v9, v1, 0x1

    if-eqz v9, :cond_d3

    move v9, v2

    goto :goto_d4

    :cond_d3
    move v9, v6

    .line 721
    :goto_d4
    invoke-static {v5, v4, v8, v5, v9}, Lcom/android/internal/telephony/SignalStrengthController;->validateAndCreateSignalThresholdInfo(I[I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v4

    .line 720
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 729
    :cond_db
    iget-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v8, "5g_nr_ssrsrq_thresholds_int_array"

    invoke-virtual {v4, v8}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v4

    if-eqz v4, :cond_f6

    .line 732
    sget-object v8, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->NGRAN_SSRSRQ:[I

    and-int/lit8 v9, v1, 0x2

    if-eqz v9, :cond_ed

    move v9, v2

    goto :goto_ee

    :cond_ed
    move v9, v6

    :goto_ee
    const/4 v10, 0x7

    .line 733
    invoke-static {v10, v4, v8, v5, v9}, Lcom/android/internal/telephony/SignalStrengthController;->validateAndCreateSignalThresholdInfo(I[I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v4

    .line 732
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 741
    :cond_f6
    iget-object v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v8, "5g_nr_sssinr_thresholds_int_array"

    invoke-virtual {v4, v8}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v4

    if-eqz v4, :cond_110

    .line 744
    sget-object v8, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->NGRAN_SSSINR:[I

    and-int/2addr v1, v7

    if-eqz v1, :cond_106

    goto :goto_107

    :cond_106
    move v2, v6

    :goto_107
    const/16 v1, 0x8

    .line 745
    invoke-static {v1, v4, v8, v5, v2}, Lcom/android/internal/telephony/SignalStrengthController;->validateAndCreateSignalThresholdInfo(I[I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 744
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 753
    :cond_110
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mCarrierConfig:Landroid/os/PersistableBundle;

    const-string v2, "wcdma_ecno_thresholds_int_array"

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v1

    if-eqz v1, :cond_125

    const/16 v2, 0x9

    .line 756
    sget-object v4, Lcom/android/internal/telephony/SignalStrengthController$AccessNetworkThresholds;->UTRAN_ECNO:[I

    .line 757
    invoke-static {v2, v1, v4, v3, v6}, Lcom/android/internal/telephony/SignalStrengthController;->validateAndCreateSignalThresholdInfo(I[I[IIZ)Landroid/telephony/SignalThresholdInfo;

    move-result-object v1

    .line 756
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 767
    :cond_125
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/SignalStrengthController;->consolidatedAndSetReportingCriteria(Ljava/util/List;)V

    return-void
.end method

.method blacklist updateServiceStateArfcnRsrpBoost(Landroid/telephony/ServiceState;Landroid/telephony/CellIdentity;)V
    .registers 8
    .param p1    # Landroid/telephony/ServiceState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/telephony/CellIdentity;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    if-nez p2, :cond_3

    return-void

    .line 1314
    :cond_3
    iget-object v0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mRsrpBoostLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1315
    :try_start_6
    invoke-virtual {p2}, Landroid/telephony/CellIdentity;->getType()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_2c

    const/4 v2, 0x6

    if-eq v1, v2, :cond_13

    goto :goto_3e

    .line 1325
    :cond_13
    check-cast p2, Landroid/telephony/CellIdentityNr;

    invoke-virtual {p2}, Landroid/telephony/CellIdentityNr;->getNrarfcn()I

    move-result p2

    if-eq p2, v3, :cond_3e

    .line 1327
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNrarfcnRangeListForRsrpBoost:Ljava/util/ArrayList;

    invoke-static {v1, p2}, Lcom/android/internal/telephony/SignalStrengthController;->containsEarfcnInEarfcnRange(Ljava/util/ArrayList;I)I

    move-result p2

    if-eq p2, v3, :cond_3e

    .line 1329
    iget-object p0, p0, Lcom/android/internal/telephony/SignalStrengthController;->mNrRsrpBoost:[I

    if-eqz p0, :cond_3e

    .line 1330
    aget v4, p0, p2

    goto :goto_3e

    :catchall_2a
    move-exception p0

    goto :goto_43

    .line 1317
    :cond_2c
    check-cast p2, Landroid/telephony/CellIdentityLte;

    invoke-virtual {p2}, Landroid/telephony/CellIdentityLte;->getEarfcn()I

    move-result p2

    if-eq p2, v3, :cond_3e

    .line 1318
    iget-object v1, p0, Lcom/android/internal/telephony/SignalStrengthController;->mEarfcnPairListForRsrpBoost:Ljava/util/ArrayList;

    .line 1319
    invoke-static {v1, p2}, Lcom/android/internal/telephony/SignalStrengthController;->containsEarfcnInEarfcnRange(Ljava/util/ArrayList;I)I

    move-result p2

    if-eq p2, v3, :cond_3e

    .line 1321
    iget v4, p0, Lcom/android/internal/telephony/SignalStrengthController;->mLteRsrpBoost:I

    .line 1337
    :cond_3e
    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_6 .. :try_end_3f} :catchall_2a

    .line 1338
    invoke-virtual {p1, v4}, Landroid/telephony/ServiceState;->setArfcnRsrpBoost(I)V

    return-void

    .line 1337
    :goto_43
    :try_start_43
    monitor-exit v0
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_2a

    throw p0
.end method
