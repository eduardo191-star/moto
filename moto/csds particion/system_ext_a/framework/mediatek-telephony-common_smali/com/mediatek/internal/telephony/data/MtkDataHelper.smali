.class public Lcom/mediatek/internal/telephony/data/MtkDataHelper;
.super Ljava/lang/Object;
.source "MtkDataHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;
    }
.end annotation


# static fields
.field public static final blacklist CALL_STATE_IN_CALL:I = 0x1

.field public static final blacklist CALL_STATE_NO_CALL:I = 0x0

.field private static final blacklist DBG:Z = true

.field private static final blacklist DEFAULT_VALUE_DSDA:I = 0x1a4

.field private static final blacklist DELAY_DSDA_EVENT_TIME_MS:I = 0x3e8

.field private static final blacklist EVENT_CALL_ADDITIONAL_INFO:I = 0x46

.field private static final blacklist EVENT_DSDA_STATE_CHANGED:I = 0x32

.field private static final blacklist EVENT_ID_INTVL:I = 0xa

.field private static final blacklist EVENT_INTERNAL_DSDA_STATE_CHANGED:I = 0x5a

.field private static final blacklist EVENT_MOBILE_DATA_USAGE:I = 0x50

.field private static final blacklist EVENT_NO_CS_CALL_AFTER_SRVCC:I = 0x28

.field private static final blacklist EVENT_RADIO_UNAVAILABLE:I = 0xa

.field private static final blacklist EVENT_VOICE_CALL_ENDED:I = 0x1e

.field private static final blacklist EVENT_VOICE_CALL_STARTED:I = 0x14

.field private static final blacklist EVENT_VOICE_CALL_STATE_CHANGED:I = 0x3c

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "DataHelper"

.field private static final blacklist MAX_COUNT_PHONE_INCALL:I = 0x2

.field private static final blacklist MT_CALL_MISSED:I = 0x2

.field private static final blacklist MT_CALL_REJECTED:I = 0x1

.field private static final blacklist MT_CALL_RQ:I = 0x4

.field private static final blacklist PROPERTY_RIL_TEST_SIM:[Ljava/lang/String;

.field private static final blacklist VDBG:Z

.field private static blacklist mTelDevController:Lcom/android/internal/telephony/TelephonyDevController;

.field private static blacklist sMtkDataHelper:Lcom/mediatek/internal/telephony/data/MtkDataHelper;


# instance fields
.field private blacklist mCallingPhoneIdList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mCurrentDsdaMode:I

.field private blacklist mDataUsageHandler:Landroid/os/Handler;

.field private blacklist mDataUsageProvider:[Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

.field private blacklist mDsdaMode:I

.field private blacklist mGwsdDualSimStatusArray:[Z

.field private blacklist mHandlerThread:Landroid/os/HandlerThread;

.field private volatile blacklist mMobileDataUsage:[Landroid/net/NetworkStats;

.field private blacklist mPhoneNum:I

.field private blacklist mPhones:[Lcom/android/internal/telephony/Phone;

.field private blacklist mRspHandler:Landroid/os/Handler;

.field private blacklist mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCallingPhoneIdList(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCallingPhoneIdList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCurrentDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCurrentDsdaMode:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDataUsageHandler(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDataUsageHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDsdaMode:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGwsdDualSimStatusArray(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)[Z
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mGwsdDualSimStatusArray:[Z

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMobileDataUsage(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)[Landroid/net/NetworkStats;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mMobileDataUsage:[Landroid/net/NetworkStats;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhoneNum(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhones(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)[Lcom/android/internal/telephony/Phone;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSrvccState(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Lcom/android/internal/telephony/Call$SrvccState;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCurrentDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCurrentDsdaMode:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDsdaMode:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSrvccState(Lcom/mediatek/internal/telephony/data/MtkDataHelper;Lcom/android/internal/telephony/Call$SrvccState;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcalculateDsdaMode(Lcom/mediatek/internal/telephony/data/MtkDataHelper;I)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->calculateDsdaMode(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$misInSRVCC(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isInSRVCC()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$monVoiceCallEvent(Lcom/mediatek/internal/telephony/data/MtkDataHelper;IZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->onVoiceCallEvent(IZ)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateMobileDataUsage(Lcom/mediatek/internal/telephony/data/MtkDataHelper;Landroid/os/AsyncResult;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->updateMobileDataUsage(Landroid/os/AsyncResult;I)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 90
    nop

    .line 89
    const-string v0, "ro.build.type"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 90
    const-string v1, "eng"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->VDBG:Z

    .line 92
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->sMtkDataHelper:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    .line 140
    const-string v0, "vendor.gsm.sim.ril.testsim.3"

    const-string v1, "vendor.gsm.sim.ril.testsim.4"

    const-string v2, "vendor.gsm.sim.ril.testsim"

    const-string v3, "vendor.gsm.sim.ril.testsim.2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->PROPERTY_RIL_TEST_SIM:[Ljava/lang/String;

    .line 150
    invoke-static {}, Lcom/android/internal/telephony/TelephonyDevController;->getInstance()Lcom/android/internal/telephony/TelephonyDevController;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mTelDevController:Lcom/android/internal/telephony/TelephonyDevController;

    return-void
.end method

.method protected constructor blacklist <init>(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phones"    # [Lcom/android/internal/telephony/Phone;

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCallingPhoneIdList:Ljava/util/ArrayList;

    .line 134
    const/16 v0, 0x1a4

    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDsdaMode:I

    .line 135
    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCurrentDsdaMode:I

    .line 147
    sget-object v0, Lcom/android/internal/telephony/Call$SrvccState;->NONE:Lcom/android/internal/telephony/Call$SrvccState;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    .line 153
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mHandlerThread:Landroid/os/HandlerThread;

    .line 154
    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDataUsageHandler:Landroid/os/Handler;

    .line 271
    new-instance v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$1;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataHelper;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    .line 193
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mContext:Landroid/content/Context;

    .line 194
    iput-object p2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    .line 195
    array-length v0, p2

    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    .line 196
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mGwsdDualSimStatusArray:[Z

    .line 197
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    new-array v0, v0, [Landroid/net/NetworkStats;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mMobileDataUsage:[Landroid/net/NetworkStats;

    .line 198
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    new-array v0, v0, [Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDataUsageProvider:[Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    .line 199
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_3a
    iget v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    if-ge v0, v1, :cond_54

    .line 200
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mGwsdDualSimStatusArray:[Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v0

    .line 201
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mMobileDataUsage:[Landroid/net/NetworkStats;

    new-instance v2, Landroid/net/NetworkStats;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const/4 v5, 0x1

    invoke-direct {v2, v3, v4, v5}, Landroid/net/NetworkStats;-><init>(JI)V

    aput-object v2, v1, v0

    .line 199
    add-int/lit8 v0, v0, 0x1

    goto :goto_3a

    .line 204
    .end local v0    # "i":I
    :cond_54
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "DataUsage"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mHandlerThread:Landroid/os/HandlerThread;

    .line 205
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 206
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDataUsageHandler:Landroid/os/Handler;

    .line 208
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->registerEvents()V

    .line 209
    return-void
.end method

.method private blacklist calculateDsdaMode(I)I
    .registers 4
    .param p1, "mode"    # I

    .line 852
    const/4 v0, 0x1

    if-gt p1, v0, :cond_4

    return p1

    .line 854
    :cond_4
    move v0, p1

    .line 855
    .local v0, "dsdaState":I
    const/16 v1, 0x64

    if-le p1, v1, :cond_b

    .line 856
    div-int/lit8 v0, p1, 0x64

    .line 859
    :cond_b
    const/4 v1, 0x2

    if-eq v0, v1, :cond_14

    const/4 v1, 0x3

    if-ne v0, v1, :cond_12

    goto :goto_14

    .line 863
    :cond_12
    const/4 v0, 0x0

    goto :goto_15

    .line 861
    :cond_14
    :goto_14
    const/4 v0, 0x1

    .line 866
    :goto_15
    return v0
.end method

.method public static blacklist getInstance()Lcom/mediatek/internal/telephony/data/MtkDataHelper;
    .registers 2

    .line 398
    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->sMtkDataHelper:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    if-eqz v0, :cond_7

    .line 401
    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->sMtkDataHelper:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    return-object v0

    .line 399
    :cond_7
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Should not be called before makesMtkDataHelper"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist getPreferredPhoneId()I
    .registers 1

    .line 870
    invoke-static {}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getInstance()Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 871
    invoke-static {}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getInstance()Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getPreferredDataPhoneId()I

    move-result v0

    goto :goto_10

    :cond_f
    const/4 v0, -0x1

    .line 873
    .local v0, "preferredDataPhoneId":I
    :goto_10
    return v0
.end method

.method public static blacklist hasLimitDataProfilesCapability()Z
    .registers 2

    .line 1066
    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mTelDevController:Lcom/android/internal/telephony/TelephonyDevController;

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mTelDevController:Lcom/android/internal/telephony/TelephonyDevController;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/TelephonyDevController;->getModem(I)Lcom/android/internal/telephony/HardwareConfig;

    move-result-object v0

    if-eqz v0, :cond_1d

    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mTelDevController:Lcom/android/internal/telephony/TelephonyDevController;

    .line 1067
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/TelephonyDevController;->getModem(I)Lcom/android/internal/telephony/HardwareConfig;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkHardwareConfig;

    .line 1068
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkHardwareConfig;->hasLimitDataProfilesCapability()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 1069
    const/4 v0, 0x1

    return v0

    .line 1071
    :cond_1d
    return v1
.end method

.method public static blacklist hasVsimApn([Ljava/lang/String;)Z
    .registers 6
    .param p0, "apnTypes"    # [Ljava/lang/String;

    .line 761
    const/4 v0, 0x0

    .line 762
    .local v0, "hasVsimApn":Z
    const/4 v1, 0x0

    if-nez p0, :cond_a

    .line 763
    const-string v2, "hasVsimApn: apnTypes is null"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 764
    return v1

    .line 766
    :cond_a
    array-length v2, p0

    if-nez v2, :cond_e

    .line 767
    return v1

    .line 769
    :cond_e
    array-length v2, p0

    :goto_f
    if-ge v1, v2, :cond_20

    aget-object v3, p0, v1

    .line 770
    .local v3, "type":Ljava/lang/String;
    const-string v4, "vsim"

    invoke-static {v4, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1d

    .line 771
    const/4 v0, 0x1

    .line 772
    goto :goto_20

    .line 769
    .end local v3    # "type":Ljava/lang/String;
    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 775
    :cond_20
    :goto_20
    return v0
.end method

.method public static blacklist iccidMatches(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8
    .param p0, "mvnoData"    # Ljava/lang/String;
    .param p1, "iccId"    # Ljava/lang/String;

    .line 976
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 977
    .local v0, "mvnoIccidList":[Ljava/lang/String;
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    if-ge v3, v1, :cond_1d

    aget-object v4, v0, v3

    .line 978
    .local v4, "mvnoIccid":Ljava/lang/String;
    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1a

    .line 979
    const-string v1, "mvno icc id match found"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 980
    const/4 v1, 0x1

    return v1

    .line 977
    .end local v4    # "mvnoIccid":Ljava/lang/String;
    :cond_1a
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 983
    :cond_1d
    return v2
.end method

.method public static blacklist imsiMatches(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7
    .param p0, "imsiDB"    # Ljava/lang/String;
    .param p1, "imsiSIM"    # Ljava/lang/String;

    .line 993
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 995
    .local v0, "len":I
    const/4 v1, 0x0

    if-gtz v0, :cond_8

    return v1

    .line 996
    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-le v0, v2, :cond_f

    return v1

    .line 998
    :cond_f
    const/4 v2, 0x0

    .local v2, "idx":I
    :goto_10
    if-ge v2, v0, :cond_29

    .line 999
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 1000
    .local v3, "c":C
    const/16 v4, 0x78

    if-eq v3, v4, :cond_26

    const/16 v4, 0x58

    if-eq v3, v4, :cond_26

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v3, v4, :cond_25

    .line 1001
    goto :goto_26

    .line 1003
    :cond_25
    return v1

    .line 998
    .end local v3    # "c":C
    :cond_26
    :goto_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 1006
    .end local v2    # "idx":I
    :cond_29
    const/4 v1, 0x1

    return v1
.end method

.method public static blacklist isCdma3GCard(I)Z
    .registers 4
    .param p0, "phoneId"    # I

    .line 818
    const/4 v0, 0x0

    if-ltz p0, :cond_20

    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    if-lt p0, v1, :cond_e

    goto :goto_20

    .line 824
    :cond_e
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getCdmaCardType(I)Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    move-result-object v1

    .line 826
    .local v1, "cardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    sget-object v2, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->UIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    if-eq v1, v2, :cond_1e

    sget-object v2, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_3G_UIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    if-ne v1, v2, :cond_1f

    :cond_1e
    const/4 v0, 0x1

    :cond_1f
    return v0

    .line 819
    .end local v1    # "cardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    :cond_20
    :goto_20
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isCdma3GCard invalid phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 820
    return v0
.end method

.method public static blacklist isCdma3GDualModeCard(I)Z
    .registers 4
    .param p0, "phoneId"    # I

    .line 805
    const/4 v0, 0x0

    if-ltz p0, :cond_20

    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    if-lt p0, v1, :cond_e

    goto :goto_20

    .line 811
    :cond_e
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getCdmaCardType(I)Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    move-result-object v1

    .line 813
    .local v1, "cardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    sget-object v2, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->UIM_SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    if-eq v1, v2, :cond_1e

    sget-object v2, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_UIM_SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    if-ne v1, v2, :cond_1f

    :cond_1e
    const/4 v0, 0x1

    :cond_1f
    return v0

    .line 806
    .end local v1    # "cardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    :cond_20
    :goto_20
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isCdma3GDualModeCard invalid phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 807
    return v0
.end method

.method public static blacklist isCdma4GDualModeCard(I)Z
    .registers 4
    .param p0, "phoneId"    # I

    .line 792
    const/4 v0, 0x0

    if-ltz p0, :cond_20

    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v1

    if-lt p0, v1, :cond_e

    goto :goto_20

    .line 798
    :cond_e
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getCdmaCardType(I)Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    move-result-object v1

    .line 800
    .local v1, "cardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    sget-object v2, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->CT_4G_UICC_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    if-eq v1, v2, :cond_1e

    sget-object v2, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->NOT_CT_UICC_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    if-ne v1, v2, :cond_1f

    :cond_1e
    const/4 v0, 0x1

    :cond_1f
    return v0

    .line 793
    .end local v1    # "cardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    :cond_20
    :goto_20
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isCdma4GDualModeCard invalid phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 794
    return v0
.end method

.method public static blacklist isDefaultDataPhone(Lcom/android/internal/telephony/Phone;)Z
    .registers 4
    .param p0, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 891
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 893
    .local v0, "phoneId":I
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v1

    .line 892
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v1

    .line 894
    .local v1, "defaultDataPhoneId":I
    if-ne v0, v1, :cond_10

    const/4 v2, 0x1

    goto :goto_11

    :cond_10
    const/4 v2, 0x0

    :goto_11
    return v2
.end method

.method public static blacklist isImsOrEmergencyApn([Ljava/lang/String;)Z
    .registers 6
    .param p0, "apnTypes"    # [Ljava/lang/String;

    .line 724
    const/4 v0, 0x1

    .line 725
    .local v0, "isImsApn":Z
    const/4 v1, 0x0

    if-nez p0, :cond_a

    .line 726
    const-string v2, "isImsOrEmergencyApn: apnTypes is null"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 727
    return v1

    .line 729
    :cond_a
    array-length v2, p0

    if-nez v2, :cond_e

    .line 730
    return v1

    .line 732
    :cond_e
    array-length v2, p0

    :goto_f
    if-ge v1, v2, :cond_28

    aget-object v3, p0, v1

    .line 733
    .local v3, "type":Ljava/lang/String;
    const-string v4, "ims"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_25

    .line 734
    const-string v4, "emergency"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_25

    .line 735
    const/4 v0, 0x0

    .line 736
    goto :goto_28

    .line 732
    .end local v3    # "type":Ljava/lang/String;
    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 739
    :cond_28
    :goto_28
    return v0
.end method

.method private blacklist isInSRVCC()Z
    .registers 3

    .line 788
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->COMPLETED:Lcom/android/internal/telephony/Call$SrvccState;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public static blacklist isPreferredDataPhone(Lcom/android/internal/telephony/Phone;)Z
    .registers 5
    .param p0, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 877
    invoke-static {}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getInstance()Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 878
    invoke-static {}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getInstance()Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getPreferredDataPhoneId()I

    move-result v0

    goto :goto_10

    :cond_f
    const/4 v0, -0x1

    .line 879
    .local v0, "preferredDataPhoneId":I
    :goto_10
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 881
    .local v1, "curPhoneId":I
    if-eq v0, v1, :cond_38

    .line 882
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Current phone is not preferred phone: curPhoneId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", preferredDataPhoneId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 885
    const/4 v2, 0x0

    return v2

    .line 887
    :cond_38
    const/4 v2, 0x1

    return v2
.end method

.method public static blacklist isSimMeLockAllowed(I)Z
    .registers 5
    .param p0, "phoneId"    # I

    .line 1050
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getSimLockPolicy()I

    move-result v0

    .line 1051
    .local v0, "policy":I
    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1e

    if-eqz v0, :cond_1e

    .line 1053
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getShouldServiceCapability(I)I

    move-result v1

    .line 1054
    .local v1, "cap":I
    if-eqz v1, :cond_1d

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1c

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    :cond_1d
    :goto_1d
    return v2

    .line 1057
    .end local v1    # "cap":I
    :cond_1e
    return v2
.end method

.method protected static blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 1082
    const-string v0, "DataHelper"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1084
    return-void
.end method

.method protected static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 1088
    const-string v0, "DataHelper"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1090
    return-void
.end method

.method protected static blacklist logi(Ljava/lang/String;)V
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 1094
    const-string v0, "DataHelper"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1096
    return-void
.end method

.method protected static blacklist logv(Ljava/lang/String;)V
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 1076
    const-string v0, "DataHelper"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1078
    return-void
.end method

.method public static blacklist makeMtkDataHelper(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)Lcom/mediatek/internal/telephony/data/MtkDataHelper;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phones"    # [Lcom/android/internal/telephony/Phone;

    .line 256
    if-eqz p0, :cond_47

    if-eqz p1, :cond_47

    .line 260
    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->sMtkDataHelper:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    if-nez v0, :cond_27

    .line 261
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "makeMtkDataHelper: phones.length="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 262
    new-instance v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;-><init>(Landroid/content/Context;[Lcom/android/internal/telephony/Phone;)V

    sput-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->sMtkDataHelper:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    goto :goto_2c

    .line 264
    :cond_27
    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->sMtkDataHelper:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->updatePhones([Lcom/android/internal/telephony/Phone;)V

    .line 267
    :goto_2c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "makesMtkDataHelper: X sMtkDataHelper ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->sMtkDataHelper:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 268
    sget-object v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->sMtkDataHelper:Lcom/mediatek/internal/telephony/data/MtkDataHelper;

    return-object v0

    .line 257
    :cond_47
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "param is null"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist mvnoMatches(Lcom/android/internal/telephony/uicc/IccRecords;ILjava/lang/String;)Z
    .registers 8
    .param p0, "r"    # Lcom/android/internal/telephony/uicc/IccRecords;
    .param p1, "mvnoType"    # I
    .param p2, "mvnoMatchData"    # Ljava/lang/String;

    .line 1018
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_12

    .line 1019
    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/IccRecords;->getServiceProviderNameWithBrandOverride()Ljava/lang/String;

    move-result-object v2

    .line 1020
    .local v2, "spn":Ljava/lang/String;
    if-eqz v2, :cond_11

    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 1021
    return v1

    .line 1023
    .end local v2    # "spn":Ljava/lang/String;
    :cond_11
    goto :goto_51

    :cond_12
    if-ne p1, v1, :cond_22

    .line 1024
    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/IccRecords;->getIMSI()Ljava/lang/String;

    move-result-object v2

    .line 1025
    .local v2, "imsiSIM":Ljava/lang/String;
    if-eqz v2, :cond_21

    invoke-static {p2, v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->imsiMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_21

    .line 1026
    return v1

    .line 1028
    .end local v2    # "imsiSIM":Ljava/lang/String;
    :cond_21
    goto :goto_51

    :cond_22
    const/4 v2, 0x2

    if-ne p1, v2, :cond_40

    .line 1029
    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/IccRecords;->getGid1()Ljava/lang/String;

    move-result-object v2

    .line 1030
    .local v2, "gid1":Ljava/lang/String;
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    .line 1031
    .local v3, "mvno_match_data_length":I
    if-eqz v2, :cond_50

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v3, :cond_50

    .line 1032
    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_50

    .line 1033
    return v1

    .line 1035
    .end local v2    # "gid1":Ljava/lang/String;
    .end local v3    # "mvno_match_data_length":I
    :cond_40
    const/4 v2, 0x3

    if-ne p1, v2, :cond_50

    .line 1036
    invoke-virtual {p0}, Lcom/android/internal/telephony/uicc/IccRecords;->getIccId()Ljava/lang/String;

    move-result-object v2

    .line 1037
    .local v2, "iccId":Ljava/lang/String;
    if-eqz v2, :cond_51

    invoke-static {p2, v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->iccidMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_51

    .line 1038
    return v1

    .line 1035
    .end local v2    # "iccId":Ljava/lang/String;
    :cond_50
    nop

    .line 1042
    :cond_51
    :goto_51
    return v0
.end method

.method private blacklist onVoiceCallEvent(IZ)V
    .registers 9
    .param p1, "phoneId"    # I
    .param p2, "ended"    # Z

    .line 497
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    if-ge v0, v1, :cond_37

    .line 498
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    .line 499
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    .line 500
    .local v1, "dnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    if-nez v1, :cond_12

    goto :goto_34

    .line 502
    :cond_12
    if-eqz p2, :cond_19

    if-eq p1, v0, :cond_19

    .line 503
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->notifyVoiceCallEnd()V

    .line 505
    :cond_19
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getDataNetworkList()Ljava/util/List;

    move-result-object v2

    .line 506
    .local v2, "dataNetworkList":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/telephony/data/DataNetwork;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_21
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/data/DataNetwork;

    .line 507
    .local v4, "dn":Lcom/android/internal/telephony/data/DataNetwork;
    move-object v5, v4

    check-cast v5, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;

    invoke-virtual {v5}, Lcom/mediatek/internal/telephony/data/MtkDataNetwork;->notifyVoiceCallEvent()V

    .line 508
    .end local v4    # "dn":Lcom/android/internal/telephony/data/DataNetwork;
    goto :goto_21

    .line 497
    .end local v1    # "dnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    .end local v2    # "dataNetworkList":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/telephony/data/DataNetwork;>;"
    :cond_34
    :goto_34
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 510
    .end local v0    # "i":I
    :cond_37
    return-void
.end method

.method private blacklist registerEvents()V
    .registers 7

    .line 406
    const-string v0, "registerEvents"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 407
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_6
    iget v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    if-ge v0, v1, :cond_9f

    .line 408
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v3, v0, 0xa

    const/4 v4, 0x0

    invoke-interface {v1, v2, v3, v4}, Lcom/android/internal/telephony/CommandsInterface;->registerForNotAvailable(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 412
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v3, v0, 0x14

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/internal/telephony/CallTracker;->registerForVoiceCallStarted(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 414
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v3, v0, 0x1e

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/internal/telephony/CallTracker;->registerForVoiceCallEnded(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 416
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->registerImsEvents(I)V

    .line 419
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v3, v0, 0x46

    invoke-virtual {v1, v2, v3, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForCallAdditionalInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 421
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v3, v0, 0x32

    invoke-virtual {v1, v2, v3, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForDsdaStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 424
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 425
    const-string v2, "netstats"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/usage/NetworkStatsManager;

    .line 426
    .local v1, "statsManager":Landroid/app/usage/NetworkStatsManager;
    if-eqz v1, :cond_8c

    .line 427
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDataUsageProvider:[Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    new-instance v3, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    invoke-direct {v3, p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataHelper;I)V

    aput-object v3, v2, v0

    .line 428
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MobileDataUsage"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDataUsageProvider:[Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    aget-object v3, v3, v0

    invoke-virtual {v1, v2, v3}, Landroid/app/usage/NetworkStatsManager;->registerNetworkStatsProvider(Ljava/lang/String;Landroid/net/netstats/provider/NetworkStatsProvider;)V

    .line 431
    :cond_8c
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v0

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v5, v0, 0x50

    invoke-virtual {v2, v3, v5, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForMobileDataUsage(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 407
    .end local v1    # "statsManager":Landroid/app/usage/NetworkStatsManager;
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_6

    .line 434
    .end local v0    # "i":I
    :cond_9f
    const-string v0, "registered phone change event."

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 436
    return-void
.end method

.method private blacklist registerImsEvents(I)V
    .registers 7
    .param p1, "phoneId"    # I

    .line 440
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registerImsEvents, phoneId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 441
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 446
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    if-eqz v0, :cond_3d

    .line 447
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 448
    .local v1, "imsCt":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v3, p1, 0x14

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->registerForVoiceCallStarted(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 450
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v3, p1, 0x1e

    invoke-virtual {v1, v2, v3, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->registerForVoiceCallEnded(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 452
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v3, p1, 0x28

    invoke-virtual {v1, v2, v3, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->registerForCallsDisconnectedDuringSrvcc(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 454
    .end local v1    # "imsCt":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    goto :goto_42

    .line 455
    :cond_3d
    const-string v1, "Not register IMS phone calling state yet."

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 457
    :goto_42
    return-void
.end method

.method private blacklist shouldAutoAttachForCall(I)Z
    .registers 7
    .param p1, "phoneId"    # I

    .line 831
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    .line 832
    .local v0, "serviceState":Landroid/telephony/ServiceState;
    invoke-static {}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getInstance()Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object v1

    .line 833
    .local v1, "phoneSwitcher":Lcom/android/internal/telephony/data/PhoneSwitcher;
    if-eqz v0, :cond_1d

    .line 834
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getPreferredDataPhoneId()I

    move-result v2

    if-eq p1, v2, :cond_1d

    .line 835
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getVoiceNetworkType()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1d

    const/4 v2, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v2, 0x0

    .line 836
    .local v2, "mAutoAttach":Z
    :goto_1e
    if-eqz v0, :cond_4e

    .line 837
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "shouldAutoAttachForCall="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", phoneId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", getVoiceNetworkType="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 838
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getVoiceNetworkType()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 837
    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 840
    :cond_4e
    return v2
.end method

.method private blacklist unregisterEvents()V
    .registers 5

    .line 461
    const-string v0, "unregisterEvents"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 463
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_6
    iget v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    if-ge v0, v1, :cond_6a

    .line 464
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    invoke-interface {v1, v2}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForNotAvailable(Landroid/os/Handler;)V

    .line 465
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/CallTracker;->unregisterForVoiceCallStarted(Landroid/os/Handler;)V

    .line 466
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/CallTracker;->unregisterForVoiceCallEnded(Landroid/os/Handler;)V

    .line 467
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->unregisterImsEvents(I)V

    .line 468
    if-nez v0, :cond_41

    .line 469
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForDsdaStateChanged(Landroid/os/Handler;)V

    .line 471
    :cond_41
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 472
    const-string v2, "netstats"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/usage/NetworkStatsManager;

    .line 473
    .local v1, "statsManager":Landroid/app/usage/NetworkStatsManager;
    if-eqz v1, :cond_5a

    .line 474
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDataUsageProvider:[Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Landroid/app/usage/NetworkStatsManager;->unregisterNetworkStatsProvider(Landroid/net/netstats/provider/NetworkStatsProvider;)V

    .line 476
    :cond_5a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v0

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForMobileDataUsage(Landroid/os/Handler;)V

    .line 463
    .end local v1    # "statsManager":Landroid/app/usage/NetworkStatsManager;
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 479
    .end local v0    # "i":I
    :cond_6a
    return-void
.end method

.method private blacklist unregisterImsEvents(I)V
    .registers 5
    .param p1, "phoneId"    # I

    .line 484
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unregisterImsEvents, phoneId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 485
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 486
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    if-eqz v0, :cond_36

    .line 487
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 488
    .local v1, "imsCt":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->unregisterForVoiceCallStarted(Landroid/os/Handler;)V

    .line 489
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->unregisterForVoiceCallEnded(Landroid/os/Handler;)V

    .line 490
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->unregisterForCallsDisconnectedDuringSrvcc(Landroid/os/Handler;)V

    .line 491
    .end local v1    # "imsCt":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    goto :goto_3b

    .line 492
    :cond_36
    const-string v1, "Not unregister IMS phone calling state yet."

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 494
    :goto_3b
    return-void
.end method

.method private blacklist updateMobileDataUsage(Landroid/os/AsyncResult;I)V
    .registers 35
    .param p1, "ar"    # Landroid/os/AsyncResult;
    .param p2, "phoneId"    # I

    .line 930
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-static/range {p2 .. p2}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v2

    if-nez v2, :cond_21

    .line 931
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateMobileDataUsage invalid phoneId=null"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 932
    return-void

    .line 935
    :cond_21
    const/4 v2, -0x1

    .line 936
    .local v2, "rxPkts":I
    move-object/from16 v3, p1

    iget-object v4, v3, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v4, [I

    .line 938
    .local v4, "ints":[I
    array-length v5, v4

    const/4 v6, 0x0

    if-lez v5, :cond_2f

    aget v5, v4, v6

    goto :goto_30

    :cond_2f
    move v5, v6

    .line 939
    .local v5, "txBytes":I
    :goto_30
    array-length v7, v4

    const/4 v8, 0x1

    if-le v7, v8, :cond_37

    aget v7, v4, v8

    goto :goto_38

    :cond_37
    move v7, v6

    .line 940
    .local v7, "txPkts":I
    :goto_38
    array-length v9, v4

    const/4 v10, 0x2

    if-le v9, v10, :cond_3f

    aget v9, v4, v10

    goto :goto_40

    :cond_3f
    move v9, v6

    .line 941
    .local v9, "rxBytes":I
    :goto_40
    array-length v10, v4

    const/4 v11, 0x3

    if-le v10, v11, :cond_46

    aget v6, v4, v11

    :cond_46
    move v2, v6

    .line 943
    iget-object v6, v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v6, v6, v1

    .line 944
    invoke-virtual {v6}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v6

    check-cast v6, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    .line 945
    .local v6, "dnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    invoke-virtual {v6}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->getDataNetworkList()Ljava/util/List;

    move-result-object v10

    .line 946
    .local v10, "dnList":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/telephony/data/DataNetwork;>;"
    const/4 v11, 0x0

    .line 947
    .local v11, "linkProperties":Landroid/net/LinkProperties;
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_5a
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_72

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/internal/telephony/data/DataNetwork;

    .line 948
    .local v13, "dn":Lcom/android/internal/telephony/data/DataNetwork;
    invoke-virtual {v13}, Lcom/android/internal/telephony/data/DataNetwork;->isInternetSupported()Z

    move-result v14

    if-eqz v14, :cond_71

    .line 949
    invoke-virtual {v13}, Lcom/android/internal/telephony/data/DataNetwork;->getLinkProperties()Landroid/net/LinkProperties;

    move-result-object v11

    .line 950
    goto :goto_72

    .line 952
    .end local v13    # "dn":Lcom/android/internal/telephony/data/DataNetwork;
    :cond_71
    goto :goto_5a

    .line 953
    :cond_72
    :goto_72
    if-nez v11, :cond_77

    const-string v12, ""

    goto :goto_7b

    :cond_77
    invoke-virtual {v11}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v12

    .line 954
    .local v12, "ifacename":Ljava/lang/String;
    :goto_7b
    if-nez v12, :cond_83

    .line 955
    const-string v8, "updateMobileDataUsage ifacename = null"

    invoke-static {v8}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 956
    return-void

    .line 959
    :cond_83
    iget-object v13, v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v13, v13, v1

    invoke-virtual {v13}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v13

    invoke-virtual {v13}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v19

    .line 960
    .local v19, "isRoaming":I
    new-instance v13, Landroid/net/NetworkStats;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    invoke-direct {v13, v14, v15, v8}, Landroid/net/NetworkStats;-><init>(JI)V

    move-object v8, v13

    .line 961
    .local v8, "mobileDataUsage":Landroid/net/NetworkStats;
    iget-object v13, v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mMobileDataUsage:[Landroid/net/NetworkStats;

    aget-object v13, v13, v1

    invoke-virtual {v8, v13}, Landroid/net/NetworkStats;->add(Landroid/net/NetworkStats;)Landroid/net/NetworkStats;

    move-result-object v8

    .line 962
    new-instance v14, Landroid/net/NetworkStats$Entry;

    move-object v13, v14

    move-object/from16 v31, v4

    .end local v4    # "ints":[I
    .local v31, "ints":[I
    int-to-long v3, v9

    move-wide/from16 v21, v3

    int-to-long v3, v2

    move-wide/from16 v23, v3

    int-to-long v3, v5

    move-wide/from16 v25, v3

    int-to-long v3, v7

    move-wide/from16 v27, v3

    const-wide/16 v29, 0x0

    const/16 v15, -0xa

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v20, 0x1

    move-object v3, v14

    move-object v14, v12

    invoke-direct/range {v13 .. v30}, Landroid/net/NetworkStats$Entry;-><init>(Ljava/lang/String;IIIIIIJJJJJ)V

    invoke-virtual {v8, v3}, Landroid/net/NetworkStats;->addEntry(Landroid/net/NetworkStats$Entry;)Landroid/net/NetworkStats;

    move-result-object v3

    .line 967
    .end local v8    # "mobileDataUsage":Landroid/net/NetworkStats;
    .local v3, "mobileDataUsage":Landroid/net/NetworkStats;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "updateMobileDataUsage ifacename:"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ", txBytes:"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ", txPkts:"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ", rxBytes:"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ", rxPkts:"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 972
    iget-object v4, v0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mMobileDataUsage:[Landroid/net/NetworkStats;

    aput-object v3, v4, v1

    .line 973
    return-void
.end method


# virtual methods
.method public blacklist dispose()V
    .registers 2

    .line 212
    const-string v0, "MtkDataHelper.dispose"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 213
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->unregisterEvents()V

    .line 214
    return-void
.end method

.method public blacklist getCallState()I
    .registers 2

    .line 650
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCallingPhoneIdList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist getDsdaMode()I
    .registers 2

    .line 844
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCurrentDsdaMode:I

    return v0
.end method

.method public blacklist getInternalDsdaMode()I
    .registers 2

    .line 848
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDsdaMode:I

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->calculateDsdaMode(I)I

    move-result v0

    return v0
.end method

.method public blacklist getIwlanRegState(Lcom/android/internal/telephony/Phone;)Z
    .registers 5
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 921
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 922
    :cond_8
    nop

    .line 923
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/ServiceStateTracker;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v2}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    .line 926
    .local v0, "nri":Landroid/telephony/NetworkRegistrationInfo;
    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->isInService()Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v1, 0x1

    :cond_1f
    return v1
.end method

.method public blacklist getNonRadioCallingPhone(Ljava/util/ArrayList;)I
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 531
    .local p1, "callingPhoneList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v0, -0x1

    .line 532
    .local v0, "nonRadioCallId":I
    if-nez p1, :cond_9

    .line 533
    const-string v1, "getNonRadioCallingPhone: no calling phone!"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 534
    return v0

    .line 537
    :cond_9
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCallingPhoneIdList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v1, :cond_2f

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v2, :cond_2f

    .line 538
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInternalDsdaMode()I

    move-result v1

    if-nez v1, :cond_2f

    .line 539
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 540
    const-string v1, "getNonRadioCallingPhone: weird case, calling phone size is unexpected"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 541
    return v0

    .line 544
    :cond_2f
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCallingPhoneIdList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_18c

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v2, :cond_18c

    .line 545
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInternalDsdaMode()I

    move-result v1

    if-nez v1, :cond_18c

    .line 546
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 547
    .local v1, "sb":Ljava/lang/StringBuilder;
    const-string v4, "Global CallingPhoneIdList: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 548
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCallingPhoneIdList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_53
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, " "

    if-eqz v5, :cond_7a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 549
    .local v5, "cid":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 550
    .end local v5    # "cid":I
    goto :goto_53

    .line 551
    :cond_7a
    const/4 v4, 0x0

    .line 552
    .local v4, "ringingCallOnlyCount":I
    const-string v5, "Local CallingPhoneIdList:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 553
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_84
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_15e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 554
    .local v7, "callId":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ": "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 555
    iget-object v8, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v8, v8, v7

    if-nez v8, :cond_b5

    goto :goto_84

    .line 556
    :cond_b5
    const/4 v8, 0x0

    .line 557
    .local v8, "isRfCall":Z
    iget-object v9, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v9, v9, v7

    invoke-virtual {v9}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/internal/telephony/Call$State;->isRinging()Z

    move-result v9

    .line 558
    .local v9, "isRinging":Z
    iget-object v10, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v10, v10, v7

    invoke-virtual {v10}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v10

    .line 559
    .local v10, "imsPhone":Lcom/android/internal/telephony/Phone;
    if-nez v9, :cond_de

    if-eqz v10, :cond_de

    .line 560
    invoke-virtual {v10}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/internal/telephony/Call$State;->isRinging()Z

    move-result v9

    .line 562
    :cond_de
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "ringing="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 564
    iget-object v11, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v11, v11, v7

    invoke-virtual {v11}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v11

    sget-object v12, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    const/4 v13, 0x1

    if-ne v11, v12, :cond_11c

    iget-object v11, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v11, v11, v7

    .line 565
    invoke-virtual {v11}, Lcom/android/internal/telephony/Phone;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v11

    sget-object v12, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    if-eq v11, v12, :cond_11a

    goto :goto_11c

    :cond_11a
    move v11, v3

    goto :goto_11d

    :cond_11c
    :goto_11c
    move v11, v13

    :goto_11d
    move v8, v11

    .line 566
    if-nez v8, :cond_13f

    if-eqz v10, :cond_13f

    .line 567
    invoke-virtual {v10}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v11

    sget-object v12, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    if-ne v11, v12, :cond_13d

    .line 568
    invoke-virtual {v10}, Lcom/android/internal/telephony/Phone;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v11

    sget-object v12, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    if-eq v11, v12, :cond_13b

    goto :goto_13d

    :cond_13b
    move v13, v3

    goto :goto_13e

    :cond_13d
    :goto_13d
    nop

    :goto_13e
    move v8, v13

    .line 570
    :cond_13f
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "rfcall="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 572
    if-eqz v9, :cond_15c

    if-nez v8, :cond_15c

    .line 573
    add-int/lit8 v4, v4, 0x1

    .line 574
    move v0, v7

    .line 576
    .end local v7    # "callId":I
    .end local v8    # "isRfCall":Z
    .end local v9    # "isRinging":Z
    .end local v10    # "imsPhone":Lcom/android/internal/telephony/Phone;
    :cond_15c
    goto/16 :goto_84

    .line 577
    :cond_15e
    if-ne v4, v2, :cond_16c

    .line 578
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCallingPhoneIdList:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 580
    :cond_16c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getNonRadioCallingPhone nonRadioCallId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 583
    .end local v1    # "sb":Ljava/lang/StringBuilder;
    .end local v4    # "ringingCallOnlyCount":I
    :cond_18c
    return v0
.end method

.method public blacklist isAutoSwitchEnabledByUser(Lcom/android/internal/telephony/Phone;)Z
    .registers 4
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 1061
    if-eqz p1, :cond_f

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->isMobileDataPolicyEnabled(I)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method public blacklist isDataAllowedForConcurrent(I)Z
    .registers 4
    .param p1, "phoneId"    # I

    .line 749
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 750
    const-string v0, "isDataAllowedForConcurrent: invalid calling phone id"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 751
    return v1

    .line 753
    :cond_d
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isDataSupportConcurrent(I)Z

    move-result v0

    if-nez v0, :cond_25

    .line 754
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isWifiCallingEnabled()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isInEmergencyCall()Z

    move-result v0

    if-nez v0, :cond_24

    goto :goto_25

    .line 757
    :cond_24
    return v1

    .line 755
    :cond_25
    :goto_25
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist isDataSupportConcurrent(I)Z
    .registers 14
    .param p1, "phoneId"    # I

    .line 587
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 588
    .local v0, "cpl":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    if-ge v1, v2, :cond_20

    .line 589
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object v2

    sget-object v3, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-eq v2, v3, :cond_1d

    .line 590
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 588
    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 594
    .end local v1    # "i":I
    :cond_20
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 595
    .local v1, "callingPhoneSize":I
    const/4 v2, 0x1

    if-nez v1, :cond_2d

    .line 596
    const-string v3, "isDataSupportConcurrent: no calling phone!"

    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 597
    return v2

    .line 600
    :cond_2d
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getNonRadioCallingPhone(Ljava/util/ArrayList;)I

    move-result v3

    .line 601
    .local v3, "nonRadioCallingPhone":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_43

    .line 602
    new-instance v4, Ljava/lang/Integer;

    invoke-direct {v4, v3}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 603
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 604
    if-nez v1, :cond_43

    return v2

    .line 609
    :cond_43
    const/4 v4, 0x0

    if-ne v1, v2, :cond_eb

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne p1, v5, :cond_eb

    .line 610
    const/4 v5, 0x0

    .line 611
    .local v5, "isConcurrent":Z
    const/4 v6, 0x0

    .line 612
    .local v6, "inSrvcc":Z
    iget-object v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v7, v7, p1

    invoke-virtual {v7}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v7

    check-cast v7, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    .line 613
    .local v7, "ct":Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;
    iget-object v8, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v8, v8, p1

    invoke-virtual {v8}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v8

    .line 615
    .local v8, "imsPhone":Lcom/android/internal/telephony/Phone;
    if-nez v8, :cond_6a

    .line 616
    move v9, v4

    goto :goto_6e

    :cond_6a
    invoke-virtual {v8}, Lcom/android/internal/telephony/Phone;->isInEmergencyCall()Z

    move-result v9

    .line 618
    .local v9, "inPsEcc":Z
    :goto_6e
    sget-object v10, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    .line 619
    .local v10, "csCallState":Lcom/android/internal/telephony/PhoneConstants$State;
    if-eqz v7, :cond_7f

    .line 620
    invoke-virtual {v7}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->getHandoverConnectionSize()I

    move-result v11

    if-eqz v11, :cond_79

    goto :goto_7a

    :cond_79
    move v2, v4

    :goto_7a
    move v6, v2

    .line 621
    invoke-virtual {v7}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object v10

    .line 624
    :cond_7f
    if-nez v9, :cond_8a

    if-nez v6, :cond_8a

    sget-object v2, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-eq v10, v2, :cond_88

    goto :goto_8a

    .line 633
    :cond_88
    const/4 v2, 0x1

    .end local v5    # "isConcurrent":Z
    .local v2, "isConcurrent":Z
    goto :goto_9e

    .line 626
    .end local v2    # "isConcurrent":Z
    .restart local v5    # "isConcurrent":Z
    :cond_8a
    :goto_8a
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, p1

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v2

    .line 627
    invoke-virtual {v2}, Lcom/android/internal/telephony/ServiceStateTracker;->isConcurrentVoiceAndDataAllowed()Z

    move-result v2

    .line 628
    .end local v5    # "isConcurrent":Z
    .restart local v2    # "isConcurrent":Z
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->shouldAutoAttachForCall(I)Z

    move-result v5

    .line 629
    .local v5, "mShouldAutoAttach":Z
    if-eqz v5, :cond_9d

    .line 630
    const/4 v2, 0x1

    .line 632
    .end local v5    # "mShouldAutoAttach":Z
    :cond_9d
    nop

    .line 636
    :goto_9e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "isDataSupportConcurrent: (voice/data on the same phone) isConcurrent = "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, ", phoneId = "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, ", callingPhoneId = "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 638
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", inPsEcc = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", inSrvcc = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", csCallState = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 636
    invoke-static {v4}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 640
    return v2

    .line 643
    .end local v2    # "isConcurrent":Z
    .end local v6    # "inSrvcc":Z
    .end local v7    # "ct":Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;
    .end local v8    # "imsPhone":Lcom/android/internal/telephony/Phone;
    .end local v9    # "inPsEcc":Z
    .end local v10    # "csCallState":Lcom/android/internal/telephony/PhoneConstants$State;
    :cond_eb
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->getInternalDsdaMode()I

    move-result v5

    if-ne v5, v2, :cond_f2

    return v2

    .line 645
    :cond_f2
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isDsdalikeAvailable(I)Z

    move-result v2

    return v2
.end method

.method public blacklist isDsdalikeAvailable(I)Z
    .registers 6
    .param p1, "phoneId"    # I

    .line 898
    const/4 v0, 0x0

    if-ltz p1, :cond_59

    iget v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    if-lt p1, v1, :cond_8

    goto :goto_59

    .line 902
    :cond_8
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v1

    .line 903
    .local v1, "tmEx":Lcom/mediatek/telephony/MtkTelephonyManagerEx;
    const/4 v2, 0x0

    .line 904
    .local v2, "isDsdalikeAvailable":Z
    if-eqz v1, :cond_53

    .line 905
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mGwsdDualSimStatusArray:[Z

    aget-boolean v3, v3, p1

    .line 906
    invoke-virtual {v1, v3}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->isDataAvailableForGwsdDualSim(Z)Z

    move-result v2

    .line 907
    if-eqz v2, :cond_53

    .line 908
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isDsdalikeAvailable: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", phoneId: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", mGwsdDualSimStatusArray["

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "]:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mGwsdDualSimStatusArray:[Z

    aget-boolean v3, v3, p1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 912
    const/4 v0, 0x1

    return v0

    .line 916
    :cond_53
    const-string v3, "isDsdalikeAvailable return false."

    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 917
    return v0

    .line 899
    .end local v1    # "tmEx":Lcom/mediatek/telephony/MtkTelephonyManagerEx;
    .end local v2    # "isDsdalikeAvailable":Z
    :cond_59
    :goto_59
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isDsdalikeAvailable invalid phoneId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 900
    return v0
.end method

.method public blacklist isTestIccCard(I)Z
    .registers 5
    .param p1, "phoneId"    # I

    .line 780
    const/4 v0, 0x0

    .line 782
    .local v0, "testCard":Ljava/lang/String;
    sget-object v1, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->PROPERTY_RIL_TEST_SIM:[Ljava/lang/String;

    aget-object v1, v1, p1

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 783
    sget-boolean v1, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->VDBG:Z

    if-eqz v1, :cond_2f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isTestIccCard: phoneId id = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", iccType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 784
    :cond_2f
    if-eqz v0, :cond_3b

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    const/4 v1, 0x1

    goto :goto_3c

    :cond_3b
    const/4 v1, 0x0

    :goto_3c
    return v1
.end method

.method public blacklist isVoLteCalling(I)Z
    .registers 6
    .param p1, "phoneId"    # I

    .line 707
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 708
    const-string v0, "isVoLteCalling: invalid calling phone id"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 709
    return v1

    .line 711
    :cond_d
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v0, v0, p1

    const-string v2, "isVoLteCalling: mPhones["

    if-eqz v0, :cond_41

    .line 712
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 713
    .local v0, "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    if-eqz v0, :cond_26

    .line 714
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->isInCall()Z

    move-result v1

    return v1

    .line 716
    :cond_26
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] imsphone is null"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 717
    return v1

    .line 719
    .end local v0    # "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    :cond_41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "] is null"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 720
    return v1
.end method

.method public blacklist isWifiCallingEnabled()Z
    .registers 6

    .line 654
    const/4 v0, 0x0

    .line 656
    .local v0, "isWifiCallingEnabled":Z
    nop

    .line 657
    const-string v1, "phoneEx"

    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 656
    invoke-static {v1}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telephony/IMtkTelephonyEx;

    move-result-object v1

    .line 658
    .local v1, "telephonyEx":Lcom/mediatek/internal/telephony/IMtkTelephonyEx;
    if-eqz v1, :cond_53

    .line 660
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_f
    :try_start_f
    iget v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    if-ge v2, v3, :cond_4e

    .line 661
    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v3

    if-eqz v3, :cond_4b

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mCallingPhoneIdList:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4b

    .line 662
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v3, v3, v2

    .line 663
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v3

    .line 662
    invoke-interface {v1, v3}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx;->isWifiCallingEnabled(I)Z

    move-result v3

    move v0, v3

    .line 664
    if-eqz v0, :cond_4b

    .line 665
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isWifiCallingEnabled phoneId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V
    :try_end_4a
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_4a} :catch_4f

    .line 666
    goto :goto_4e

    .line 660
    :cond_4b
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 672
    .end local v2    # "i":I
    :cond_4e
    :goto_4e
    goto :goto_53

    .line 670
    :catch_4f
    move-exception v2

    .line 671
    .local v2, "ex":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 675
    .end local v2    # "ex":Landroid/os/RemoteException;
    :cond_53
    :goto_53
    return v0
.end method

.method public blacklist isWifiCallingEnabled(I)Z
    .registers 6
    .param p1, "phoneId"    # I

    .line 683
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1e

    .line 684
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid phone id: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 685
    return v1

    .line 688
    :cond_1e
    nop

    .line 689
    const-string v0, "phoneEx"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 688
    invoke-static {v0}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telephony/IMtkTelephonyEx;

    move-result-object v0

    .line 690
    .local v0, "telephonyEx":Lcom/mediatek/internal/telephony/IMtkTelephonyEx;
    if-nez v0, :cond_31

    .line 691
    const-string v2, "get phoneEx service failed"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->loge(Ljava/lang/String;)V

    .line 692
    return v1

    .line 695
    :cond_31
    const/4 v1, 0x0

    .line 697
    .local v1, "isWifiCallingEnabled":Z
    :try_start_32
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, p1

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx;->isWifiCallingEnabled(I)Z

    move-result v2

    move v1, v2

    .line 698
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isWifiCallingEnabled phoneId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", enabled="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V
    :try_end_5f
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_5f} :catch_60

    .line 701
    goto :goto_64

    .line 699
    :catch_60
    move-exception v2

    .line 700
    .local v2, "ex":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 703
    .end local v2    # "ex":Landroid/os/RemoteException;
    :goto_64
    return v1
.end method

.method public blacklist notifyPreciseCallStateChanged()V
    .registers 3

    .line 514
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 515
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 516
    .local v0, "msg":Landroid/os/Message;
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 517
    return-void
.end method

.method public blacklist updatePhones([Lcom/android/internal/telephony/Phone;)V
    .registers 10
    .param p1, "phones"    # [Lcom/android/internal/telephony/Phone;

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatePhones: prev="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", current="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->logd(Ljava/lang/String;)V

    .line 218
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    array-length v1, p1

    if-le v0, v1, :cond_29

    return-void

    .line 220
    :cond_29
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    .line 221
    .local v0, "prevPhoneNum":I
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    .line 222
    array-length v1, p1

    iput v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    .line 223
    iget v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    new-array v1, v1, [Z

    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mGwsdDualSimStatusArray:[Z

    .line 224
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mMobileDataUsage:[Landroid/net/NetworkStats;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    array-length v2, v2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/net/NetworkStats;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mMobileDataUsage:[Landroid/net/NetworkStats;

    .line 225
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDataUsageProvider:[Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    array-length v2, v2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDataUsageProvider:[Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    .line 227
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_51
    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    if-ge v1, v2, :cond_5d

    .line 228
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mGwsdDualSimStatusArray:[Z

    const/4 v3, 0x0

    aput-boolean v3, v2, v1

    .line 227
    add-int/lit8 v1, v1, 0x1

    goto :goto_51

    .line 231
    .end local v1    # "i":I
    :cond_5d
    move v1, v0

    .restart local v1    # "i":I
    :goto_5e
    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhoneNum:I

    if-ge v1, v2, :cond_f6

    .line 232
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v1

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v4, v1, 0xa

    const/4 v5, 0x0

    invoke-interface {v2, v3, v4, v5}, Lcom/android/internal/telephony/CommandsInterface;->registerForNotAvailable(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 234
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v4, v1, 0x14

    invoke-virtual {v2, v3, v4, v5}, Lcom/android/internal/telephony/CallTracker;->registerForVoiceCallStarted(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 236
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getCallTracker()Lcom/android/internal/telephony/CallTracker;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v4, v1, 0x1e

    invoke-virtual {v2, v3, v4, v5}, Lcom/android/internal/telephony/CallTracker;->registerForVoiceCallEnded(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 238
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v1

    iget-object v2, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v4, v1, 0x46

    invoke-virtual {v2, v3, v4, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForCallAdditionalInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 240
    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->registerImsEvents(I)V

    .line 242
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mMobileDataUsage:[Landroid/net/NetworkStats;

    new-instance v3, Landroid/net/NetworkStats;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const/4 v4, 0x1

    invoke-direct {v3, v6, v7, v4}, Landroid/net/NetworkStats;-><init>(JI)V

    aput-object v3, v2, v1

    .line 243
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 244
    const-string v3, "netstats"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/usage/NetworkStatsManager;

    .line 245
    .local v2, "statsManager":Landroid/app/usage/NetworkStatsManager;
    if-eqz v2, :cond_e3

    .line 246
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDataUsageProvider:[Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    new-instance v4, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    invoke-direct {v4, p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataHelper;I)V

    aput-object v4, v3, v1

    .line 247
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MobileDataUsage"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mDataUsageProvider:[Lcom/mediatek/internal/telephony/data/MtkDataHelper$MobileDataUsageProvider;

    aget-object v4, v4, v1

    invoke-virtual {v2, v3, v4}, Landroid/app/usage/NetworkStatsManager;->registerNetworkStatsProvider(Ljava/lang/String;Landroid/net/netstats/provider/NetworkStatsProvider;)V

    .line 250
    :cond_e3
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mPhones:[Lcom/android/internal/telephony/Phone;

    aget-object v3, v3, v1

    iget-object v3, v3, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->mRspHandler:Landroid/os/Handler;

    add-int/lit8 v6, v1, 0x50

    invoke-virtual {v3, v4, v6, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForMobileDataUsage(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 231
    .end local v2    # "statsManager":Landroid/app/usage/NetworkStatsManager;
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_5e

    .line 253
    .end local v1    # "i":I
    :cond_f6
    return-void
.end method
