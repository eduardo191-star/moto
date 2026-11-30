.class public Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;
.super Ljava/lang/Object;
.source "ExternalSimManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIndEventHandler;,
        Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;,
        Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;,
        Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$RecoveryRealSimTask;,
        Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIoThread;,
        Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$ConnectionHandler;,
        Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$ServerTask;
    }
.end annotation


# static fields
.field private static final blacklist AUTO_RETRY_DURATION:I = 0x7d0

.field private static final blacklist ENG:Z

.field private static final blacklist EVENT_MULTI_SIM_CONFIG_CHANGED:I = 0x2

.field private static final blacklist EVENT_VSIM_INDICATION:I = 0x1

.field private static final blacklist MAX_VSIM_UICC_CMD_LEN:I = 0x10d

.field private static final blacklist NO_RESPONSE_STATUS_WORD_BYTE1:B = 0x0t

.field private static final blacklist NO_RESPONSE_STATUS_WORD_BYTE2:B = 0x0t

.field private static final blacklist NO_RESPONSE_TIMEOUT_DURATION:I = 0x32c8

.field private static final blacklist PLATFORM_READY_CATEGORY_RADIO:I = 0x3

.field private static final blacklist PLATFORM_READY_CATEGORY_SIM_SWITCH:I = 0x2

.field private static blacklist PLUG_IN_AUTO_RETRY:Z = false

.field private static final blacklist PLUG_IN_AUTO_RETRY_TIMEOUT:I = 0x9c40

.field private static final blacklist PREFERED_AKA_SIM_SLOT:Ljava/lang/String; = "vendor.gsm.prefered.aka.sim.slot"

.field private static final blacklist PREFERED_RSIM_SLOT:Ljava/lang/String; = "vendor.gsm.prefered.rsim.slot"

.field static final blacklist PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

.field private static final blacklist RECOVERY_TO_REAL_SIM_TIMEOUT:I = 0x493e0

.field private static final blacklist SET_CAPABILITY_DONE:I = 0x2

.field private static final blacklist SET_CAPABILITY_FAILED:I = 0x3

.field private static final blacklist SET_CAPABILITY_NONE:I = 0x0

.field private static final blacklist SET_CAPABILITY_ONGOING:I = 0x1

.field private static final blacklist SIM_STATE_RETRY_DURATION:I = 0x4e20

.field private static final blacklist SOCKET_OPEN_RETRY_MILLIS:I = 0xfa0

.field private static final blacklist TAG:Ljava/lang/String; = "ExternalSimMgr"

.field private static final blacklist TRY_RESET_MODEM_DURATION:I = 0x7d0

.field private static blacklist sInstance:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

.field private static blacklist sPreferedAkaSlot:I

.field private static blacklist sPreferedRsimSlot:I


# instance fields
.field private blacklist mCi:[Lcom/android/internal/telephony/CommandsInterface;

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mEventHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

.field private blacklist mIndHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIndEventHandler;

.field private final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mLockForEventReq:Ljava/lang/Object;

.field private final blacklist mReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mRecoveryTimer:Ljava/util/Timer;

.field private blacklist mSetCapabilityDone:I

.field private blacklist mUserMainPhoneId:I

.field private blacklist mUserRadioOn:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCi(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)[Lcom/android/internal/telephony/CommandsInterface;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmContext(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEventHandler(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mEventHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIndHandler(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIndEventHandler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mIndHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIndEventHandler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLock(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSetCapabilityDone(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mSetCapabilityDone:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUserRadioOn(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mUserRadioOn:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCi(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;[Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmEventHandler(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mEventHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIndHandler(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIndEventHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mIndHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIndEventHandler;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSetCapabilityDone(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mSetCapabilityDone:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmUserRadioOn(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mUserRadioOn:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msendCapabilityDoneEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sendCapabilityDoneEvent()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msendExternalSimConnectedEvent(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sendExternalSimConnectedEvent(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mwaitRildSetDisabledProperty(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->waitRildSetDisabledProperty(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetENG()Z
    .registers 1

    sget-boolean v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->ENG:Z

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsPreferedAkaSlot()I
    .registers 1

    sget v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sPreferedAkaSlot:I

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsPreferedRsimSlot()I
    .registers 1

    sget v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sPreferedRsimSlot:I

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfputsPreferedAkaSlot(I)V
    .registers 1

    sput p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sPreferedAkaSlot:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfputsPreferedRsimSlot(I)V
    .registers 1

    sput p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sPreferedRsimSlot:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smtruncateString(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->truncateString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 108
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->ENG:Z

    .line 132
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->PLUG_IN_AUTO_RETRY:Z

    .line 146
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sInstance:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    .line 175
    const-string v0, "vendor.gsm.ril.fulluicctype.3"

    const-string v1, "vendor.gsm.ril.fulluicctype.4"

    const-string v2, "vendor.gsm.ril.fulluicctype"

    const-string v3, "vendor.gsm.ril.fulluicctype.2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

    .line 182
    const/4 v0, -0x1

    sput v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sPreferedRsimSlot:I

    .line 183
    sput v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sPreferedAkaSlot:I

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mRecoveryTimer:Ljava/util/Timer;

    .line 147
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mContext:Landroid/content/Context;

    .line 148
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    .line 149
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mIndHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIndEventHandler;

    .line 150
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mEventHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    .line 156
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mLockForEventReq:Ljava/lang/Object;

    .line 157
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mLock:Ljava/lang/Object;

    .line 167
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mSetCapabilityDone:I

    .line 170
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mUserMainPhoneId:I

    .line 173
    iput-boolean v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mUserRadioOn:Z

    .line 279
    new-instance v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$3;

    invoke-direct {v0, p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$3;-><init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)V

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 187
    const-string v0, "ExternalSimMgr"

    const-string v1, "construtor 0 parameter is called - done"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    return-void
.end method

.method private constructor blacklist <init>(Landroid/content/Context;[Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "ci"    # [Lcom/android/internal/telephony/CommandsInterface;

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mRecoveryTimer:Ljava/util/Timer;

    .line 147
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mContext:Landroid/content/Context;

    .line 148
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    .line 149
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mIndHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimIndEventHandler;

    .line 150
    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mEventHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    .line 156
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mLockForEventReq:Ljava/lang/Object;

    .line 157
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mLock:Ljava/lang/Object;

    .line 167
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mSetCapabilityDone:I

    .line 170
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mUserMainPhoneId:I

    .line 173
    iput-boolean v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mUserRadioOn:Z

    .line 279
    new-instance v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$3;

    invoke-direct {v0, p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$3;-><init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)V

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 191
    const-string v0, "construtor 1 parameter is called - start"

    const-string v1, "ExternalSimMgr"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    invoke-virtual {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->initVsimConfiguration()V

    .line 199
    invoke-virtual {p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->startRecoveryTimer()V

    .line 201
    iput-object p1, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mContext:Landroid/content/Context;

    .line 202
    new-instance v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$1;

    invoke-direct {v0, p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$1;-><init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)V

    .line 217
    invoke-virtual {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$1;->start()V

    .line 219
    new-instance v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$2;

    invoke-direct {v0, p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$2;-><init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)V

    .line 233
    invoke-virtual {v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$2;->start()V

    .line 237
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 238
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.ACTION_SET_RADIO_CAPABILITY_DONE"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 239
    const-string v2, "android.intent.action.ACTION_SET_RADIO_CAPABILITY_FAILED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 240
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 242
    const-string v2, "construtor is called - end"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    return-void
.end method

.method private static blacklist getITelephonyEx()Lcom/mediatek/internal/telephony/IMtkTelephonyEx;
    .registers 1

    .line 261
    const-string v0, "phoneEx"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telephony/IMtkTelephonyEx;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getPreferedRsimSlot()I
    .registers 1

    .line 378
    sget v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sPreferedRsimSlot:I

    return v0
.end method

.method public static blacklist isAnyVsimEnabled()Z
    .registers 8

    .line 385
    const-string v0, "ro.vendor.mtk_external_sim_only_slots"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 386
    .local v0, "vsimOnly":I
    const/4 v2, 0x1

    if-eqz v0, :cond_b

    .line 387
    return v2

    .line 389
    :cond_b
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_c
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v4

    if-ge v3, v4, :cond_4a

    .line 390
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    const-string v4, "vendor.gsm.external.sim.enabled"

    const-string v5, "0"

    invoke-static {v3, v4, v5}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 392
    .local v4, "enable":Ljava/lang/String;
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    const-string v6, "vendor.gsm.external.sim.inserted"

    invoke-static {v3, v6, v5}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 394
    .local v6, "inserted":Ljava/lang/String;
    if-eqz v4, :cond_47

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_47

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_47

    if-eqz v6, :cond_47

    .line 395
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_47

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_47

    .line 396
    return v2

    .line 389
    .end local v4    # "enable":Ljava/lang/String;
    .end local v6    # "inserted":Ljava/lang/String;
    :cond_47
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 399
    .end local v3    # "i":I
    :cond_4a
    return v1
.end method

.method public static blacklist isNonDsdaRemoteSimSupport()Z
    .registers 3

    .line 355
    nop

    .line 356
    const-string v0, "ro.vendor.mtk_non_dsda_rsim_support"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_c

    .line 357
    return v2

    .line 360
    :cond_c
    return v1
.end method

.method public static blacklist isSupportVsimHotPlugOut()Z
    .registers 4

    .line 364
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v1

    if-ge v0, v1, :cond_31

    .line 365
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    const-string v1, "vendor.gsm.modem.vsim.capability"

    const-string v2, "0"

    invoke-static {v0, v1, v2}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 367
    .local v1, "capability":Ljava/lang/String;
    if-eqz v1, :cond_2e

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2e

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2e

    .line 368
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    and-int/lit8 v2, v2, 0x2

    if-lez v2, :cond_2e

    .line 370
    const/4 v2, 0x1

    return v2

    .line 364
    .end local v1    # "capability":Ljava/lang/String;
    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 374
    .end local v0    # "i":I
    :cond_31
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist make(Landroid/content/Context;[Lcom/android/internal/telephony/CommandsInterface;)Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "ci"    # [Lcom/android/internal/telephony/CommandsInterface;

    .line 246
    sget-object v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sInstance:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    if-nez v0, :cond_b

    .line 247
    new-instance v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    invoke-direct {v0, p0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;-><init>(Landroid/content/Context;[Lcom/android/internal/telephony/CommandsInterface;)V

    sput-object v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sInstance:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    .line 250
    :cond_b
    sget-object v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sInstance:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    return-object v0
.end method

.method private blacklist sendCapabilityDoneEvent()V
    .registers 5

    .line 265
    new-instance v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    const/16 v1, 0x7d2

    const/4 v2, -0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    .line 270
    .local v0, "event":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    new-instance v1, Landroid/os/Message;

    invoke-direct {v1}, Landroid/os/Message;-><init>()V

    .line 271
    .local v1, "msg":Landroid/os/Message;
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 272
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mEventHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    invoke-virtual {v2, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendMessage(Landroid/os/Message;)Z

    .line 274
    const-string v2, "ExternalSimMgr"

    const-string v3, "sendCapabilityDoneEvent...."

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    return-void
.end method

.method private blacklist sendExternalSimConnectedEvent(I)V
    .registers 6
    .param p1, "connected"    # I

    .line 511
    new-instance v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    .line 516
    .local v0, "connectedEvent":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    const/16 v1, 0xcc

    invoke-virtual {v0, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 518
    invoke-virtual {v0, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 520
    new-instance v1, Landroid/os/Message;

    invoke-direct {v1}, Landroid/os/Message;-><init>()V

    .line 521
    .local v1, "msg":Landroid/os/Message;
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 522
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mEventHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    invoke-virtual {v2, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendMessage(Landroid/os/Message;)Z

    .line 524
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sendExternalSimConnectedEvent connected="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ExternalSimMgr"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 525
    return-void
.end method

.method private static blacklist truncateString(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "original"    # Ljava/lang/String;

    .line 254
    if-eqz p0, :cond_32

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-ge v0, v1, :cond_a

    goto :goto_32

    .line 257
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "***"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 255
    :cond_32
    :goto_32
    return-object p0
.end method

.method private blacklist waitRildSetDisabledProperty(I)V
    .registers 7
    .param p1, "slotId"    # I

    .line 528
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    const-string v0, "vendor.gsm.external.sim.enabled"

    const-string v1, "0"

    invoke-static {p1, v0, v1}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 530
    .local v2, "enabled":Ljava/lang/String;
    :goto_b
    if-eqz v2, :cond_2b

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2b

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2b

    .line 532
    const-wide/16 v3, 0x64

    :try_start_1b
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1e
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_1e} :catch_1f

    .line 535
    goto :goto_23

    .line 533
    :catch_1f
    move-exception v3

    .line 534
    .local v3, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 536
    .end local v3    # "e":Ljava/lang/InterruptedException;
    :goto_23
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    invoke-static {p1, v0, v1}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_b

    .line 539
    :cond_2b
    return-void
.end method


# virtual methods
.method public blacklist disableAllVsimWithResetModem()V
    .registers 4

    .line 476
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v1

    if-ge v0, v1, :cond_11

    .line 477
    invoke-direct {p0, v0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->waitRildSetDisabledProperty(I)V

    .line 476
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 480
    .end local v0    # "i":I
    :cond_11
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mEventHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    if-eqz v0, :cond_1b

    .line 481
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mEventHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->-$$Nest$mretryIfRadioUnavailable(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;)I

    .line 485
    :cond_1b
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->getInstance()Lcom/mediatek/internal/telephony/RadioManager;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->setSilentRebootPropertyForAllModem(Ljava/lang/String;)V

    .line 487
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 488
    .local v0, "uiccCtrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->resetRadioForVsim()V

    .line 489
    const-string v1, "ExternalSimMgr"

    const-string v2, "disableAllVsimWithResetModem..."

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    return-void
.end method

.method public blacklist finalizeService([B)Z
    .registers 5
    .param p1, "userData"    # [B

    .line 336
    const-string v0, "finalizeService() - start"

    const-string v1, "ExternalSimMgr"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    const-string v0, "ro.vendor.mtk_external_sim_support"

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_16

    .line 339
    const-string v0, "initializeService() - mtk_external_sim_support didn\'t support"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    return v2

    .line 343
    :cond_16
    const-string v0, "ctl.stop"

    const-string v2, "osi"

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    const-string v0, "finalizeService() - end"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist initVsimConfiguration()V
    .registers 3

    .line 350
    const-string v0, "vendor.gsm.prefered.rsim.slot"

    const/4 v1, -0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sPreferedRsimSlot:I

    .line 351
    const-string v0, "vendor.gsm.prefered.aka.sim.slot"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->sPreferedAkaSlot:I

    .line 352
    return-void
.end method

.method public blacklist initializeService([B)Z
    .registers 5
    .param p1, "userData"    # [B

    .line 322
    const-string v0, "initializeService() - start"

    const-string v1, "ExternalSimMgr"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    const-string v0, "ro.vendor.mtk_external_sim_support"

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_16

    .line 325
    const-string v0, "initializeService() - mtk_external_sim_support didn\'t support"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    return v2

    .line 329
    :cond_16
    const-string v0, "ctl.start"

    const-string v2, "osi"

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    const-string v0, "initializeService() - end"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist sendDisableEvent(II)V
    .registers 7
    .param p1, "slotId"    # I
    .param p2, "simType"    # I

    .line 493
    new-instance v0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, p1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;-><init>(III)V

    .line 499
    .local v0, "disableEvent":Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 501
    invoke-virtual {v0, p2}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvent;->putInt(I)I

    .line 503
    new-instance v1, Landroid/os/Message;

    invoke-direct {v1}, Landroid/os/Message;-><init>()V

    .line 504
    .local v1, "msg":Landroid/os/Message;
    iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 505
    iget-object v2, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mEventHandler:Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;

    invoke-virtual {v2, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$VsimEvenHandler;->sendMessage(Landroid/os/Message;)Z

    .line 507
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sendDisableEvent["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]...."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ExternalSimMgr"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    return-void
.end method

.method public blacklist startRecoveryTimer()V
    .registers 10

    .line 403
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v1

    const-string v2, "ExternalSimMgr"

    if-ge v0, v1, :cond_87

    .line 404
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    const-string v1, "persist.vendor.radio.external.sim"

    const-string v3, "0"

    invoke-static {v0, v1, v3}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 406
    .local v1, "persist":Ljava/lang/String;
    if-eqz v1, :cond_83

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_83

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 407
    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_83

    .line 408
    iget-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mRecoveryTimer:Ljava/util/Timer;

    if-nez v3, :cond_82

    .line 409
    new-instance v3, Ljava/util/Timer;

    invoke-direct {v3}, Ljava/util/Timer;-><init>()V

    iput-object v3, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mRecoveryTimer:Ljava/util/Timer;

    .line 411
    const v3, 0x493e0

    .line 413
    .local v3, "timout":I
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    .line 416
    const v4, 0x493e0

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 413
    const-string v5, "persist.vendor.radio.vsim.timeout"

    invoke-static {v0, v5, v4}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 419
    .local v4, "userTimeout":Ljava/lang/String;
    :try_start_49
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_56

    .line 420
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_53
    .catch Ljava/lang/NumberFormatException; {:try_start_49 .. :try_end_53} :catch_57

    mul-int/lit16 v5, v5, 0x3e8

    move v3, v5

    .line 424
    :cond_56
    goto :goto_5b

    .line 422
    :catch_57
    move-exception v5

    .line 423
    .local v5, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v5}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 426
    .end local v5    # "e":Ljava/lang/NumberFormatException;
    :goto_5b
    iget-object v5, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mRecoveryTimer:Ljava/util/Timer;

    new-instance v6, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$RecoveryRealSimTask;

    invoke-direct {v6, p0}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager$RecoveryRealSimTask;-><init>(Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;)V

    int-to-long v7, v3

    invoke-virtual {v5, v6, v7, v8}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 428
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "startRecoveryTimer: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    .end local v3    # "timout":I
    .end local v4    # "userTimeout":Ljava/lang/String;
    :cond_82
    return-void

    .line 403
    .end local v1    # "persist":Ljava/lang/String;
    :cond_83
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 433
    .end local v0    # "i":I
    :cond_87
    const-string v0, "No need to startRecoveryTimer since didn\'t set persist VSIM."

    invoke-static {v2, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    return-void
.end method

.method public blacklist stopRecoveryTimer()V
    .registers 3

    .line 437
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mRecoveryTimer:Ljava/util/Timer;

    if-eqz v0, :cond_18

    .line 438
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mRecoveryTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 439
    iget-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mRecoveryTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    .line 440
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->mRecoveryTimer:Ljava/util/Timer;

    .line 441
    const-string v0, "ExternalSimMgr"

    const-string v1, "stopRecoveryTimer."

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    :cond_18
    return-void
.end method
