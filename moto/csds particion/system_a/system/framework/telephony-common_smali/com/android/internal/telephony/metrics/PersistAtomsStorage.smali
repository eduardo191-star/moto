.class public Lcom/android/internal/telephony/metrics/PersistAtomsStorage;
.super Ljava/lang/Object;
.source "PersistAtomsStorage.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "PersistAtomsStorage"

.field private static final blacklist sRandom:Ljava/security/SecureRandom;


# instance fields
.field protected blacklist mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mHandler:Landroid/os/Handler;

.field private final blacklist mHandlerThread:Landroid/os/HandlerThread;

.field private final blacklist mMaxNumCarrierIdMismatches:I

.field private final blacklist mMaxNumCarrierRoamingSatelliteSessionStats:I

.field private final blacklist mMaxNumCellularDataSwitches:I

.field private final blacklist mMaxNumCellularServiceStates:I

.field private final blacklist mMaxNumDataCallSessions:I

.field private final blacklist mMaxNumDataNetworkValidation:I

.field private final blacklist mMaxNumDedicatedBearerEventStats:I

.field private final blacklist mMaxNumDedicatedBearerListenerEventStats:I

.field private final blacklist mMaxNumGbaEventStats:I

.field private final blacklist mMaxNumImsRegistrationFeatureStats:I

.field private final blacklist mMaxNumImsRegistrationServiceDescStats:I

.field private final blacklist mMaxNumImsRegistrationStats:I

.field private final blacklist mMaxNumImsRegistrationTerminations:I

.field private final blacklist mMaxNumPresenceNotifyEventStats:I

.field private final blacklist mMaxNumRcsAcsProvisioningStats:I

.field private final blacklist mMaxNumRcsClientProvisioningStats:I

.field private final blacklist mMaxNumSatelliteControllerStats:I

.field private final blacklist mMaxNumSatelliteStats:I

.field private final blacklist mMaxNumSipDelegateStats:I

.field private final blacklist mMaxNumSipMessageResponseStats:I

.field private final blacklist mMaxNumSipTransportFeatureTagStats:I

.field private final blacklist mMaxNumSipTransportSessionStats:I

.field private final blacklist mMaxNumSms:I

.field private final blacklist mMaxNumUceEventStats:I

.field private final blacklist mMaxNumVoiceCallSessions:I

.field private final blacklist mMaxOutgoingShortCodeSms:I

.field protected blacklist mSaveImmediately:Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private blacklist mSaveRunnable:Ljava/lang/Runnable;

.field private final blacklist mVoiceCallRatTracker:Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;


# direct methods
.method public static synthetic blacklist $r8$lambda$0q1c0VYlD9POfXQWoHm9dilJiyg(Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->lambda$getCellularServiceStates$1(Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$2qnY12lnIoX3FfG4XXjeDpYlg-U([ILjava/lang/Integer;)I
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->lambda$sortBaseOnArray$0([ILjava/lang/Integer;)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$AV_lvdN4FsYJexsY8XiGl4qyntw(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->lambda$getImsRegistrationTerminations$4(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Abri6yTaNmX7pL6GV-riIOvx7FY(Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->lambda$getCellularDataServiceSwitches$2(Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$LlF6PwMVMVbP5z3hjc-Gx_MuLDs([Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;II)I
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->lambda$findItemToEvict$7([Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;II)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$Xd9TxjJmDaorXzGK3oYPLO457ec([Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;II)I
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->lambda$findItemToEvict$6([Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;II)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$YYULgCK7v1Ue8N6Zo2f8i9mlv3Y([Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;II)I
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->lambda$findItemToEvict$5([Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;II)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$_ME4zZZlAvNaU3eYCz_QMaWHul0(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->lambda$getImsRegistrationStats$3(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$_QJP0IsaxGzABYiOoFGvXoOzl_8([Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;II)I
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->lambda$findItemToEvict$8([Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;II)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$jIVIyR5_QDCyu1vz6MGFBTezZuU([Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;I)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->lambda$findItemToEvict$9([Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$msaveAtomsToFileNow(Lcom/android/internal/telephony/metrics/PersistAtomsStorage;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFileNow()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 198
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sRandom:Ljava/security/SecureRandom;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 6

    .line 208
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 180
    iput v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteControllerStats:I

    .line 181
    iput v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCarrierRoamingSatelliteSessionStats:I

    .line 200
    new-instance v0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$1;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$1;-><init>(Lcom/android/internal/telephony/metrics/PersistAtomsStorage;)V

    iput-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mSaveRunnable:Ljava/lang/Runnable;

    .line 209
    iput-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mContext:Landroid/content/Context;

    .line 211
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v0, "android.hardware.ram.low"

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    const/16 v0, 0xf

    const/16 v1, 0xa

    if-eqz p1, :cond_5c

    .line 212
    sget-object p1, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->TAG:Ljava/lang/String;

    const-string v2, "Low RAM device"

    invoke-static {p1, v2}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumVoiceCallSessions:I

    const/4 p1, 0x5

    .line 214
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSms:I

    const/16 v2, 0x8

    .line 215
    iput v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCarrierIdMismatches:I

    .line 216
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDataCallSessions:I

    .line 217
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCellularServiceStates:I

    .line 218
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCellularDataSwitches:I

    .line 219
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationStats:I

    .line 220
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationTerminations:I

    .line 221
    iput v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationFeatureStats:I

    .line 222
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumRcsClientProvisioningStats:I

    .line 223
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumRcsAcsProvisioningStats:I

    .line 224
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipMessageResponseStats:I

    .line 225
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipTransportSessionStats:I

    .line 226
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipDelegateStats:I

    .line 227
    iput v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipTransportFeatureTagStats:I

    .line 228
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDedicatedBearerListenerEventStats:I

    .line 229
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDedicatedBearerEventStats:I

    .line 230
    iput v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationServiceDescStats:I

    .line 231
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumUceEventStats:I

    .line 232
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumPresenceNotifyEventStats:I

    .line 233
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumGbaEventStats:I

    .line 234
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxOutgoingShortCodeSms:I

    .line 235
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    .line 236
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDataNetworkValidation:I

    goto :goto_92

    :cond_5c
    const/16 p1, 0x32

    .line 238
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumVoiceCallSessions:I

    const/16 v2, 0x19

    .line 239
    iput v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSms:I

    const/16 v3, 0x28

    .line 240
    iput v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCarrierIdMismatches:I

    .line 241
    iput v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDataCallSessions:I

    .line 242
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCellularServiceStates:I

    .line 243
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCellularDataSwitches:I

    .line 244
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationStats:I

    .line 245
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationTerminations:I

    .line 246
    iput v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationFeatureStats:I

    .line 247
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumRcsClientProvisioningStats:I

    .line 248
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumRcsAcsProvisioningStats:I

    .line 249
    iput v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipMessageResponseStats:I

    .line 250
    iput v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipTransportSessionStats:I

    .line 251
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipDelegateStats:I

    .line 252
    iput v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipTransportFeatureTagStats:I

    .line 253
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDedicatedBearerListenerEventStats:I

    .line 254
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDedicatedBearerEventStats:I

    .line 255
    iput v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationServiceDescStats:I

    .line 256
    iput v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumUceEventStats:I

    .line 257
    iput p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumPresenceNotifyEventStats:I

    .line 258
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumGbaEventStats:I

    .line 259
    iput v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxOutgoingShortCodeSms:I

    .line 260
    iput v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    .line 261
    iput v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDataNetworkValidation:I

    .line 264
    :goto_92
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->loadAtomsFromFile()Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    .line 265
    iget-object p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallRatUsage:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;

    invoke-static {p1}, Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;->fromProto([Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;)Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mVoiceCallRatTracker:Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    .line 267
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "PersistAtomsThread"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mHandlerThread:Landroid/os/HandlerThread;

    .line 268
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 269
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mHandler:Landroid/os/Handler;

    const/4 p1, 0x0

    .line 270
    iput-boolean p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mSaveImmediately:Z

    return-void
.end method

.method private static blacklist areSmsMergeable(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;TT;)Z"
        }
    .end annotation

    .line 2498
    invoke-static {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getSmsHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getSmsHashCode(Ljava/lang/Object;)I

    move-result p1

    if-ne p0, p1, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;)Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2009
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierIdMismatch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_36

    aget-object v2, p0, v1

    .line 2010
    iget-object v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;->mccMnc:Ljava/lang/String;

    iget-object v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;->mccMnc:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    iget-object v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;->gid1:Ljava/lang/String;

    iget-object v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;->gid1:Ljava/lang/String;

    .line 2011
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    iget-object v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;->spn:Ljava/lang/String;

    iget-object v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;->spn:Ljava/lang/String;

    .line 2012
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    iget-object v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;->pnn:Ljava/lang/String;

    iget-object v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;->pnn:Ljava/lang/String;

    .line 2013
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    return-object v2

    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_36
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;)Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1992
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_2c

    aget-object v2, p0, v1

    .line 1993
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->ratFrom:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->ratFrom:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->ratTo:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->ratTo:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->simSlotIndex:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->simSlotIndex:I

    if-ne v3, v4, :cond_29

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->isMultiSim:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->isMultiSim:Z

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->carrierId:I

    if-ne v3, v4, :cond_29

    return-object v2

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2c
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;)Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1965
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceState:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_68

    aget-object v2, p0, v1

    .line 1966
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->voiceRat:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->voiceRat:I

    if-ne v3, v4, :cond_65

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->dataRat:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->dataRat:I

    if-ne v3, v4, :cond_65

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->voiceRoamingType:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->voiceRoamingType:I

    if-ne v3, v4, :cond_65

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->dataRoamingType:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->dataRoamingType:I

    if-ne v3, v4, :cond_65

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isEndc:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isEndc:Z

    if-ne v3, v4, :cond_65

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->simSlotIndex:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->simSlotIndex:I

    if-ne v3, v4, :cond_65

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isMultiSim:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isMultiSim:Z

    if-ne v3, v4, :cond_65

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->carrierId:I

    if-ne v3, v4, :cond_65

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isEmergencyOnly:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isEmergencyOnly:Z

    if-ne v3, v4, :cond_65

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isInternetPdnUp:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isInternetPdnUp:Z

    if-ne v3, v4, :cond_65

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->foldState:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->foldState:I

    if-ne v3, v4, :cond_65

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->overrideVoiceService:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->overrideVoiceService:Z

    if-ne v3, v4, :cond_65

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isDataEnabled:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isDataEnabled:Z

    if-ne v3, v4, :cond_65

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isIwlanCrossSim:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isIwlanCrossSim:Z

    if-ne v3, v4, :cond_65

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isNtn:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->isNtn:Z

    if-ne v3, v4, :cond_65

    return-object v2

    :cond_65
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_68
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;)Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2365
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidation:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_2c

    aget-object v2, p0, v1

    .line 2366
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->networkType:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->networkType:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->apnTypeBitmask:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->apnTypeBitmask:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->signalStrength:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->signalStrength:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->validationResult:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->validationResult:I

    if-ne v3, v4, :cond_29

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->handoverAttempted:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->handoverAttempted:Z

    if-ne v3, v4, :cond_29

    return-object v2

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2c
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;)Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2260
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_26

    aget-object v2, p0, v1

    .line 2261
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;->carrierId:I

    if-ne v3, v4, :cond_23

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;->slotId:I

    if-ne v3, v4, :cond_23

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;->successful:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;->successful:Z

    if-ne v3, v4, :cond_23

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;->failedReason:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;->failedReason:I

    if-ne v3, v4, :cond_23

    return-object v2

    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2104
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_3e

    aget-object v2, p0, v1

    .line 2105
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->carrierId:I

    if-ne v3, v4, :cond_3b

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->slotId:I

    if-ne v3, v4, :cond_3b

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->ratAtEnd:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->ratAtEnd:I

    if-ne v3, v4, :cond_3b

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->qci:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->qci:I

    if-ne v3, v4, :cond_3b

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->bearerState:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->bearerState:I

    if-ne v3, v4, :cond_3b

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->localConnectionInfoReceived:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->localConnectionInfoReceived:Z

    if-ne v3, v4, :cond_3b

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->remoteConnectionInfoReceived:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->remoteConnectionInfoReceived:Z

    if-ne v3, v4, :cond_3b

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->hasListeners:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->hasListeners:Z

    if-ne v3, v4, :cond_3b

    return-object v2

    :cond_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_3e
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2086
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_2c

    aget-object v2, p0, v1

    .line 2087
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->carrierId:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->slotId:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->ratAtEnd:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->ratAtEnd:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->qci:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->qci:I

    if-ne v3, v4, :cond_29

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->dedicatedBearerEstablished:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->dedicatedBearerEstablished:Z

    if-ne v3, v4, :cond_29

    return-object v2

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2c
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2125
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_26

    aget-object v2, p0, v1

    .line 2126
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;->carrierId:I

    if-ne v3, v4, :cond_23

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;->slotId:I

    if-ne v3, v4, :cond_23

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;->featureTagName:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;->featureTagName:I

    if-ne v3, v4, :cond_23

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;->registrationTech:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;->registrationTech:I

    if-ne v3, v4, :cond_23

    return-object v2

    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2209
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_2e

    aget-object v2, p0, v1

    .line 2210
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->carrierId:I

    if-ne v3, v4, :cond_2b

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->slotId:I

    if-ne v3, v4, :cond_2b

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->serviceIdName:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->serviceIdName:I

    if-ne v3, v4, :cond_2b

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->serviceIdVersion:F

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->serviceIdVersion:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_2b

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->registrationTech:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->registrationTech:I

    if-ne v3, v4, :cond_2b

    return-object v2

    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2e
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2025
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_26

    aget-object v2, p0, v1

    .line 2026
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->carrierId:I

    if-ne v3, v4, :cond_23

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->simSlotIndex:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->simSlotIndex:I

    if-ne v3, v4, :cond_23

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->rat:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->rat:I

    if-ne v3, v4, :cond_23

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->isIwlanCrossSim:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->isIwlanCrossSim:Z

    if-ne v3, v4, :cond_23

    return-object v2

    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2041
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTermination:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_42

    aget-object v2, p0, v1

    .line 2042
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->carrierId:I

    if-ne v3, v4, :cond_3f

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->isMultiSim:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->isMultiSim:Z

    if-ne v3, v4, :cond_3f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->ratAtEnd:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->ratAtEnd:I

    if-ne v3, v4, :cond_3f

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->isIwlanCrossSim:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->isIwlanCrossSim:Z

    if-ne v3, v4, :cond_3f

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->setupFailed:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->setupFailed:Z

    if-ne v3, v4, :cond_3f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->reasonCode:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->reasonCode:I

    if-ne v3, v4, :cond_3f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->extraCode:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->extraCode:I

    if-ne v3, v4, :cond_3f

    iget-object v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->extraMessage:Ljava/lang/String;

    iget-object v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->extraMessage:Ljava/lang/String;

    .line 2049
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3f

    return-object v2

    :cond_3f
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_42
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;)Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2061
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2:[Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_1a

    aget-object v2, p0, v1

    .line 2062
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->carrierId:I

    if-ne v3, v4, :cond_17

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->capability:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->capability:I

    if-ne v3, v4, :cond_17

    return-object v2

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1a
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;)Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2304
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_1a

    aget-object v2, p0, v1

    .line 2305
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;->category:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;->category:I

    if-ne v3, v4, :cond_17

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;->xmlVersion:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;->xmlVersion:I

    if-ne v3, v4, :cond_17

    return-object v2

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1a
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;)Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2244
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_26

    aget-object v2, p0, v1

    .line 2245
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->carrierId:I

    if-ne v3, v4, :cond_23

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->slotId:I

    if-ne v3, v4, :cond_23

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->reason:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->reason:I

    if-ne v3, v4, :cond_23

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->contentBodyReceived:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->contentBodyReceived:Z

    if-ne v3, v4, :cond_23

    return-object v2

    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2156
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_2c

    aget-object v2, p0, v1

    .line 2157
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->carrierId:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->slotId:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->responseCode:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->responseCode:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->responseType:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->responseType:I

    if-ne v3, v4, :cond_29

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->isSingleRegistrationEnabled:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->isSingleRegistrationEnabled:Z

    if-ne v3, v4, :cond_29

    return-object v2

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2c
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2141
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_20

    aget-object v2, p0, v1

    .line 2142
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;->carrierId:I

    if-ne v3, v4, :cond_1d

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;->slotId:I

    if-ne v3, v4, :cond_1d

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;->event:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;->event:I

    if-ne v3, v4, :cond_1d

    return-object v2

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_20
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2397
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdater:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_20

    aget-object v2, p0, v1

    .line 2398
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;->configVersion:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;->configVersion:I

    if-ne v3, v4, :cond_1d

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;->oemConfigResult:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;->oemConfigResult:I

    if-ne v3, v4, :cond_1d

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;->carrierConfigResult:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;->carrierConfigResult:I

    if-ne v3, v4, :cond_1d

    return-object v2

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_20
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2381
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlement:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_26

    aget-object v2, p0, v1

    .line 2382
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;->carrierId:I

    if-ne v3, v4, :cond_23

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;->result:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;->result:I

    if-ne v3, v4, :cond_23

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;->entitlementStatus:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;->entitlementStatus:I

    if-ne v3, v4, :cond_23

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;->isRetry:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;->isRetry:Z

    if-ne v3, v4, :cond_23

    return-object v2

    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_26
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;
    .registers 9
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2319
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_5a

    aget-object v2, p0, v1

    .line 2320
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->satelliteServiceInitializationResult:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->satelliteServiceInitializationResult:I

    if-ne v3, v4, :cond_57

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->satelliteTechnology:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->satelliteTechnology:I

    if-ne v3, v4, :cond_57

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->satelliteServiceTerminationResult:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->satelliteServiceTerminationResult:I

    if-ne v3, v4, :cond_57

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->initializationProcessingTimeMillis:J

    iget-wide v5, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->initializationProcessingTimeMillis:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_57

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->terminationProcessingTimeMillis:J

    iget-wide v5, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->terminationProcessingTimeMillis:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_57

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->sessionDurationSeconds:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->sessionDurationSeconds:I

    if-ne v3, v4, :cond_57

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->countOfOutgoingDatagramSuccess:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->countOfOutgoingDatagramSuccess:I

    if-ne v3, v4, :cond_57

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->countOfOutgoingDatagramFailed:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->countOfOutgoingDatagramFailed:I

    if-ne v3, v4, :cond_57

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->countOfIncomingDatagramSuccess:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->countOfIncomingDatagramSuccess:I

    if-ne v3, v4, :cond_57

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->countOfIncomingDatagramFailed:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->countOfIncomingDatagramFailed:I

    if-ne v3, v4, :cond_57

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->isDemoMode:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->isDemoMode:Z

    if-ne v3, v4, :cond_57

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->maxNtnSignalStrengthLevel:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->maxNtnSignalStrengthLevel:I

    if-ne v3, v4, :cond_57

    return-object v2

    :cond_57
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_5a
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2347
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommender:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_32

    aget-object v2, p0, v1

    .line 2348
    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->isDisplaySosMessageSent:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->isDisplaySosMessageSent:Z

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->countOfTimerStarted:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->countOfTimerStarted:I

    if-ne v3, v4, :cond_2f

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->isImsRegistered:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->isImsRegistered:Z

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->cellularServiceState:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->cellularServiceState:I

    if-ne v3, v4, :cond_2f

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->isMultiSim:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->isMultiSim:Z

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->recommendingHandoverType:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->recommendingHandoverType:I

    if-ne v3, v4, :cond_2f

    return-object v2

    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_32
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2173
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponse:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_32

    aget-object v2, p0, v1

    .line 2174
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->carrierId:I

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->slotId:I

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->sipMessageMethod:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->sipMessageMethod:I

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->sipMessageResponse:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->sipMessageResponse:I

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->sipMessageDirection:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->sipMessageDirection:I

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->messageError:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->messageError:I

    if-ne v3, v4, :cond_2f

    return-object v2

    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_32
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2277
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_2c

    aget-object v2, p0, v1

    .line 2278
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->carrierId:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->slotId:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->featureTagName:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->featureTagName:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->sipTransportDeregisteredReason:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->sipTransportDeregisteredReason:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->sipTransportDeniedReason:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->sipTransportDeniedReason:I

    if-ne v3, v4, :cond_29

    return-object v2

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2c
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2191
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_2c

    aget-object v2, p0, v1

    .line 2192
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->carrierId:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->slotId:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->sessionMethod:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->sessionMethod:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->sipMessageDirection:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->sipMessageDirection:I

    if-ne v3, v4, :cond_29

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->sipResponse:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->sipResponse:I

    if-ne v3, v4, :cond_29

    return-object v2

    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2c
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist find(Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;
    .registers 7
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2226
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_32

    aget-object v2, p0, v1

    .line 2227
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->carrierId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->carrierId:I

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->slotId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->slotId:I

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->type:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->type:I

    if-ne v3, v4, :cond_2f

    iget-boolean v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->successful:Z

    iget-boolean v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->successful:Z

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->commandCode:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->commandCode:I

    if-ne v3, v4, :cond_2f

    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->networkResponse:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->networkResponse:I

    if-ne v3, v4, :cond_2f

    return-object v2

    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_32
    const/4 p0, 0x0

    return-object p0
.end method

.method private blacklist findIndex(Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;)I
    .registers 5

    const/4 v0, 0x0

    .line 2074
    :goto_1
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    array-length v2, v1

    if-ge v0, v2, :cond_14

    .line 2075
    aget-object v1, v1, v0

    iget v1, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->dimension:I

    iget v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->dimension:I

    if-ne v1, v2, :cond_11

    return v0

    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_14
    const/4 p0, -0x1

    return p0
.end method

.method private static blacklist findItemToEvict([Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)I"
        }
    .end annotation

    .line 2519
    instance-of v0, p0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    .line 2521
    check-cast p0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    .line 2522
    array-length v0, p0

    invoke-static {v1, v0}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda5;-><init>([Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;)V

    .line 2523
    invoke-interface {v0, v1}, Ljava/util/stream/IntStream;->reduce(Ljava/util/function/IntBinaryOperator;)Ljava/util/OptionalInt;

    move-result-object p0

    .line 2524
    invoke-virtual {p0}, Ljava/util/OptionalInt;->getAsInt()I

    move-result p0

    return p0

    .line 2527
    :cond_1a
    instance-of v0, p0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    if-eqz v0, :cond_33

    .line 2529
    check-cast p0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    .line 2530
    array-length v0, p0

    invoke-static {v1, v0}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda6;-><init>([Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;)V

    .line 2531
    invoke-interface {v0, v1}, Ljava/util/stream/IntStream;->reduce(Ljava/util/function/IntBinaryOperator;)Ljava/util/OptionalInt;

    move-result-object p0

    .line 2532
    invoke-virtual {p0}, Ljava/util/OptionalInt;->getAsInt()I

    move-result p0

    return p0

    .line 2535
    :cond_33
    instance-of v0, p0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    if-eqz v0, :cond_4c

    .line 2537
    check-cast p0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    .line 2538
    array-length v0, p0

    invoke-static {v1, v0}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda7;-><init>([Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;)V

    .line 2539
    invoke-interface {v0, v1}, Ljava/util/stream/IntStream;->reduce(Ljava/util/function/IntBinaryOperator;)Ljava/util/OptionalInt;

    move-result-object p0

    .line 2540
    invoke-virtual {p0}, Ljava/util/OptionalInt;->getAsInt()I

    move-result p0

    return p0

    .line 2543
    :cond_4c
    instance-of v0, p0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    if-eqz v0, :cond_65

    .line 2545
    check-cast p0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    .line 2546
    array-length v0, p0

    invoke-static {v1, v0}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda8;-><init>([Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;)V

    .line 2547
    invoke-interface {v0, v1}, Ljava/util/stream/IntStream;->reduce(Ljava/util/function/IntBinaryOperator;)Ljava/util/OptionalInt;

    move-result-object p0

    .line 2548
    invoke-virtual {p0}, Ljava/util/OptionalInt;->getAsInt()I

    move-result p0

    return p0

    .line 2551
    :cond_65
    instance-of v0, p0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    if-eqz v0, :cond_8b

    .line 2553
    move-object v0, p0

    check-cast v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    .line 2554
    array-length v2, v0

    invoke-static {v1, v2}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda9;-><init>([Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;)V

    .line 2555
    invoke-interface {v1, v2}, Ljava/util/stream/IntStream;->filter(Ljava/util/function/IntPredicate;)Ljava/util/stream/IntStream;

    move-result-object v0

    .line 2556
    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v0

    .line 2557
    array-length v1, v0

    if-lez v1, :cond_8b

    .line 2558
    sget-object p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sRandom:Ljava/security/SecureRandom;

    array-length v1, v0

    invoke-virtual {p0, v1}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result p0

    aget p0, v0, p0

    return p0

    .line 2564
    :cond_8b
    sget-object v0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sRandom:Ljava/security/SecureRandom;

    array-length p0, p0

    invoke-virtual {v0, p0}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result p0

    return p0
.end method

.method private blacklist findUnmeteredNetworks(I)Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;
    .registers 6
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2291
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->unmeteredNetworks:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_12

    aget-object v2, p0, v1

    .line 2292
    iget v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;->phoneId:I

    if-ne v3, p1, :cond_f

    return-object v2

    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method

.method private static blacklist getSmsCount(Ljava/lang/Object;)I
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)I"
        }
    .end annotation

    .line 2492
    instance-of v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    if-eqz v0, :cond_9

    .line 2493
    check-cast p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    iget p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->count:I

    goto :goto_d

    :cond_9
    check-cast p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    iget p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->count:I

    :goto_d
    return p0
.end method

.method private static blacklist getSmsHashCode(Ljava/lang/Object;)I
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)I"
        }
    .end annotation

    .line 2487
    instance-of v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    if-eqz v0, :cond_9

    .line 2488
    check-cast p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    iget p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->hashCode:I

    goto :goto_d

    :cond_9
    check-cast p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    iget p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->hashCode:I

    :goto_d
    return p0
.end method

.method private static blacklist insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;TT;I)[TT;"
        }
    .end annotation

    .line 2413
    array-length v0, p0

    add-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v1, p2, :cond_9

    move v4, v3

    goto :goto_a

    :cond_9
    move v4, v2

    :goto_a
    if-eqz v4, :cond_d

    goto :goto_e

    :cond_d
    move p2, v1

    .line 2415
    :goto_e
    invoke-static {p0, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    if-ne v1, v3, :cond_17

    .line 2417
    aput-object p1, p2, v2

    goto :goto_39

    :cond_17
    if-eqz v4, :cond_2d

    .line 2419
    instance-of v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    if-nez v0, :cond_29

    instance-of v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    if-eqz v0, :cond_22

    goto :goto_29

    .line 2422
    :cond_22
    invoke-static {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->findItemToEvict([Ljava/lang/Object;)I

    move-result p0

    aput-object p1, p2, p0

    goto :goto_39

    .line 2420
    :cond_29
    :goto_29
    invoke-static {p2, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mergeSmsOrEvictInFullStorage([Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_39

    .line 2426
    :cond_2d
    sget-object p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sRandom:Ljava/security/SecureRandom;

    invoke-virtual {p0, v1}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result p0

    .line 2427
    aget-object v1, p2, p0

    aput-object v1, p2, v0

    .line 2428
    aput-object p1, p2, p0

    :goto_39
    return-object p2
.end method

.method private static synthetic blacklist lambda$findItemToEvict$5([Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;II)I
    .registers 7

    .line 2523
    aget-object v0, p0, p1

    iget-wide v0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->lastUsedMillis:J

    aget-object p0, p0, p2

    iget-wide v2, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->lastUsedMillis:J

    cmp-long p0, v0, v2

    if-gez p0, :cond_d

    goto :goto_e

    :cond_d
    move p1, p2

    :goto_e
    return p1
.end method

.method private static synthetic blacklist lambda$findItemToEvict$6([Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;II)I
    .registers 7

    .line 2531
    aget-object v0, p0, p1

    iget-wide v0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->lastUsedMillis:J

    aget-object p0, p0, p2

    iget-wide v2, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->lastUsedMillis:J

    cmp-long p0, v0, v2

    if-gez p0, :cond_d

    goto :goto_e

    :cond_d
    move p1, p2

    :goto_e
    return p1
.end method

.method private static synthetic blacklist lambda$findItemToEvict$7([Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;II)I
    .registers 7

    .line 2539
    aget-object v0, p0, p1

    iget-wide v0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->lastUsedMillis:J

    aget-object p0, p0, p2

    iget-wide v2, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->lastUsedMillis:J

    cmp-long p0, v0, v2

    if-gez p0, :cond_d

    goto :goto_e

    :cond_d
    move p1, p2

    :goto_e
    return p1
.end method

.method private static synthetic blacklist lambda$findItemToEvict$8([Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;II)I
    .registers 7

    .line 2547
    aget-object v0, p0, p1

    iget-wide v0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->lastUsedMillis:J

    aget-object p0, p0, p2

    iget-wide v2, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->lastUsedMillis:J

    cmp-long p0, v0, v2

    if-gez p0, :cond_d

    goto :goto_e

    :cond_d
    move p1, p2

    :goto_e
    return p1
.end method

.method private static synthetic blacklist lambda$findItemToEvict$9([Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;I)Z
    .registers 2

    .line 2555
    aget-object p0, p0, p1

    iget-boolean p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;->isEmergency:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic blacklist lambda$getCellularDataServiceSwitches$2(Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;)V
    .registers 3

    const-wide/16 v0, 0x0

    .line 1052
    iput-wide v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->lastUsedMillis:J

    return-void
.end method

.method private static synthetic blacklist lambda$getCellularServiceStates$1(Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;)V
    .registers 3

    const-wide/16 v0, 0x0

    .line 1031
    iput-wide v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->lastUsedMillis:J

    return-void
.end method

.method private static synthetic blacklist lambda$getImsRegistrationStats$3(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;)V
    .registers 3

    const-wide/16 v0, 0x0

    .line 1072
    iput-wide v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->lastUsedMillis:J

    return-void
.end method

.method private static synthetic blacklist lambda$getImsRegistrationTerminations$4(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;)V
    .registers 3

    const-wide/16 v0, 0x0

    .line 1093
    iput-wide v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->lastUsedMillis:J

    return-void
.end method

.method private static synthetic blacklist lambda$sortBaseOnArray$0([ILjava/lang/Integer;)I
    .registers 2

    .line 1009
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget p0, p0, p1

    return p0
.end method

.method private blacklist loadAtomsFromFile()Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;
    .registers 6

    .line 1696
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mContext:Landroid/content/Context;

    const-string v1, "persist_atoms.pb"

    .line 1698
    invoke-virtual {v0, v1}, Landroid/content/Context;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v0

    .line 1697
    invoke-static {v0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->parseFrom([B)Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    move-result-object v0

    .line 1701
    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    iget-object v2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->buildFingerprint:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    .line 1702
    sget-object v0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->TAG:Ljava/lang/String;

    const-string v1, "Build changed"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1703
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->makeNewPersistAtoms()Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    move-result-object p0

    return-object p0

    :catch_2a
    move-exception v0

    goto/16 :goto_359

    .line 1706
    :cond_2d
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallRatUsage:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;

    .line 1707
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallRatUsage:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;

    .line 1708
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumVoiceCallSessions:I

    .line 1709
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    .line 1713
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->incomingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSms:I

    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->incomingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    .line 1714
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSms:I

    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    .line 1715
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierIdMismatch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCarrierIdMismatches:I

    .line 1716
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierIdMismatch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;

    .line 1720
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDataCallSessions:I

    .line 1721
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    .line 1725
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceState:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCellularServiceStates:I

    .line 1726
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceState:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    .line 1730
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCellularDataSwitches:I

    .line 1731
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    .line 1735
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationStats:I

    .line 1736
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    .line 1740
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTermination:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationTerminations:I

    .line 1741
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTermination:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    .line 1745
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2:[Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    .line 1746
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2:[Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    .line 1747
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationFeatureStats:I

    .line 1748
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    .line 1752
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumRcsClientProvisioningStats:I

    .line 1753
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    .line 1757
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumRcsAcsProvisioningStats:I

    .line 1758
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    .line 1762
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipDelegateStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipDelegateStats:I

    .line 1763
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipDelegateStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;

    .line 1767
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipTransportFeatureTagStats:I

    .line 1768
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    .line 1772
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponse:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipMessageResponseStats:I

    .line 1773
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponse:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    .line 1777
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipTransportSessionStats:I

    .line 1778
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    .line 1782
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDedicatedBearerListenerEventStats:I

    .line 1783
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    .line 1787
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDedicatedBearerEventStats:I

    .line 1788
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    .line 1792
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationServiceDescStats:I

    .line 1793
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    .line 1797
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumUceEventStats:I

    .line 1798
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    .line 1802
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumPresenceNotifyEventStats:I

    .line 1803
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    .line 1807
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumGbaEventStats:I

    .line 1808
    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    .line 1812
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->unmeteredNetworks:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    .line 1813
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->unmeteredNetworks:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    .line 1817
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxOutgoingShortCodeSms:I

    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    .line 1819
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;

    .line 1821
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    iget v4, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    invoke-direct {p0, v1, v2, v4}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    .line 1823
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteIncomingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;

    iget v4, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    invoke-direct {p0, v1, v2, v4}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteIncomingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;

    .line 1825
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteOutgoingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;

    iget v4, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    invoke-direct {p0, v1, v2, v4}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteOutgoingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;

    .line 1827
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteProvision:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;

    iget v4, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    invoke-direct {p0, v1, v2, v4}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteProvision:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;

    .line 1829
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommender:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    iget v4, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    invoke-direct {p0, v1, v2, v4}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommender:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    .line 1832
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidation:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    iget v4, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDataNetworkValidation:I

    .line 1833
    invoke-direct {p0, v1, v2, v4}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidation:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    .line 1838
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;

    iget v4, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    invoke-direct {p0, v1, v2, v4}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;

    .line 1841
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteControllerStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;

    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteControllerStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;

    .line 1844
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlement:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlement:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    .line 1846
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdater:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdater:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    .line 1848
    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteAccessController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;

    iget v3, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    invoke-direct {p0, v1, v2, v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteAccessController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;

    .line 1853
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallRatUsagePullTimestampMillis:J

    .line 1854
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallRatUsagePullTimestampMillis:J

    .line 1855
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallSessionPullTimestampMillis:J

    .line 1856
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallSessionPullTimestampMillis:J

    .line 1857
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->incomingSmsPullTimestampMillis:J

    .line 1858
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->incomingSmsPullTimestampMillis:J

    .line 1859
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSmsPullTimestampMillis:J

    .line 1860
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSmsPullTimestampMillis:J

    .line 1861
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSessionPullTimestampMillis:J

    .line 1862
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSessionPullTimestampMillis:J

    .line 1863
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceStatePullTimestampMillis:J

    .line 1864
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceStatePullTimestampMillis:J

    .line 1865
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitchPullTimestampMillis:J

    .line 1866
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitchPullTimestampMillis:J

    .line 1867
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStatsPullTimestampMillis:J

    .line 1868
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStatsPullTimestampMillis:J

    .line 1869
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTerminationPullTimestampMillis:J

    .line 1870
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTerminationPullTimestampMillis:J

    .line 1871
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2PullTimestampMillis:J

    .line 1872
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2PullTimestampMillis:J

    .line 1873
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationFeatureTagStatsPullTimestampMillis:J

    .line 1874
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationFeatureTagStatsPullTimestampMillis:J

    .line 1875
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStatsPullTimestampMillis:J

    .line 1876
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStatsPullTimestampMillis:J

    .line 1877
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStatsPullTimestampMillis:J

    .line 1878
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStatsPullTimestampMillis:J

    .line 1879
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipDelegateStatsPullTimestampMillis:J

    .line 1880
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipDelegateStatsPullTimestampMillis:J

    .line 1881
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStatsPullTimestampMillis:J

    .line 1882
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStatsPullTimestampMillis:J

    .line 1883
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponsePullTimestampMillis:J

    .line 1884
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponsePullTimestampMillis:J

    .line 1885
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSessionPullTimestampMillis:J

    .line 1886
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSessionPullTimestampMillis:J

    .line 1887
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEventPullTimestampMillis:J

    .line 1888
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEventPullTimestampMillis:J

    .line 1889
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEventPullTimestampMillis:J

    .line 1890
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEventPullTimestampMillis:J

    .line 1891
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStatsPullTimestampMillis:J

    .line 1892
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStatsPullTimestampMillis:J

    .line 1893
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStatsPullTimestampMillis:J

    .line 1894
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStatsPullTimestampMillis:J

    .line 1895
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEventPullTimestampMillis:J

    .line 1896
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEventPullTimestampMillis:J

    .line 1897
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEventPullTimestampMillis:J

    .line 1898
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEventPullTimestampMillis:J

    .line 1899
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSmsPullTimestampMillis:J

    .line 1900
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSmsPullTimestampMillis:J

    .line 1901
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteControllerPullTimestampMillis:J

    .line 1902
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteControllerPullTimestampMillis:J

    .line 1903
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSessionPullTimestampMillis:J

    .line 1904
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSessionPullTimestampMillis:J

    .line 1905
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteIncomingDatagramPullTimestampMillis:J

    .line 1906
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteIncomingDatagramPullTimestampMillis:J

    .line 1907
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteOutgoingDatagramPullTimestampMillis:J

    .line 1908
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteOutgoingDatagramPullTimestampMillis:J

    .line 1909
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteProvisionPullTimestampMillis:J

    .line 1910
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteProvisionPullTimestampMillis:J

    .line 1911
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommenderPullTimestampMillis:J

    .line 1912
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommenderPullTimestampMillis:J

    .line 1913
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidationPullTimestampMillis:J

    .line 1914
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidationPullTimestampMillis:J

    .line 1915
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteSessionPullTimestampMillis:J

    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteSessionPullTimestampMillis:J

    .line 1917
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteControllerStatsPullTimestampMillis:J

    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteControllerStatsPullTimestampMillis:J

    .line 1919
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlementPullTimestampMillis:J

    .line 1920
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlementPullTimestampMillis:J

    .line 1921
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdaterPullTimestampMillis:J

    .line 1922
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdaterPullTimestampMillis:J

    .line 1923
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteAccessControllerPullTimestampMillis:J

    .line 1924
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeTimestamp(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteAccessControllerPullTimestampMillis:J
    :try_end_358
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_0 .. :try_end_358} :catch_361
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_358} :catch_2a
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_358} :catch_2a

    return-object v0

    .line 1929
    :goto_359
    sget-object v1, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->TAG:Ljava/lang/String;

    const-string v2, "cannot load/parse PersistAtoms"

    invoke-static {v1, v2, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_368

    .line 1927
    :catch_361
    sget-object v0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->TAG:Ljava/lang/String;

    const-string v1, "PersistAtoms file not found"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1931
    :goto_368
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->makeNewPersistAtoms()Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    move-result-object p0

    return-object p0
.end method

.method private blacklist makeNewPersistAtoms()Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;
    .registers 4

    .line 2627
    new-instance v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    invoke-direct {v0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;-><init>()V

    .line 2629
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v1

    .line 2630
    sget-object p0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    iput-object p0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->buildFingerprint:Ljava/lang/String;

    .line 2631
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallRatUsagePullTimestampMillis:J

    .line 2632
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallSessionPullTimestampMillis:J

    .line 2633
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->incomingSmsPullTimestampMillis:J

    .line 2634
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSmsPullTimestampMillis:J

    const/4 p0, -0x1

    .line 2635
    iput p0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierIdTableVersion:I

    .line 2636
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSessionPullTimestampMillis:J

    .line 2637
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceStatePullTimestampMillis:J

    .line 2638
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitchPullTimestampMillis:J

    .line 2639
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStatsPullTimestampMillis:J

    .line 2640
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTerminationPullTimestampMillis:J

    .line 2641
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsPullTimestampMillis:J

    .line 2642
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2PullTimestampMillis:J

    .line 2643
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationFeatureTagStatsPullTimestampMillis:J

    .line 2644
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStatsPullTimestampMillis:J

    .line 2645
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStatsPullTimestampMillis:J

    .line 2646
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipDelegateStatsPullTimestampMillis:J

    .line 2647
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStatsPullTimestampMillis:J

    .line 2648
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponsePullTimestampMillis:J

    .line 2649
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSessionPullTimestampMillis:J

    .line 2650
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEventPullTimestampMillis:J

    .line 2651
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEventPullTimestampMillis:J

    .line 2652
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStatsPullTimestampMillis:J

    .line 2653
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStatsPullTimestampMillis:J

    .line 2654
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEventPullTimestampMillis:J

    .line 2655
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEventPullTimestampMillis:J

    .line 2656
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSmsPullTimestampMillis:J

    .line 2657
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteControllerPullTimestampMillis:J

    .line 2658
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSessionPullTimestampMillis:J

    .line 2659
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteIncomingDatagramPullTimestampMillis:J

    .line 2660
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteOutgoingDatagramPullTimestampMillis:J

    .line 2661
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteProvisionPullTimestampMillis:J

    .line 2662
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommenderPullTimestampMillis:J

    .line 2663
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidationPullTimestampMillis:J

    .line 2664
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteSessionPullTimestampMillis:J

    .line 2665
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteControllerStatsPullTimestampMillis:J

    .line 2666
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlementPullTimestampMillis:J

    .line 2667
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdaterPullTimestampMillis:J

    .line 2668
    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteAccessControllerPullTimestampMillis:J

    .line 2670
    sget-object p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->TAG:Ljava/lang/String;

    const-string v1, "created new PersistAtoms"

    invoke-static {p0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private static blacklist mergeSms(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;TT;)TT;"
        }
    .end annotation

    .line 2503
    instance-of v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    if-eqz v0, :cond_20

    .line 2504
    move-object v0, p0

    check-cast v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    .line 2505
    check-cast p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    .line 2506
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->intervalMillis:J

    iget v3, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->count:I

    int-to-long v4, v3

    mul-long/2addr v1, v4

    iget-wide v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->intervalMillis:J

    iget p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->count:I

    int-to-long v6, p1

    mul-long/2addr v4, v6

    add-long/2addr v1, v4

    add-int v4, v3, p1

    int-to-long v4, v4

    div-long/2addr v1, v4

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->intervalMillis:J

    add-int/2addr v3, p1

    .line 2508
    iput v3, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->count:I

    goto :goto_30

    .line 2509
    :cond_20
    instance-of v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    if-eqz v0, :cond_30

    .line 2510
    move-object v0, p0

    check-cast v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    .line 2511
    check-cast p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    .line 2512
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->count:I

    iget p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->count:I

    add-int/2addr v1, p1

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->count:I

    :cond_30
    :goto_30
    return-object p0
.end method

.method private static blacklist mergeSmsOrEvictInFullStorage([Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;TT;)V"
        }
    .end annotation

    .line 2442
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    const/4 v0, -0x1

    const v1, 0x7fffffff

    const/4 v2, 0x0

    .line 2448
    :goto_a
    array-length v3, p0

    if-ge v2, v3, :cond_2b

    .line 2450
    aget-object v3, p0, v2

    invoke-static {v3, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->areSmsMergeable(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 2451
    aget-object v0, p0, v2

    invoke-static {v0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mergeSms(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    aput-object p1, p0, v2

    return-void

    .line 2456
    :cond_1e
    aget-object v3, p0, v2

    invoke-static {v3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getSmsCount(Ljava/lang/Object;)I

    move-result v3

    if-ge v3, v1, :cond_28

    move v0, v2

    move v1, v3

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 2482
    :cond_2b
    aput-object p1, p0, v0

    return-void
.end method

.method private blacklist normalizeData([Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;
    .registers 8

    const/4 v0, 0x0

    .line 2592
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_75

    .line 2593
    aget-object v1, p1, v0

    iget-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeredMillis:J

    .line 2594
    invoke-direct {p0, v2, v3, p2, p3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeredMillis:J

    .line 2595
    aget-object v1, p1, v0

    iget-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->voiceCapableMillis:J

    .line 2596
    invoke-direct {p0, v2, v3, p2, p3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->voiceCapableMillis:J

    .line 2597
    aget-object v1, p1, v0

    iget-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->voiceAvailableMillis:J

    .line 2598
    invoke-direct {p0, v2, v3, p2, p3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->voiceAvailableMillis:J

    .line 2599
    aget-object v1, p1, v0

    iget-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->smsCapableMillis:J

    .line 2600
    invoke-direct {p0, v2, v3, p2, p3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->smsCapableMillis:J

    .line 2601
    aget-object v1, p1, v0

    iget-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->smsAvailableMillis:J

    .line 2602
    invoke-direct {p0, v2, v3, p2, p3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->smsAvailableMillis:J

    .line 2603
    aget-object v1, p1, v0

    iget-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->videoCapableMillis:J

    .line 2604
    invoke-direct {p0, v2, v3, p2, p3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->videoCapableMillis:J

    .line 2605
    aget-object v1, p1, v0

    iget-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->videoAvailableMillis:J

    .line 2606
    invoke-direct {p0, v2, v3, p2, p3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->videoAvailableMillis:J

    .line 2607
    aget-object v1, p1, v0

    iget-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->utCapableMillis:J

    .line 2608
    invoke-direct {p0, v2, v3, p2, p3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->utCapableMillis:J

    .line 2609
    aget-object v1, p1, v0

    iget-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->utAvailableMillis:J

    .line 2610
    invoke-direct {p0, v2, v3, p2, p3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->utAvailableMillis:J

    .line 2611
    aget-object v1, p1, v0

    iget-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeringMillis:J

    .line 2612
    invoke-direct {p0, v2, v3, p2, p3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeringMillis:J

    .line 2613
    aget-object v1, p1, v0

    iget-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->unregisteredMillis:J

    .line 2614
    invoke-direct {p0, v2, v3, p2, p3}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->unregisteredMillis:J

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_75
    return-object p1
.end method

.method private blacklist normalizeDurationTo24H(JJ)J
    .registers 9

    const-wide/16 v0, 0x3e8

    cmp-long p0, p3, v0

    if-gez p0, :cond_9

    const-wide/16 p3, 0x1

    goto :goto_a

    .line 2621
    :cond_9
    div-long/2addr p3, v0

    .line 2622
    :goto_a
    div-long/2addr p1, v0

    const-wide/32 v2, 0x15180

    mul-long/2addr p1, v2

    div-long/2addr p1, p3

    mul-long/2addr p1, v0

    return-wide p1
.end method

.method private blacklist sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;)[Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;",
            "Ljava/lang/Class<",
            "TT;>;)[TT;"
        }
    .end annotation

    .line 2569
    invoke-static {p1, p2}, Lcom/android/internal/util/ArrayUtils;->emptyIfNull([Ljava/lang/Object;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private blacklist sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;I)[Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;",
            "Ljava/lang/Class<",
            "TT;>;I)[TT;"
        }
    .end annotation

    .line 2574
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    .line 2575
    array-length p1, p0

    if-le p1, p3, :cond_b

    .line 2576
    invoke-static {p0, p3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    :cond_b
    return-object p0
.end method

.method private blacklist sanitizeTimestamp(J)J
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_a

    .line 2583
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    :cond_a
    return-wide p1
.end method

.method private declared-synchronized blacklist saveAtomsToFile(I)V
    .registers 6

    monitor-enter p0

    .line 1941
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mSaveRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-lez p1, :cond_1d

    .line 1942
    iget-boolean v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mSaveImmediately:Z

    if-nez v0, :cond_1d

    .line 1943
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mSaveRunnable:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p1
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_1b

    if-eqz p1, :cond_1d

    .line 1944
    monitor-exit p0

    return-void

    :catchall_1b
    move-exception p1

    goto :goto_22

    .line 1948
    :cond_1d
    :try_start_1d
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFileNow()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_1b

    .line 1949
    monitor-exit p0

    return-void

    :goto_22
    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized blacklist saveAtomsToFileNow()V
    .registers 4

    monitor-enter p0

    .line 1953
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mContext:Landroid/content/Context;

    const-string v1, "persist_atoms.pb"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_a} :catch_19
    .catchall {:try_start_1 .. :try_end_a} :catchall_17

    .line 1954
    :try_start_a
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    invoke-static {v1}, Lcom/android/internal/telephony/protobuf/nano/MessageNano;->toByteArray(Lcom/android/internal/telephony/protobuf/nano/MessageNano;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_1b

    .line 1955
    :try_start_13
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_16} :catch_19
    .catchall {:try_start_13 .. :try_end_16} :catchall_17

    goto :goto_2e

    :catchall_17
    move-exception v0

    goto :goto_30

    :catch_19
    move-exception v0

    goto :goto_27

    :catchall_1b
    move-exception v1

    if-eqz v0, :cond_26

    .line 1953
    :try_start_1e
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_26

    :catchall_22
    move-exception v0

    :try_start_23
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    :goto_26
    throw v1
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_27} :catch_19
    .catchall {:try_start_23 .. :try_end_27} :catchall_17

    .line 1956
    :goto_27
    :try_start_27
    sget-object v1, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->TAG:Ljava/lang/String;

    const-string v2, "cannot save PersistAtoms"

    invoke-static {v1, v2, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2e
    .catchall {:try_start_27 .. :try_end_2e} :catchall_17

    .line 1958
    :goto_2e
    monitor-exit p0

    return-void

    :goto_30
    monitor-exit p0

    throw v0
.end method

.method private blacklist sortBaseOnArray([I[I)V
    .registers 7

    .line 1007
    array-length p0, p2

    array-length v0, p1

    if-eq p0, v0, :cond_5

    return-void

    .line 1008
    :cond_5
    array-length p0, p1

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->boxed()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda3;-><init>([I)V

    .line 1009
    invoke-static {v1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/internal/telephony/RILUtils$$ExternalSyntheticLambda0;-><init>()V

    .line 1010
    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    .line 1011
    invoke-interface {p0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p0

    .line 1012
    array-length v1, p1

    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    .line 1013
    array-length v2, p2

    invoke-static {p2, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    .line 1014
    :goto_33
    array-length v3, p0

    if-ge v0, v3, :cond_45

    .line 1015
    aget v3, p0, v0

    aget v3, v1, v3

    aput v3, p1, v0

    .line 1016
    aget v3, p0, v0

    aget v3, v2, v3

    aput v3, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    :cond_45
    return-void
.end method


# virtual methods
.method public declared-synchronized blacklist addCarrierIdMismatch(Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;)Z
    .registers 8

    monitor-enter p0

    .line 384
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;)Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_22

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 385
    monitor-exit p0

    return v1

    .line 389
    :cond_a
    :try_start_a
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierIdMismatch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;

    array-length v3, v2

    iget v4, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCarrierIdMismatches:I

    const/4 v5, 0x1

    if-ne v3, v4, :cond_24

    sub-int/2addr v4, v5

    .line 390
    invoke-static {v2, v5, v2, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 396
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierIdMismatch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;

    iget v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCarrierIdMismatches:I

    sub-int/2addr v1, v5

    aput-object p1, v0, v1

    goto :goto_2e

    :catchall_22
    move-exception p1

    goto :goto_35

    .line 398
    :cond_24
    const-class v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;

    .line 399
    invoke-static {v1, v2, p1, v5}, Lcom/android/internal/util/ArrayUtils;->appendElement(Ljava/lang/Class;[Ljava/lang/Object;Ljava/lang/Object;Z)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierIdMismatch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierIdMismatch;

    :goto_2e
    const/16 p1, 0x7530

    .line 405
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_33
    .catchall {:try_start_a .. :try_end_33} :catchall_22

    .line 406
    monitor-exit p0

    return v5

    :goto_35
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addCarrierRoamingSatelliteControllerStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;)V
    .registers 6

    monitor-enter p0

    .line 857
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteControllerStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;

    if-eqz v0, :cond_d

    .line 859
    array-length v1, v0

    if-nez v1, :cond_16

    goto :goto_d

    :catchall_b
    move-exception p1

    goto :goto_49

    .line 860
    :cond_d
    :goto_d
    new-instance v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;

    invoke-direct {v0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;-><init>()V

    filled-new-array {v0}, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;

    move-result-object v0

    :cond_16
    const/4 v1, 0x0

    .line 864
    aget-object v1, v0, v1

    .line 865
    iget v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->configDataSource:I

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->configDataSource:I

    .line 866
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->countOfEntitlementStatusQueryRequest:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->countOfEntitlementStatusQueryRequest:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->countOfEntitlementStatusQueryRequest:I

    .line 867
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->countOfSatelliteConfigUpdateRequest:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->countOfSatelliteConfigUpdateRequest:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->countOfSatelliteConfigUpdateRequest:I

    .line 868
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->countOfSatelliteNotificationDisplayed:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->countOfSatelliteNotificationDisplayed:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->countOfSatelliteNotificationDisplayed:I

    .line 869
    iget v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->satelliteSessionGapMinSec:I

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->satelliteSessionGapMinSec:I

    .line 870
    iget v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->satelliteSessionGapAvgSec:I

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->satelliteSessionGapAvgSec:I

    .line 871
    iget p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->satelliteSessionGapMaxSec:I

    iput p1, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;->satelliteSessionGapMaxSec:I

    .line 873
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteControllerStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;

    const/16 p1, 0x7530

    .line 874
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_47
    .catchall {:try_start_1 .. :try_end_47} :catchall_b

    .line 875
    monitor-exit p0

    return-void

    :goto_49
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addCarrierRoamingSatelliteSessionStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;)V
    .registers 5

    monitor-enter p0

    .line 847
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;

    const/4 v2, 0x1

    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;

    const/16 p1, 0x7530

    .line 850
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_15

    .line 851
    monitor-exit p0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addCellularServiceStateAndCellularDataServiceSwitch(Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;)V
    .registers 8
    .param p2    # Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    monitor-enter p0

    .line 321
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;)Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 323
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->totalTimeMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->totalTimeMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->totalTimeMillis:J

    .line 324
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->lastUsedMillis:J

    goto :goto_2b

    :catchall_15
    move-exception p1

    goto :goto_5c

    .line 326
    :cond_17
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;->lastUsedMillis:J

    .line 327
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceState:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCellularServiceStates:I

    .line 328
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceState:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    :goto_2b
    if-eqz p2, :cond_55

    .line 333
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;)Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    move-result-object p1

    if-eqz p1, :cond_41

    .line 335
    iget v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->switchCount:I

    iget p2, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->switchCount:I

    add-int/2addr v0, p2

    iput v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->switchCount:I

    .line 336
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->lastUsedMillis:J

    goto :goto_55

    .line 338
    :cond_41
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iput-wide v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;->lastUsedMillis:J

    .line 339
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    iget v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumCellularDataSwitches:I

    .line 340
    invoke-static {v0, p2, v1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    iput-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    :cond_55
    :goto_55
    const/16 p1, 0x7530

    .line 347
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_5a
    .catchall {:try_start_1 .. :try_end_5a} :catchall_15

    .line 348
    monitor-exit p0

    return-void

    :goto_5c
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addCompleteSipTransportSession(Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;)V
    .registers 5

    monitor-enter p0

    .line 569
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 571
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->sessionCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->sessionCount:I

    .line 572
    iget-boolean p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->isEndedGracefully:Z

    if-eqz p1, :cond_28

    .line 573
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->endedGracefullyCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;->endedGracefullyCount:I

    goto :goto_28

    :catchall_18
    move-exception p1

    goto :goto_2f

    .line 576
    :cond_1a
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipTransportSessionStats:I

    .line 577
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    :cond_28
    :goto_28
    const/16 p1, 0x7530

    .line 580
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_2d
    .catchall {:try_start_1 .. :try_end_2d} :catchall_18

    .line 581
    monitor-exit p0

    return-void

    :goto_2f
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addDataCallSession(Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;)V
    .registers 8

    monitor-enter p0

    .line 352
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->findIndex(Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;)I

    move-result v0

    if-ltz v0, :cond_5a

    .line 354
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    aget-object v1, v1, v0

    .line 355
    iget-wide v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->ratSwitchCount:J

    iget-wide v4, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->ratSwitchCount:J

    add-long/2addr v2, v4

    iput-wide v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->ratSwitchCount:J

    .line 356
    iget-wide v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->durationMinutes:J

    iget-wide v4, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->durationMinutes:J

    add-long/2addr v2, v4

    iput-wide v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->durationMinutes:J

    .line 358
    iget-object v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->handoverFailureCauses:[I

    invoke-static {v2}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v2

    iget-object v3, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->handoverFailureCauses:[I

    .line 360
    invoke-static {v3}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v3

    .line 358
    invoke-static {v2, v3}, Ljava/util/stream/IntStream;->concat(Ljava/util/stream/IntStream;Ljava/util/stream/IntStream;)Ljava/util/stream/IntStream;

    move-result-object v2

    const-wide/16 v3, 0xf

    .line 361
    invoke-interface {v2, v3, v4}, Ljava/util/stream/IntStream;->limit(J)Ljava/util/stream/IntStream;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v2

    iput-object v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->handoverFailureCauses:[I

    .line 362
    iget-object v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->handoverFailureRat:[I

    invoke-static {v2}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v2

    iget-object v1, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->handoverFailureRat:[I

    .line 364
    invoke-static {v1}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v1

    .line 362
    invoke-static {v2, v1}, Ljava/util/stream/IntStream;->concat(Ljava/util/stream/IntStream;Ljava/util/stream/IntStream;)Ljava/util/stream/IntStream;

    move-result-object v1

    .line 365
    invoke-interface {v1, v3, v4}, Ljava/util/stream/IntStream;->limit(J)Ljava/util/stream/IntStream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v1

    iput-object v1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->handoverFailureRat:[I

    .line 367
    iget-object v1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    aput-object p1, v1, v0

    goto :goto_68

    :catchall_58
    move-exception p1

    goto :goto_6f

    .line 369
    :cond_5a
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDataCallSessions:I

    .line 370
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    :goto_68
    const/16 p1, 0x7530

    .line 373
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_6d
    .catchall {:try_start_1 .. :try_end_6d} :catchall_58

    .line 374
    monitor-exit p0

    return-void

    :goto_6f
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addDataNetworkValidation(Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;)V
    .registers 10

    monitor-enter p0

    .line 827
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;)Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 829
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->networkValidationCount:I

    iget v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->networkValidationCount:I

    add-int v3, v1, v2

    .line 831
    iget-wide v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->elapsedTimeInMillis:J

    int-to-long v6, v2

    mul-long/2addr v4, v6

    iget-wide v6, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->elapsedTimeInMillis:J

    int-to-long v1, v1

    mul-long/2addr v6, v1

    add-long/2addr v4, v6

    int-to-long v1, v3

    div-long/2addr v4, v1

    .line 835
    iput v3, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->networkValidationCount:I

    .line 836
    iput-wide v4, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;->elapsedTimeInMillis:J

    goto :goto_2d

    :catchall_1d
    move-exception p1

    goto :goto_34

    .line 838
    :cond_1f
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidation:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDataCallSessions:I

    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidation:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    :goto_2d
    const/16 p1, 0x7530

    .line 841
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_32
    .catchall {:try_start_1 .. :try_end_32} :catchall_1d

    .line 842
    monitor-exit p0

    return-void

    :goto_34
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addGbaEvent(Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;)V
    .registers 5

    monitor-enter p0

    .line 654
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;)Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 656
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;->count:I

    goto :goto_1e

    :catchall_e
    move-exception p1

    goto :goto_25

    .line 658
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumGbaEventStats:I

    .line 659
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    :goto_1e
    const/16 p1, 0x7530

    .line 661
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_e

    .line 662
    monitor-exit p0

    return-void

    :goto_25
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addImsDedicatedBearerEvent(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;)V
    .registers 5

    monitor-enter p0

    .line 599
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 601
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;->count:I

    goto :goto_1e

    :catchall_e
    move-exception p1

    goto :goto_25

    .line 603
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDedicatedBearerEventStats:I

    .line 604
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    :goto_1e
    const/16 p1, 0x7530

    .line 607
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_e

    .line 608
    monitor-exit p0

    return-void

    :goto_25
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addImsDedicatedBearerListenerEvent(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;)V
    .registers 5

    monitor-enter p0

    .line 586
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 588
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->eventCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;->eventCount:I

    goto :goto_1e

    :catchall_e
    move-exception p1

    goto :goto_25

    .line 590
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumDedicatedBearerListenerEventStats:I

    .line 591
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    :goto_1e
    const/16 p1, 0x7530

    .line 594
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_e

    .line 595
    monitor-exit p0

    return-void

    :goto_25
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addImsRegistrationFeatureTagStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;)V
    .registers 7

    monitor-enter p0

    .line 495
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 497
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;->registeredMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;->registeredMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;->registeredMillis:J

    goto :goto_1f

    :catchall_f
    move-exception p1

    goto :goto_26

    .line 499
    :cond_11
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationFeatureStats:I

    .line 500
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    :goto_1f
    const/16 p1, 0x7530

    .line 503
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_f

    .line 504
    monitor-exit p0

    return-void

    :goto_26
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addImsRegistrationServiceDescStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;)V
    .registers 7

    monitor-enter p0

    .line 613
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 615
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->publishedMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->publishedMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->publishedMillis:J

    goto :goto_1f

    :catchall_f
    move-exception p1

    goto :goto_26

    .line 617
    :cond_11
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationServiceDescStats:I

    .line 618
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    :goto_1f
    const/16 p1, 0x7530

    .line 621
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_f

    .line 622
    monitor-exit p0

    return-void

    :goto_26
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addImsRegistrationStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;)V
    .registers 7

    monitor-enter p0

    .line 411
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    move-result-object v0

    if-eqz v0, :cond_64

    .line 413
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeredMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeredMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeredMillis:J

    .line 414
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->voiceCapableMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->voiceCapableMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->voiceCapableMillis:J

    .line 415
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->voiceAvailableMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->voiceAvailableMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->voiceAvailableMillis:J

    .line 416
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->smsCapableMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->smsCapableMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->smsCapableMillis:J

    .line 417
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->smsAvailableMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->smsAvailableMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->smsAvailableMillis:J

    .line 418
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->videoCapableMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->videoCapableMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->videoCapableMillis:J

    .line 419
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->videoAvailableMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->videoAvailableMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->videoAvailableMillis:J

    .line 420
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->utCapableMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->utCapableMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->utCapableMillis:J

    .line 421
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->utAvailableMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->utAvailableMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->utAvailableMillis:J

    .line 422
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeringMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeringMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeringMillis:J

    .line 423
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->unregisteredMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->unregisteredMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->unregisteredMillis:J

    .line 424
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeredTimes:I

    iget p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeredTimes:I

    add-int/2addr v1, p1

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->registeredTimes:I

    .line 425
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->lastUsedMillis:J

    goto :goto_78

    :catchall_62
    move-exception p1

    goto :goto_7f

    .line 427
    :cond_64
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;->lastUsedMillis:J

    .line 428
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationStats:I

    .line 429
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    :goto_78
    const/16 p1, 0x7530

    .line 432
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_7d
    .catchall {:try_start_1 .. :try_end_7d} :catchall_62

    .line 433
    monitor-exit p0

    return-void

    :goto_7f
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addImsRegistrationTermination(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;)V
    .registers 5

    monitor-enter p0

    .line 437
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;)Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 439
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->count:I

    iget p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->count:I

    add-int/2addr v1, p1

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->count:I

    .line 440
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->lastUsedMillis:J

    goto :goto_2b

    :catchall_15
    move-exception p1

    goto :goto_32

    .line 442
    :cond_17
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;->lastUsedMillis:J

    .line 443
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTermination:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumImsRegistrationTerminations:I

    .line 444
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTermination:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    :goto_2b
    const/16 p1, 0x7530

    .line 449
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_15

    .line 450
    monitor-exit p0

    return-void

    :goto_32
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addIncomingSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;)V
    .registers 5

    monitor-enter p0

    .line 291
    :try_start_1
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/SmsStats;->getSmsHashCode(Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;)I

    move-result v0

    iput v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->hashCode:I

    .line 292
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->incomingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSms:I

    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->incomingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    const/16 v0, 0x7530

    .line 293
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V

    .line 296
    sget-object v0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Add new incoming SMS atom: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/MessageNano;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_34
    .catchall {:try_start_1 .. :try_end_34} :catchall_36

    .line 297
    monitor-exit p0

    return-void

    :catchall_36
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addNetworkRequestsV2(Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;)V
    .registers 6

    monitor-enter p0

    .line 477
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;)Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 479
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->requestCount:I

    iget p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->requestCount:I

    add-int/2addr v1, p1

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->requestCount:I

    goto :goto_31

    :catchall_f
    move-exception p1

    goto :goto_38

    .line 481
    :cond_11
    new-instance v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    invoke-direct {v0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;-><init>()V

    .line 482
    iget v1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->capability:I

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->capability:I

    .line 483
    iget v1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->carrierId:I

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->carrierId:I

    .line 484
    iget p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->requestCount:I

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;->requestCount:I

    .line 485
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    const-class v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    iget-object v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2:[Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    const/4 v3, 0x1

    .line 486
    invoke-static {v1, v2, v0, v3}, Lcom/android/internal/util/ArrayUtils;->appendElement(Ljava/lang/Class;[Ljava/lang/Object;Ljava/lang/Object;Z)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2:[Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    :goto_31
    const/16 p1, 0x7530

    .line 489
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_36
    .catchall {:try_start_1 .. :try_end_36} :catchall_f

    .line 490
    monitor-exit p0

    return-void

    :goto_38
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addOutgoingShortCodeSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;)V
    .registers 5

    monitor-enter p0

    .line 701
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;)Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 703
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;->shortCodeSmsCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;->shortCodeSmsCount:I

    goto :goto_1e

    :catchall_e
    move-exception p1

    goto :goto_25

    .line 705
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxOutgoingShortCodeSms:I

    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    :goto_1e
    const/16 p1, 0x7530

    .line 708
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_e

    .line 709
    monitor-exit p0

    return-void

    :goto_25
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addOutgoingSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;)V
    .registers 10

    monitor-enter p0

    .line 301
    :try_start_1
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/SmsStats;->getSmsHashCode(Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;)I

    move-result v0

    iput v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->hashCode:I

    .line 305
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_29

    aget-object v3, v0, v2

    .line 306
    iget-wide v4, v3, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->messageId:J

    iget-wide v6, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->messageId:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_26

    iget v3, v3, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->retryId:I

    iget v4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->retryId:I

    if-lt v3, v4, :cond_26

    add-int/lit8 v3, v3, 0x1

    .line 307
    iput v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->retryId:I

    goto :goto_26

    :catchall_24
    move-exception p1

    goto :goto_58

    :cond_26
    :goto_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 311
    :cond_29
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSms:I

    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    const/16 v0, 0x7530

    .line 312
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V

    .line 315
    sget-object v0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Add new outgoing SMS atom: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/MessageNano;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_56
    .catchall {:try_start_1 .. :try_end_56} :catchall_24

    .line 316
    monitor-exit p0

    return-void

    :goto_58
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addPresenceNotifyEvent(Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;)V
    .registers 5

    monitor-enter p0

    .line 638
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;)Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 640
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->rcsCapsCount:I

    iget v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->rcsCapsCount:I

    add-int/2addr v1, v2

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->rcsCapsCount:I

    .line 641
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->mmtelCapsCount:I

    iget v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->mmtelCapsCount:I

    add-int/2addr v1, v2

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->mmtelCapsCount:I

    .line 642
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->noCapsCount:I

    iget v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->noCapsCount:I

    add-int/2addr v1, v2

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->noCapsCount:I

    .line 643
    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->count:I

    iget p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->count:I

    add-int/2addr v1, p1

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;->count:I

    goto :goto_34

    :catchall_24
    move-exception p1

    goto :goto_3b

    .line 645
    :cond_26
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumPresenceNotifyEventStats:I

    .line 646
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    :goto_34
    const/16 p1, 0x7530

    .line 649
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_39
    .catchall {:try_start_1 .. :try_end_39} :catchall_24

    .line 650
    monitor-exit p0

    return-void

    :goto_3b
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addRcsAcsProvisioningStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;)V
    .registers 7

    monitor-enter p0

    .line 521
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_17

    .line 523
    iget v2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->count:I

    add-int/2addr v2, v1

    iput v2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->count:I

    .line 524
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->stateTimerMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->stateTimerMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->stateTimerMillis:J

    goto :goto_27

    :catchall_15
    move-exception p1

    goto :goto_2e

    .line 527
    :cond_17
    iput v1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->count:I

    .line 528
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumRcsAcsProvisioningStats:I

    .line 529
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    :goto_27
    const/16 p1, 0x7530

    .line 532
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_2c
    .catchall {:try_start_1 .. :try_end_2c} :catchall_15

    .line 533
    monitor-exit p0

    return-void

    :goto_2e
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addRcsClientProvisioningStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;)V
    .registers 5

    monitor-enter p0

    .line 508
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 510
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;->count:I

    goto :goto_1e

    :catchall_e
    move-exception p1

    goto :goto_25

    .line 512
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumRcsClientProvisioningStats:I

    .line 513
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    :goto_1e
    const/16 p1, 0x7530

    .line 516
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_e

    .line 517
    monitor-exit p0

    return-void

    :goto_25
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSatelliteAccessControllerStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;)V
    .registers 5

    monitor-enter p0

    .line 903
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteAccessController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    .line 904
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteAccessController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;

    const/16 p1, 0x7530

    .line 906
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 907
    monitor-exit p0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSatelliteConfigUpdaterStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;)V
    .registers 5

    monitor-enter p0

    .line 891
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 893
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;->count:I

    goto :goto_1e

    :catchall_e
    move-exception p1

    goto :goto_25

    .line 895
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdater:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdater:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    :goto_1e
    const/16 p1, 0x7530

    .line 898
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_e

    .line 899
    monitor-exit p0

    return-void

    :goto_25
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSatelliteControllerStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;)V
    .registers 6

    monitor-enter p0

    .line 714
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;

    if-eqz v0, :cond_e

    .line 715
    array-length v1, v0

    if-nez v1, :cond_17

    goto :goto_e

    :catchall_b
    move-exception p1

    goto/16 :goto_e9

    .line 716
    :cond_e
    :goto_e
    new-instance v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;

    invoke-direct {v0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;-><init>()V

    filled-new-array {v0}, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;

    move-result-object v0

    :cond_17
    const/4 v1, 0x0

    .line 719
    aget-object v1, v0, v1

    .line 720
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfSatelliteServiceEnablementsSuccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfSatelliteServiceEnablementsSuccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfSatelliteServiceEnablementsSuccess:I

    .line 722
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfSatelliteServiceEnablementsFail:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfSatelliteServiceEnablementsFail:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfSatelliteServiceEnablementsFail:I

    .line 724
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfOutgoingDatagramSuccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfOutgoingDatagramSuccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfOutgoingDatagramSuccess:I

    .line 726
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfOutgoingDatagramFail:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfOutgoingDatagramFail:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfOutgoingDatagramFail:I

    .line 728
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfIncomingDatagramSuccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfIncomingDatagramSuccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfIncomingDatagramSuccess:I

    .line 730
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfIncomingDatagramFail:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfIncomingDatagramFail:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfIncomingDatagramFail:I

    .line 732
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeSosSmsSuccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeSosSmsSuccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeSosSmsSuccess:I

    .line 734
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeSosSmsFail:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeSosSmsFail:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeSosSmsFail:I

    .line 736
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeLocationSharingSuccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeLocationSharingSuccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeLocationSharingSuccess:I

    .line 738
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeLocationSharingFail:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeLocationSharingFail:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeLocationSharingFail:I

    .line 740
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfProvisionSuccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfProvisionSuccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfProvisionSuccess:I

    .line 742
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfProvisionFail:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfProvisionFail:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfProvisionFail:I

    .line 744
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDeprovisionSuccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDeprovisionSuccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDeprovisionSuccess:I

    .line 746
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDeprovisionFail:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDeprovisionFail:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDeprovisionFail:I

    .line 748
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->totalServiceUptimeSec:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->totalServiceUptimeSec:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->totalServiceUptimeSec:I

    .line 750
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->totalBatteryConsumptionPercent:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->totalBatteryConsumptionPercent:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->totalBatteryConsumptionPercent:I

    .line 752
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->totalBatteryChargedTimeSec:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->totalBatteryChargedTimeSec:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->totalBatteryChargedTimeSec:I

    .line 754
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeSatelliteServiceEnablementsSuccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeSatelliteServiceEnablementsSuccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeSatelliteServiceEnablementsSuccess:I

    .line 756
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeSatelliteServiceEnablementsFail:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeSatelliteServiceEnablementsFail:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeSatelliteServiceEnablementsFail:I

    .line 758
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeOutgoingDatagramSuccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeOutgoingDatagramSuccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeOutgoingDatagramSuccess:I

    .line 760
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeOutgoingDatagramFail:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeOutgoingDatagramFail:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeOutgoingDatagramFail:I

    .line 762
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeIncomingDatagramSuccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeIncomingDatagramSuccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeIncomingDatagramSuccess:I

    .line 764
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeIncomingDatagramFail:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeIncomingDatagramFail:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDemoModeIncomingDatagramFail:I

    .line 766
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeKeepAliveSuccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeKeepAliveSuccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeKeepAliveSuccess:I

    .line 768
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeKeepAliveFail:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeKeepAliveFail:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDatagramTypeKeepAliveFail:I

    .line 770
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfAllowedSatelliteAccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfAllowedSatelliteAccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfAllowedSatelliteAccess:I

    .line 771
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDisallowedSatelliteAccess:I

    iget v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDisallowedSatelliteAccess:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfDisallowedSatelliteAccess:I

    .line 772
    iget v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfSatelliteAccessCheckFail:I

    iget p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfSatelliteAccessCheckFail:I

    add-int/2addr v2, p1

    iput v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;->countOfSatelliteAccessCheckFail:I

    .line 774
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;

    const/16 p1, 0x7530

    .line 775
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_e7
    .catchall {:try_start_1 .. :try_end_e7} :catchall_b

    .line 776
    monitor-exit p0

    return-void

    :goto_e9
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSatelliteEntitlementStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;)V
    .registers 5

    monitor-enter p0

    .line 879
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 881
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;->count:I

    goto :goto_1e

    :catchall_e
    move-exception p1

    goto :goto_25

    .line 883
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlement:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlement:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    :goto_1e
    const/16 p1, 0x7530

    .line 886
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_e

    .line 887
    monitor-exit p0

    return-void

    :goto_25
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSatelliteIncomingDatagramStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;)V
    .registers 5

    monitor-enter p0

    .line 792
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteIncomingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    .line 793
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteIncomingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;

    const/16 p1, 0x7530

    .line 794
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 795
    monitor-exit p0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSatelliteOutgoingDatagramStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;)V
    .registers 5

    monitor-enter p0

    .line 799
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteOutgoingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    .line 800
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteOutgoingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;

    const/16 p1, 0x7530

    .line 801
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 802
    monitor-exit p0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSatelliteProvisionStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;)V
    .registers 5

    monitor-enter p0

    .line 806
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteProvision:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    .line 807
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteProvision:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;

    const/16 p1, 0x7530

    .line 808
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 809
    monitor-exit p0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSatelliteSessionStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;)V
    .registers 5

    monitor-enter p0

    .line 780
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 782
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;->count:I

    goto :goto_1e

    :catchall_e
    move-exception p1

    goto :goto_25

    .line 784
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    .line 785
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    :goto_1e
    const/16 p1, 0x7530

    .line 787
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_e

    .line 788
    monitor-exit p0

    return-void

    :goto_25
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSatelliteSosMessageRecommenderStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;)V
    .registers 5

    monitor-enter p0

    .line 814
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 816
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;->count:I

    goto :goto_1e

    :catchall_e
    move-exception p1

    goto :goto_25

    .line 818
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommender:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSatelliteStats:I

    .line 819
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommender:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    :goto_1e
    const/16 p1, 0x7530

    .line 822
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_e

    .line 823
    monitor-exit p0

    return-void

    :goto_25
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSipDelegateStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;)V
    .registers 5

    monitor-enter p0

    .line 537
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipDelegateStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipDelegateStats:I

    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipDelegateStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;

    const/16 p1, 0x7530

    .line 539
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 540
    monitor-exit p0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSipMessageResponse(Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;)V
    .registers 5

    monitor-enter p0

    .line 557
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 559
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;->count:I

    goto :goto_1e

    :catchall_e
    move-exception p1

    goto :goto_25

    .line 561
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponse:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipMessageResponseStats:I

    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponse:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    :goto_1e
    const/16 p1, 0x7530

    .line 564
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_e

    .line 565
    monitor-exit p0

    return-void

    :goto_25
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addSipTransportFeatureTagStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;)V
    .registers 7

    monitor-enter p0

    .line 544
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 546
    iget-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->associatedMillis:J

    iget-wide v3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->associatedMillis:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->associatedMillis:J

    goto :goto_1f

    :catchall_f
    move-exception p1

    goto :goto_26

    .line 548
    :cond_11
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumSipTransportFeatureTagStats:I

    .line 549
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    :goto_1f
    const/16 p1, 0x7530

    .line 552
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_f

    .line 553
    monitor-exit p0

    return-void

    :goto_26
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addUceEventStats(Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;)V
    .registers 5

    monitor-enter p0

    .line 626
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->find(Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;)Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 628
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;->count:I

    goto :goto_1e

    :catchall_e
    move-exception p1

    goto :goto_25

    .line 630
    :cond_10
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumUceEventStats:I

    .line 631
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    iput-object p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    :goto_1e
    const/16 p1, 0x7530

    .line 633
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_e

    .line 634
    monitor-exit p0

    return-void

    :goto_25
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addUnmeteredNetworks(IIJ)V
    .registers 8

    monitor-enter p0

    .line 671
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->findUnmeteredNetworks(I)Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    move-result-object v0

    if-nez v0, :cond_24

    .line 674
    new-instance v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    invoke-direct {v0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;-><init>()V

    .line 675
    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;->phoneId:I

    .line 676
    iput p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;->carrierId:I

    .line 677
    iput-wide p3, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;->unmeteredNetworksBitmask:J

    .line 678
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    const-class p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    iget-object p3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->unmeteredNetworks:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    const/4 p4, 0x1

    .line 679
    invoke-static {p2, p3, v0, p4}, Lcom/android/internal/util/ArrayUtils;->appendElement(Ljava/lang/Class;[Ljava/lang/Object;Ljava/lang/Object;Z)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    iput-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->unmeteredNetworks:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    goto :goto_39

    :catchall_22
    move-exception p1

    goto :goto_40

    .line 683
    :cond_24
    iget p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;->carrierId:I

    if-eq p1, p2, :cond_2e

    .line 684
    iput p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;->carrierId:I

    const-wide/16 p1, 0x0

    .line 685
    iput-wide p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;->unmeteredNetworksBitmask:J

    .line 687
    :cond_2e
    iget-wide p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;->unmeteredNetworksBitmask:J

    or-long v1, p1, p3

    cmp-long v1, v1, p1

    if-eqz v1, :cond_3e

    or-long/2addr p1, p3

    .line 688
    iput-wide p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;->unmeteredNetworksBitmask:J

    :goto_39
    const/16 p1, 0x7530

    .line 695
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_3e
    .catchall {:try_start_1 .. :try_end_3e} :catchall_22

    .line 697
    :cond_3e
    monitor-exit p0

    return-void

    :goto_40
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addVoiceCallRatUsage(Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;)V
    .registers 3

    monitor-enter p0

    .line 284
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mVoiceCallRatTracker:Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;->mergeWith(Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;)Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    .line 285
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mVoiceCallRatTracker:Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;->toProto()[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;

    move-result-object v0

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallRatUsage:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;

    const/16 p1, 0x7530

    .line 286
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 287
    monitor-exit p0

    return-void

    :catchall_17
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist addVoiceCallSession(Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;)V
    .registers 5

    monitor-enter p0

    .line 275
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    iget v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mMaxNumVoiceCallSessions:I

    .line 276
    invoke-static {v1, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->insertAtRandomPlace([Ljava/lang/Object;Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    iput-object v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    const/16 v0, 0x7530

    .line 277
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V

    .line 279
    sget-object v0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Add new voice call session: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/protobuf/nano/MessageNano;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2e
    .catchall {:try_start_1 .. :try_end_2e} :catchall_30

    .line 280
    monitor-exit p0

    return-void

    :catchall_30
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist clearAtoms()V
    .registers 2

    monitor-enter p0

    .line 1689
    :try_start_1
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->makeNewPersistAtoms()Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    const/4 v0, 0x0

    .line 1690
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    .line 1691
    monitor-exit p0

    return-void

    :catchall_d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized blacklist flushAtoms()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 1684
    :try_start_2
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_7

    .line 1685
    monitor-exit p0

    return-void

    :catchall_7
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized blacklist getAutoDataSwitchToggleCount()I
    .registers 4

    monitor-enter p0

    .line 1121
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->autoDataSwitchToggleCount:I

    if-lez v1, :cond_12

    const/4 v2, 0x0

    .line 1123
    iput v2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->autoDataSwitchToggleCount:I

    const/16 v0, 0x1f4

    .line 1124
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_10

    goto :goto_12

    :catchall_10
    move-exception v0

    goto :goto_14

    .line 1126
    :cond_12
    :goto_12
    monitor-exit p0

    return v1

    :goto_14
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized blacklist getCarrierRoamingSatelliteControllerStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1611
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteControllerStatsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1613
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteControllerStatsPullTimestampMillis:J

    .line 1614
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteControllerStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;

    const/4 v0, 0x0

    .line 1616
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteControllerStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteControllerStats;

    const/16 p1, 0x1f4

    .line 1618
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1619
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1621
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getCarrierRoamingSatelliteSessionStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1592
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteSessionPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1594
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteSessionPullTimestampMillis:J

    .line 1595
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;

    const/4 v0, 0x0

    .line 1596
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierRoamingSatelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CarrierRoamingSatelliteSession;

    const/16 p1, 0x1f4

    .line 1597
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1598
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1600
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getCellularDataServiceSwitches(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1047
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitchPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_34

    .line 1049
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitchPullTimestampMillis:J

    .line 1050
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    .line 1051
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda4;-><init>()V

    .line 1052
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1053
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    iput-object v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularDataServiceSwitch:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularDataServiceSwitch;

    const/16 p2, 0x1f4

    .line 1054
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_32

    .line 1055
    monitor-exit p0

    return-object p1

    :catchall_32
    move-exception p1

    goto :goto_37

    .line 1057
    :cond_34
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_37
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getCellularServiceStates(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1027
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceStatePullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_34

    .line 1029
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceStatePullTimestampMillis:J

    .line 1030
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceState:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    .line 1031
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1032
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    iput-object v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->cellularServiceState:[Lcom/android/internal/telephony/nano/PersistAtomsProto$CellularServiceState;

    const/16 p2, 0x1f4

    .line 1033
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_32

    .line 1034
    monitor-exit p0

    return-object p1

    :catchall_32
    move-exception p1

    goto :goto_37

    .line 1036
    :cond_34
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_37
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getDataCallSessions(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 984
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSessionPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_35

    .line 985
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSessionPullTimestampMillis:J

    .line 986
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    const/4 v0, 0x0

    .line 987
    new-array v1, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    iput-object v1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;

    const/16 p1, 0x1f4

    .line 988
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V

    .line 989
    array-length p1, p2

    :goto_23
    if-ge v0, p1, :cond_33

    aget-object v1, p2, v0

    .line 991
    iget-object v2, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->handoverFailureCauses:[I

    iget-object v1, v1, Lcom/android/internal/telephony/nano/PersistAtomsProto$DataCallSession;->handoverFailureRat:[I

    invoke-direct {p0, v2, v1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sortBaseOnArray([I[I)V
    :try_end_2e
    .catchall {:try_start_1 .. :try_end_2e} :catchall_31

    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    :catchall_31
    move-exception p1

    goto :goto_38

    .line 994
    :cond_33
    monitor-exit p0

    return-object p2

    .line 996
    :cond_35
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_38
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getDataNetworkValidation(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1573
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    .line 1574
    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidationPullTimestampMillis:J

    sub-long v3, v0, v3

    cmp-long p1, v3, p1

    if-lez p1, :cond_21

    .line 1575
    iput-wide v0, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidationPullTimestampMillis:J

    .line 1576
    iget-object p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidation:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    const/4 p2, 0x0

    .line 1577
    new-array p2, p2, [Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    iput-object p2, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->dataNetworkValidation:[Lcom/android/internal/telephony/nano/PersistAtomsProto$DataNetworkValidation;

    const/16 p2, 0x1f4

    .line 1578
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    .line 1579
    monitor-exit p0

    return-object p1

    :catchall_1f
    move-exception p1

    goto :goto_24

    .line 1581
    :cond_21
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_24
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getGbaEvent(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1403
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEventPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1404
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEventPullTimestampMillis:J

    .line 1405
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    const/4 v0, 0x0

    .line 1406
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->gbaEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$GbaEvent;

    const/16 p1, 0x1f4

    .line 1407
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1408
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1410
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getImsDedicatedBearerEvent(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1319
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEventPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1321
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEventPullTimestampMillis:J

    .line 1322
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    const/4 v0, 0x0

    .line 1324
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerEvent;

    const/16 p1, 0x1f4

    .line 1325
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1326
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1328
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getImsDedicatedBearerListenerEvent(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1299
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEventPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1301
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEventPullTimestampMillis:J

    .line 1302
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    const/4 v0, 0x0

    .line 1304
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsDedicatedBearerListenerEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsDedicatedBearerListenerEvent;

    const/16 p1, 0x1f4

    .line 1305
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1306
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1308
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getImsRegistrationFeatureTagStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1137
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStatsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1139
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationFeatureTagStatsPullTimestampMillis:J

    .line 1140
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    const/4 v0, 0x0

    .line 1142
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationFeatureTagStats;

    const/16 p1, 0x1f4

    .line 1143
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1144
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1146
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getImsRegistrationServiceDescStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;
    .registers 10
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1340
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStatsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_41

    .line 1342
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStatsPullTimestampMillis:J

    .line 1343
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    .line 1346
    array-length p2, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    if-ge v3, p2, :cond_34

    aget-object v4, p1, v3

    const-wide/32 v5, 0x5265c00

    cmp-long v5, v0, v5

    if-lez v5, :cond_31

    .line 1349
    iget-wide v5, v4, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->publishedMillis:J

    invoke-direct {p0, v5, v6, v0, v1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;->publishedMillis:J

    goto :goto_31

    :catchall_2f
    move-exception p1

    goto :goto_44

    :cond_31
    :goto_31
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 1354
    :cond_34
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    new-array v0, v2, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    iput-object v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationServiceDescStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationServiceDescStats;

    const/16 p2, 0x1f4

    .line 1355
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_3f
    .catchall {:try_start_1 .. :try_end_3f} :catchall_2f

    .line 1356
    monitor-exit p0

    return-object p1

    .line 1358
    :cond_41
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_44
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getImsRegistrationStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1068
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStatsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_38

    .line 1070
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStatsPullTimestampMillis:J

    .line 1071
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    .line 1072
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v2, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p2, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1073
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    const/4 v2, 0x0

    new-array v2, v2, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    iput-object v2, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    const/16 p2, 0x1f4

    .line 1074
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V

    .line 1075
    invoke-direct {p0, p1, v0, v1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeData([Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationStats;

    move-result-object p1
    :try_end_34
    .catchall {:try_start_1 .. :try_end_34} :catchall_36

    monitor-exit p0

    return-object p1

    :catchall_36
    move-exception p1

    goto :goto_3b

    .line 1077
    :cond_38
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_3b
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getImsRegistrationTerminations(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1088
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTerminationPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_34

    .line 1090
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTerminationPullTimestampMillis:J

    .line 1091
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTermination:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    .line 1092
    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage$$ExternalSyntheticLambda2;-><init>()V

    .line 1093
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 1094
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    iput-object v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->imsRegistrationTermination:[Lcom/android/internal/telephony/nano/PersistAtomsProto$ImsRegistrationTermination;

    const/16 p2, 0x1f4

    .line 1095
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_32

    .line 1096
    monitor-exit p0

    return-object p1

    :catchall_32
    move-exception p1

    goto :goto_37

    .line 1098
    :cond_34
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_37
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getIncomingSms(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 950
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->incomingSmsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 951
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->incomingSmsPullTimestampMillis:J

    .line 952
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->incomingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    const/4 v0, 0x0

    .line 953
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->incomingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    const/16 p1, 0x1f4

    .line 954
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 955
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 957
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getNetworkRequestsV2(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1108
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2PullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1109
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2PullTimestampMillis:J

    .line 1110
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2:[Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    const/4 v0, 0x0

    .line 1111
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->networkRequestsV2:[Lcom/android/internal/telephony/nano/PersistAtomsProto$NetworkRequestsV2;

    const/16 p1, 0x1f4

    .line 1112
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1113
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1115
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getOutgoingShortCodeSms(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1444
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSmsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1446
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSmsPullTimestampMillis:J

    .line 1447
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    const/4 v0, 0x0

    .line 1448
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingShortCodeSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    const/16 p1, 0x1f4

    .line 1449
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1450
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1452
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getOutgoingSms(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 967
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSmsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 968
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSmsPullTimestampMillis:J

    .line 969
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    const/4 v0, 0x0

    .line 970
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->outgoingSms:[Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    const/16 p1, 0x1f4

    .line 971
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 972
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 974
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getPresenceNotifyEvent(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1385
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEventPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1387
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEventPullTimestampMillis:J

    .line 1388
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    const/4 v0, 0x0

    .line 1389
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->presenceNotifyEvent:[Lcom/android/internal/telephony/nano/PersistAtomsProto$PresenceNotifyEvent;

    const/16 p1, 0x1f4

    .line 1390
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1391
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1393
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getRcsAcsProvisioningStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;
    .registers 10
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1177
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStatsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_41

    .line 1179
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStatsPullTimestampMillis:J

    .line 1180
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    .line 1182
    array-length p2, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    if-ge v3, p2, :cond_34

    aget-object v4, p1, v3

    const-wide/32 v5, 0x5265c00

    cmp-long v5, v0, v5

    if-lez v5, :cond_31

    .line 1185
    iget-wide v5, v4, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->stateTimerMillis:J

    invoke-direct {p0, v5, v6, v0, v1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;->stateTimerMillis:J

    goto :goto_31

    :catchall_2f
    move-exception p1

    goto :goto_44

    :cond_31
    :goto_31
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 1190
    :cond_34
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    new-array v0, v2, [Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    iput-object v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsAcsProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsAcsProvisioningStats;

    const/16 p2, 0x1f4

    .line 1191
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_3f
    .catchall {:try_start_1 .. :try_end_3f} :catchall_2f

    .line 1192
    monitor-exit p0

    return-object p1

    .line 1194
    :cond_41
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_44
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getRcsClientProvisioningStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1157
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStatsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1159
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStatsPullTimestampMillis:J

    .line 1160
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    const/4 v0, 0x0

    .line 1161
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->rcsClientProvisioningStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$RcsClientProvisioningStats;

    const/16 p1, 0x1f4

    .line 1162
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1163
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1165
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSatelliteAccessControllerStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1670
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteAccessControllerPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1672
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteAccessControllerPullTimestampMillis:J

    .line 1673
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteAccessController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;

    const/4 v0, 0x0

    .line 1674
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteAccessController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteAccessController;

    const/16 p1, 0x1f4

    .line 1675
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1676
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1678
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSatelliteConfigUpdaterStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1651
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdaterPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1653
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdaterPullTimestampMillis:J

    .line 1654
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdater:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    const/4 v0, 0x0

    .line 1655
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteConfigUpdater:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteConfigUpdater;

    const/16 p1, 0x1f4

    .line 1656
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1657
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1659
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSatelliteControllerStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1462
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteControllerPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1464
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteControllerPullTimestampMillis:J

    .line 1465
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;

    const/4 v0, 0x0

    .line 1466
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteController:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteController;

    const/16 p1, 0x1f4

    .line 1467
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1468
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1470
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSatelliteEntitlementStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1632
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlementPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1634
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlementPullTimestampMillis:J

    .line 1635
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlement:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    const/4 v0, 0x0

    .line 1636
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteEntitlement:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteEntitlement;

    const/16 p1, 0x1f4

    .line 1637
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1638
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1640
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSatelliteIncomingDatagramStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1499
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteIncomingDatagramPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1501
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteIncomingDatagramPullTimestampMillis:J

    .line 1502
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteIncomingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;

    const/4 v0, 0x0

    .line 1503
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteIncomingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteIncomingDatagram;

    const/16 p1, 0x1f4

    .line 1504
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1505
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1507
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSatelliteOutgoingDatagramStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1518
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteOutgoingDatagramPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1520
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteOutgoingDatagramPullTimestampMillis:J

    .line 1521
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteOutgoingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;

    const/4 v0, 0x0

    .line 1522
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteOutgoingDatagram:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteOutgoingDatagram;

    const/16 p1, 0x1f4

    .line 1523
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1524
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1526
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSatelliteProvisionStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1536
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteProvisionPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1538
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteProvisionPullTimestampMillis:J

    .line 1539
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteProvision:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;

    const/4 v0, 0x0

    .line 1540
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteProvision:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteProvision;

    const/16 p1, 0x1f4

    .line 1541
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1542
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1544
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSatelliteSessionStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1480
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSessionPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1482
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSessionPullTimestampMillis:J

    .line 1483
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    const/4 v0, 0x0

    .line 1484
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSession;

    const/16 p1, 0x1f4

    .line 1485
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1486
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1488
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSatelliteSosMessageRecommenderStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1555
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommenderPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1557
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommenderPullTimestampMillis:J

    .line 1558
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommender:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    const/4 v0, 0x0

    .line 1559
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->satelliteSosMessageRecommender:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SatelliteSosMessageRecommender;

    const/16 p1, 0x1f4

    .line 1560
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1561
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1563
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSipDelegateStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;
    .registers 10
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1204
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipDelegateStatsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_41

    .line 1206
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipDelegateStatsPullTimestampMillis:J

    .line 1207
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipDelegateStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;

    .line 1209
    array-length p2, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    if-ge v3, p2, :cond_34

    aget-object v4, p1, v3

    const-wide/32 v5, 0x5265c00

    cmp-long v5, v0, v5

    if-lez v5, :cond_31

    .line 1212
    iget-wide v5, v4, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;->uptimeMillis:J

    invoke-direct {p0, v5, v6, v0, v1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;->uptimeMillis:J

    goto :goto_31

    :catchall_2f
    move-exception p1

    goto :goto_44

    :cond_31
    :goto_31
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 1217
    :cond_34
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    new-array v0, v2, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;

    iput-object v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipDelegateStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipDelegateStats;

    const/16 p2, 0x1f4

    .line 1218
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_3f
    .catchall {:try_start_1 .. :try_end_3f} :catchall_2f

    .line 1219
    monitor-exit p0

    return-object p1

    .line 1221
    :cond_41
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_44
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSipMessageResponse(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1260
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponsePullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1262
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponsePullTimestampMillis:J

    .line 1263
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponse:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    const/4 v0, 0x0

    .line 1265
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipMessageResponse:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipMessageResponse;

    const/16 p1, 0x1f4

    .line 1266
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1267
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1269
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSipTransportFeatureTagStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;
    .registers 10
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1233
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStatsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_41

    .line 1235
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStatsPullTimestampMillis:J

    .line 1236
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    .line 1238
    array-length p2, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    if-ge v3, p2, :cond_34

    aget-object v4, p1, v3

    const-wide/32 v5, 0x5265c00

    cmp-long v5, v0, v5

    if-lez v5, :cond_31

    .line 1241
    iget-wide v5, v4, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->associatedMillis:J

    invoke-direct {p0, v5, v6, v0, v1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->normalizeDurationTo24H(JJ)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;->associatedMillis:J

    goto :goto_31

    :catchall_2f
    move-exception p1

    goto :goto_44

    :cond_31
    :goto_31
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 1246
    :cond_34
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    new-array v0, v2, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    iput-object v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportFeatureTagStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportFeatureTagStats;

    const/16 p2, 0x1f4

    .line 1247
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_3f
    .catchall {:try_start_1 .. :try_end_3f} :catchall_2f

    .line 1248
    monitor-exit p0

    return-object p1

    .line 1250
    :cond_41
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_44
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getSipTransportSession(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1279
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSessionPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1281
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSessionPullTimestampMillis:J

    .line 1282
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    const/4 v0, 0x0

    .line 1284
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->sipTransportSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$SipTransportSession;

    const/16 p1, 0x1f4

    .line 1285
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1286
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1288
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getUceEventStats(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 1368
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStatsPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 1369
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStatsPullTimestampMillis:J

    .line 1370
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    const/4 v0, 0x0

    .line 1371
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->uceEventStats:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UceEventStats;

    const/16 p1, 0x1f4

    .line 1372
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 1373
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 1375
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getUnmeteredNetworks(II)J
    .registers 7

    monitor-enter p0

    .line 1420
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->findUnmeteredNetworks(I)Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_2f

    const-wide/16 v0, 0x0

    if-nez p1, :cond_b

    .line 1422
    monitor-exit p0

    return-wide v0

    .line 1426
    :cond_b
    :try_start_b
    iget v2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;->carrierId:I

    if-eq v2, p2, :cond_10

    goto :goto_12

    :cond_10
    iget-wide v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;->unmeteredNetworksBitmask:J

    .line 1427
    :goto_12
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    iget-object v3, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->unmeteredNetworks:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    .line 1429
    invoke-static {v2, v3, p1}, Lcom/android/internal/util/ArrayUtils;->removeElement(Ljava/lang/Class;[Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    const-class v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    .line 1428
    invoke-direct {p0, p1, v2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->sanitizeAtoms([Ljava/lang/Object;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    iput-object p1, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->unmeteredNetworks:[Lcom/android/internal/telephony/nano/PersistAtomsProto$UnmeteredNetworks;

    const/16 p1, 0x1f4

    .line 1434
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_2d
    .catchall {:try_start_b .. :try_end_2d} :catchall_2f

    .line 1435
    monitor-exit p0

    return-wide v0

    :catchall_2f
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getVoiceCallRatUsages(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 932
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallRatUsagePullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_2d

    .line 933
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallRatUsagePullTimestampMillis:J

    .line 934
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p1, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallRatUsage:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;

    .line 935
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mVoiceCallRatTracker:Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;

    invoke-virtual {p2}, Lcom/android/internal/telephony/metrics/VoiceCallRatTracker;->clear()V

    .line 936
    iget-object p2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;

    iput-object v0, p2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallRatUsage:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallRatUsage;

    const/16 p2, 0x1f4

    .line 937
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_2b

    .line 938
    monitor-exit p0

    return-object p1

    :catchall_2b
    move-exception p1

    goto :goto_30

    .line 940
    :cond_2d
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_30
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized blacklist getVoiceCallSessions(J)[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;
    .registers 8
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    monitor-enter p0

    .line 915
    :try_start_1
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-wide v3, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallSessionPullTimestampMillis:J

    sub-long/2addr v0, v3

    cmp-long p1, v0, p1

    if-lez p1, :cond_26

    .line 916
    invoke-virtual {p0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->getWallTimeMillis()J

    move-result-wide p1

    iput-wide p1, v2, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallSessionPullTimestampMillis:J

    .line 917
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget-object p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    const/4 v0, 0x0

    .line 918
    new-array v0, v0, [Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    iput-object v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->voiceCallSession:[Lcom/android/internal/telephony/nano/PersistAtomsProto$VoiceCallSession;

    const/16 p1, 0x1f4

    .line 919
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 920
    monitor-exit p0

    return-object p2

    :catchall_24
    move-exception p1

    goto :goto_29

    .line 922
    :cond_26
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_29
    monitor-exit p0

    throw p1
.end method

.method protected blacklist getWallTimeMillis()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2677
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public declared-synchronized blacklist recordToggledAutoDataSwitch()V
    .registers 3

    monitor-enter p0

    .line 471
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->autoDataSwitchToggleCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->autoDataSwitchToggleCount:I

    const/16 v0, 0x7530

    .line 472
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    .line 473
    monitor-exit p0

    return-void

    :catchall_10
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized blacklist setCarrierIdTableVersion(I)Z
    .registers 4

    monitor-enter p0

    .line 458
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->mAtoms:Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;

    iget v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierIdTableVersion:I

    if-ge v1, p1, :cond_13

    .line 459
    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$PersistAtoms;->carrierIdTableVersion:I

    const/16 p1, 0x7530

    .line 460
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->saveAtomsToFile(I)V
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_11

    .line 461
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_11
    move-exception p1

    goto :goto_16

    .line 463
    :cond_13
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :goto_16
    monitor-exit p0

    throw p1
.end method
