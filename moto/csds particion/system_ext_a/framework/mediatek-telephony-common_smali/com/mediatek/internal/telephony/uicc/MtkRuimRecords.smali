.class public Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;
.super Lcom/android/internal/telephony/uicc/RuimRecords;
.source "MtkRuimRecords.java"

# interfaces
.implements Lcom/mediatek/internal/telephony/uicc/MtkIccConstants;


# static fields
.field public static final blacklist C2K_PHB_NOT_READY:I = 0x2

.field public static final blacklist C2K_PHB_READY:I = 0x3

.field private static final blacklist CSIM_FDN_SERVICE_MASK_ACTIVE:I = 0x1

.field private static final blacklist CSIM_FDN_SERVICE_MASK_EXIST:I = 0x2

.field private static final blacklist EVENT_DELAYED_SEND_PHB_CHANGE:I = 0x1f7

.field private static final blacklist EVENT_GET_EST_DONE:I = 0x1f5

.field private static final blacklist EVENT_PHB_READY:I = 0x1f8

.field private static final blacklist EVENT_RADIO_STATE_CHANGED:I = 0x1f6

.field public static final blacklist GSM_PHB_NOT_READY:I = 0x0

.field public static final blacklist GSM_PHB_READY:I = 0x1

.field static final blacklist LOG_TAG:Ljava/lang/String; = "RuimRecords"

.field private static final blacklist MCC_LEN:I = 0x3

.field static final blacklist MTK_LOG_TAG:Ljava/lang/String; = "MtkRuimRecords"

.field public static final blacklist PHB_DELAY_SEND_TIME:I = 0x1f4

.field static final blacklist PROPERTY_RIL_C2K_PHB_READY:Ljava/lang/String; = "vendor.cdma.sim.ril.phbready"

.field private static final blacklist PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

.field static final blacklist PROPERTY_RIL_GSM_PHB_READY:Ljava/lang/String; = "vendor.gsm.sim.ril.phbready"

.field private static final blacklist RUIM_FDN_SERVICE_MASK_EXIST_ACTIVE:I = 0x30

.field private static final blacklist RUIM_FDN_SERVICE_MASK_EXIST_INACTIVE:I = 0x10


# instance fields
.field private blacklist mDispose:Z

.field private blacklist mEnableService:[B

.field private final blacklist mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mPendingPhbNotify:Z

.field private blacklist mPhbReady:Z

.field private blacklist mPhbWaitSub:Z

.field private blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field private blacklist mPhoneId:I

.field private blacklist mRuimImsi:Ljava/lang/String;

.field private blacklist mSimService:[B

.field private blacklist mSubId:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmPendingPhbNotify(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPendingPhbNotify:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhbReady(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbWaitSub:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhoneId(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPendingPhbNotify(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPendingPhbNotify:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPhbReady(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbWaitSub:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mbroadcastPhbStateChangedIntent(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;ZZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->broadcastPhbStateChangedIntent(ZZ)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mmtkLogd(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 107
    const-string v0, "vendor.gsm.ril.fulluicctype.3"

    const-string v1, "vendor.gsm.ril.fulluicctype.4"

    const-string v2, "vendor.gsm.ril.fulluicctype"

    const-string v3, "vendor.gsm.ril.fulluicctype.2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 8
    .param p1, "app"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;
    .param p2, "c"    # Landroid/content/Context;
    .param p3, "ci"    # Lcom/android/internal/telephony/CommandsInterface;

    .line 206
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/uicc/RuimRecords;-><init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V

    .line 99
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mRuimImsi:Ljava/lang/String;

    .line 100
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    .line 105
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPendingPhbNotify:Z

    .line 130
    iput v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSubId:I

    .line 131
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    .line 132
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbWaitSub:Z

    .line 133
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mDispose:Z

    .line 134
    new-instance v1, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords$1;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 207
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->getPhoneId()I

    move-result v1

    iput v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    .line 208
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->getPhoneId()I

    move-result v1

    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 209
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MtkRuimRecords X ctor this="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 212
    new-instance v1, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-direct {v1, v3, p3, p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/UiccCardApplication;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    .line 213
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0x1f8

    invoke-virtual {v1, p0, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForPhbReady(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 214
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v3, 0x1f6

    invoke-interface {v1, p0, v3, v0}, Lcom/android/internal/telephony/CommandsInterface;->registerForRadioStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 216
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/AdnRecordCache;->reset()V

    .line 218
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 219
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.mediatek.intent.action.ACTION_SUBINFO_RECORD_UPDATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 220
    const-string v1, "android.intent.action.RADIO_TECHNOLOGY"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 221
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 222
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 223
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v3, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 226
    const-string v1, "updateIccRecords in IccPhoneBookeInterfaceManager"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 227
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v1, :cond_99

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getIccPhoneBookInterfaceManager()Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;

    move-result-object v1

    if-eqz v1, :cond_99

    .line 228
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getIccPhoneBookInterfaceManager()Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;->updateIccRecords(Lcom/android/internal/telephony/uicc/IccRecords;)V

    .line 233
    :cond_99
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->isPhbReady()Z

    move-result v1

    if-eqz v1, :cond_a7

    .line 234
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    .line 235
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-direct {p0, v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->broadcastPhbStateChangedIntent(ZZ)V

    .line 238
    :cond_a7
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    .line 80
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    return-object v0
.end method

.method static synthetic blacklist access$100(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    .line 80
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    return-object v0
.end method

.method static synthetic blacklist access$200(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/AdnRecordCache;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    .line 80
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    return-object v0
.end method

.method static synthetic blacklist access$300(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/AdnRecordCache;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    .line 80
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    return-object v0
.end method

.method static synthetic blacklist access$400(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    .line 80
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    return-object v0
.end method

.method static synthetic blacklist access$500(Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;

    .line 80
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    return-object v0
.end method

.method private blacklist broadcastPhbStateChangedIntent(ZZ)V
    .registers 14
    .param p1, "isReady"    # Z
    .param p2, "isForceSendIntent"    # Z

    .line 552
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v1, 0x1

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1c

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mDispose:Z

    if-eqz v0, :cond_14

    if-eqz p1, :cond_1c

    .line 554
    :cond_14
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPendingPhbNotify:Z

    .line 555
    const-string v0, "broadcastPhbStateChangedIntent, No active Phone will notfiy when dispose"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 556
    return-void

    .line 559
    :cond_1c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "broadcastPhbStateChangedIntent, mPhbReady "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSubId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 560
    const/4 v0, 0x0

    if-ne p1, v1, :cond_5f

    .line 561
    iget v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v2

    .line 562
    .local v2, "subIds":[I
    if-eqz v2, :cond_52

    array-length v3, v2

    if-lez v3, :cond_52

    .line 563
    aget v3, v2, v0

    iput v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSubId:I

    .line 566
    :cond_52
    iget v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSubId:I

    if-gtz v3, :cond_5e

    .line 567
    const-string v0, "broadcastPhbStateChangedIntent, mSubId <= 0"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 568
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbWaitSub:Z

    .line 569
    return-void

    .line 571
    .end local v2    # "subIds":[I
    :cond_5e
    goto :goto_7e

    .line 572
    :cond_5f
    if-ne p2, v1, :cond_74

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    if-ne v2, v1, :cond_74

    .line 573
    iget v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v2

    .line 574
    .restart local v2    # "subIds":[I
    if-eqz v2, :cond_74

    array-length v3, v2

    if-lez v3, :cond_74

    .line 575
    aget v3, v2, v0

    iput v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSubId:I

    .line 578
    .end local v2    # "subIds":[I
    :cond_74
    iget v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSubId:I

    if-gtz v2, :cond_7e

    .line 579
    const-string v0, "broadcastPhbStateChangedIntent, isReady == false and mSubId <= 0"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 580
    return-void

    .line 583
    :cond_7e
    :goto_7e
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mContext:Landroid/content/Context;

    const-string v3, "user"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserManager;

    .line 584
    .local v2, "userManager":Landroid/os/UserManager;
    invoke-virtual {v2}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v3

    .line 585
    .local v3, "isUnlock":Z
    const-string v4, "sys.boot_completed"

    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "1"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11b

    if-nez v3, :cond_9e

    goto/16 :goto_11b

    .line 591
    :cond_9e
    new-instance v1, Landroid/content/Intent;

    const-string v4, "mediatek.intent.action.PHB_STATE_CHANGED"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 592
    .local v1, "intent":Landroid/content/Intent;
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v5

    .line 593
    .local v5, "options":Landroid/app/BroadcastOptions;
    invoke-virtual {v5, v0}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    .line 594
    const-string v0, "ready"

    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 595
    iget v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSubId:I

    const-string v7, "subscription"

    invoke-virtual {v1, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 596
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Broadcasting intent ACTION_PHB_STATE_CHANGED "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " sub id "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSubId:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " phoneId "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 597
    invoke-virtual {v8}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 596
    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 599
    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mContext:Landroid/content/Context;

    sget-object v8, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v9, 0x0

    invoke-virtual {v5}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v10

    invoke-virtual {v6, v1, v8, v9, v10}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 601
    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v4, v6

    .line 602
    .local v4, "bootIntent":Landroid/content/Intent;
    invoke-virtual {v4, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 603
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSubId:I

    invoke-virtual {v4, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 604
    const-string v0, "com.mediatek.simprocessor"

    invoke-virtual {v4, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 606
    const-string v0, "Broadcasting intent ACTION_PHB_STATE_CHANGED to package: simprocessor"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 608
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mContext:Landroid/content/Context;

    sget-object v6, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v0, v4, v6}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 610
    if-nez p1, :cond_11a

    .line 611
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSubId:I

    .line 613
    :cond_11a
    return-void

    .line 586
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v4    # "bootIntent":Landroid/content/Intent;
    .end local v5    # "options":Landroid/app/BroadcastOptions;
    :cond_11b
    :goto_11b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "broadcastPhbStateChangedIntent, boot not completed, isUnlock:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 587
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPendingPhbNotify:Z

    .line 588
    return-void
.end method

.method private blacklist mtkLogd(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 410
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MtkRuimRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkRuimRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    return-void
.end method

.method private blacklist mtkLoge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MtkRuimRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkRuimRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    return-void
.end method

.method private blacklist mtkLogi(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[MtkRuimRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkRuimRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    return-void
.end method

.method private blacklist updatePhbStatus(IZ)V
    .registers 8
    .param p1, "status"    # I
    .param p2, "isSimLocked"    # Z

    .line 616
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[PhbStatus] status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isSimLocked: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPhbReady: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 618
    const/4 v0, 0x0

    .line 619
    .local v0, "isReady":Z
    const/4 v1, 0x0

    .line 621
    .local v1, "simLockedState":Z
    const-string v2, "ro.vendor.mtk_ril_mode"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "c6m_1rild"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 622
    const/4 v1, 0x0

    goto :goto_3f

    .line 624
    :cond_3e
    move v1, p2

    .line 627
    :goto_3f
    const/4 v2, 0x1

    if-ne p1, v2, :cond_44

    .line 628
    const/4 v0, 0x1

    goto :goto_47

    .line 629
    :cond_44
    if-nez p1, :cond_82

    .line 630
    const/4 v0, 0x0

    .line 637
    :goto_47
    const/4 v3, 0x0

    if-eqz v0, :cond_6b

    .line 638
    if-nez v1, :cond_5e

    .line 639
    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    if-nez v4, :cond_58

    .line 640
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    .line 641
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-direct {p0, v2, v3}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->broadcastPhbStateChangedIntent(ZZ)V

    goto :goto_81

    .line 643
    :cond_58
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-direct {p0, v2, v3}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->broadcastPhbStateChangedIntent(ZZ)V

    goto :goto_81

    .line 646
    :cond_5e
    const-string v2, "[PhbStatus] phb ready but sim is not ready."

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 647
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    .line 648
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-direct {p0, v2, v3}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->broadcastPhbStateChangedIntent(ZZ)V

    goto :goto_81

    .line 651
    :cond_6b
    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    if-ne v4, v2, :cond_7c

    .line 652
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/AdnRecordCache;->reset()V

    .line 653
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    .line 654
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-direct {p0, v2, v3}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->broadcastPhbStateChangedIntent(ZZ)V

    goto :goto_81

    .line 656
    :cond_7c
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-direct {p0, v2, v3}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->broadcastPhbStateChangedIntent(ZZ)V

    .line 659
    :goto_81
    return-void

    .line 633
    :cond_82
    const-string v2, "[PhbStatus] not GSM PHB status"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 634
    return-void
.end method


# virtual methods
.method public blacklist dispose()V
    .registers 5

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Disposing MtkRuimRecords "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 244
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mDispose:Z

    .line 245
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->isCdma4GDualModeCard()Z

    move-result v1

    if-nez v1, :cond_47

    .line 246
    const-string v1, "dispose, reset operator numeric, name and country iso"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 247
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v2

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Landroid/telephony/TelephonyManager;->setSimOperatorNumericForPhone(ILjava/lang/String;)V

    .line 248
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2, v3}, Landroid/telephony/TelephonyManager;->setSimOperatorNameForPhone(ILjava/lang/String;)V

    .line 249
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2, v3}, Landroid/telephony/TelephonyManager;->setSimCountryIsoForPhone(ILjava/lang/String;)V

    .line 253
    :cond_47
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    const/4 v2, 0x0

    if-eq v1, v0, :cond_50

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPendingPhbNotify:Z

    if-ne v1, v0, :cond_7d

    .line 254
    :cond_50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MtkRuimRecords Disposing set PHB unready mPendingPhbNotify="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPendingPhbNotify:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "mPhbReady="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 256
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    .line 257
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPendingPhbNotify:Z

    .line 258
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-direct {p0, v0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->broadcastPhbStateChangedIntent(ZZ)V

    .line 260
    :cond_7d
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->unregisterForReady(Landroid/os/Handler;)V

    .line 261
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbWaitSub:Z

    .line 262
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0, p0}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForRadioStateChanged(Landroid/os/Handler;)V

    .line 263
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForPhbReady(Landroid/os/Handler;)V

    .line 264
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 267
    invoke-super {p0}, Lcom/android/internal/telephony/uicc/RuimRecords;->dispose()V

    .line 268
    return-void
.end method

.method public blacklist getCarrierNameDisplayCondition()I
    .registers 5

    .line 386
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->getServiceProviderName()Ljava/lang/String;

    move-result-object v0

    .line 387
    .local v0, "spn":Ljava/lang/String;
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccProfileForPhone(I)Lcom/android/internal/telephony/uicc/UiccProfile;

    move-result-object v1

    .line 388
    .local v1, "uiccProfile":Lcom/android/internal/telephony/uicc/UiccProfile;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getCarrierNameDisplayCondition uiccProfile is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 389
    if-eqz v1, :cond_1d

    move-object v3, v1

    goto :goto_1f

    :cond_1d
    const-string v3, "null"

    :goto_1f
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 388
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 391
    if-eqz v1, :cond_39

    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccProfile;->getOperatorBrandOverride()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_39

    .line 393
    const-string v2, "getCarrierNameDisplayCondition, getOperatorBrandOverride is not null"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 394
    const/4 v2, 0x1

    .local v2, "rule":I
    goto :goto_5f

    .line 395
    .end local v2    # "rule":I
    :cond_39
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mCsimSpnDisplayCondition:Z

    if-nez v2, :cond_44

    .line 397
    const-string v2, "getCarrierNameDisplayCondition, no EF_SPN"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 398
    const/4 v2, 0x1

    .restart local v2    # "rule":I
    goto :goto_5f

    .line 399
    .end local v2    # "rule":I
    :cond_44
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_59

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_59

    .line 400
    const-string v2, "getCarrierNameDisplayCondition, show spn"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 401
    const/4 v2, 0x2

    .restart local v2    # "rule":I
    goto :goto_5f

    .line 403
    .end local v2    # "rule":I
    :cond_59
    const-string v2, "getCarrierNameDisplayCondition, show plmn"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 404
    const/4 v2, 0x1

    .line 406
    .restart local v2    # "rule":I
    :goto_5f
    return v2
.end method

.method public blacklist getSIMServiceStatus(Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;)Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;
    .registers 7
    .param p1, "enService"    # Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;

    .line 433
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->UNKNOWN:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    .line 434
    .local v0, "simServiceStatus":Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    const-string v2, "getSIMServiceStatus enService: "

    if-nez v1, :cond_23

    .line 435
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mParentApp = null."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 436
    return-object v0

    .line 438
    :cond_23
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mParentApp.getType(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 439
    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 438
    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 441
    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;->FDN:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;

    const-string v2, "getSIMServiceStatus mSimService[0]: "

    const/4 v3, 0x0

    if-ne p1, v1, :cond_8f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSimService:[B

    if-eqz v1, :cond_8f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 442
    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v1

    sget-object v4, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;->APPTYPE_RUIM:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    if-ne v1, v4, :cond_8f

    .line 443
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSimService:[B

    aget-byte v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 444
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSimService:[B

    aget-byte v1, v1, v3

    const/16 v2, 0x30

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_80

    .line 446
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->ACTIVATED:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    goto :goto_ea

    .line 447
    :cond_80
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSimService:[B

    aget-byte v1, v1, v3

    const/16 v2, 0x10

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_8c

    .line 449
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->INACTIVATED:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    goto :goto_ea

    .line 452
    :cond_8c
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->NOT_EXIST_IN_SIM:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    goto :goto_ea

    .line 454
    :cond_8f
    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;->FDN:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;

    if-ne p1, v1, :cond_ea

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSimService:[B

    if-eqz v1, :cond_ea

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mEnableService:[B

    if-eqz v1, :cond_ea

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 455
    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v1

    sget-object v4, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;->APPTYPE_CSIM:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    if-ne v1, v4, :cond_ea

    .line 456
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSimService:[B

    aget-byte v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mEnableService[0]: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mEnableService:[B

    aget-byte v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 460
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSimService:[B

    aget-byte v1, v1, v3

    const/4 v2, 0x2

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_de

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mEnableService:[B

    aget-byte v1, v1, v3

    const/4 v4, 0x1

    and-int/2addr v1, v4

    if-ne v1, v4, :cond_de

    .line 463
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->ACTIVATED:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    goto :goto_ea

    .line 464
    :cond_de
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSimService:[B

    aget-byte v1, v1, v3

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_e8

    .line 466
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->INACTIVATED:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    goto :goto_ea

    .line 469
    :cond_e8
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->NOT_EXIST_IN_USIM:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    .line 472
    :cond_ea
    :goto_ea
    return-object v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 11
    .param p1, "msg"    # Landroid/os/Message;

    .line 276
    const/4 v0, 0x0

    .line 278
    .local v0, "isRecordLoadResponse":Z
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mDestroyed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_32

    .line 279
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received message "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] while being destroyed. Ignoring."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLoge(Ljava/lang/String;)V

    .line 281
    return-void

    .line 285
    :cond_32
    :try_start_32
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x4

    const/4 v3, 0x0

    sparse-switch v1, :sswitch_data_160

    .line 348
    invoke-super {p0, p1}, Lcom/android/internal/telephony/uicc/RuimRecords;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_144

    .line 324
    :sswitch_3e
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 325
    .local v1, "ar":Landroid/os/AsyncResult;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[DBG]EVENT_PHB_READY ar:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 326
    if-eqz v1, :cond_144

    iget-object v4, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v4, :cond_144

    iget-object v4, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v4, :cond_144

    .line 327
    iget-object v4, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v4, [I

    .line 328
    .local v4, "phbReadyState":[I
    const/4 v5, 0x0

    .line 329
    .local v5, "isSimLocked":Z
    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v6}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v6

    .line 330
    .local v6, "phoneId":I
    const/4 v7, 0x0

    .line 331
    .local v7, "curSimState":I
    iget v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    invoke-static {v8}, Landroid/telephony/TelephonyManager;->getSimStateForSlotIndex(I)I

    move-result v8

    move v7, v8

    .line 332
    if-eq v7, v2, :cond_7d

    const/4 v2, 0x2

    if-ne v7, v2, :cond_7b

    goto :goto_7d

    :cond_7b
    move v2, v3

    goto :goto_7e

    :cond_7d
    :goto_7d
    const/4 v2, 0x1

    .line 334
    .end local v5    # "isSimLocked":Z
    .local v2, "isSimLocked":Z
    :goto_7e
    aget v3, v4, v3

    invoke-direct {p0, v3, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->updatePhbStatus(IZ)V

    .line 335
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->updateIccFdnStatus()V

    .line 336
    .end local v2    # "isSimLocked":Z
    .end local v4    # "phbReadyState":[I
    .end local v6    # "phoneId":I
    .end local v7    # "curSimState":I
    goto/16 :goto_144

    .line 340
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_88
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->isPhbReady()Z

    move-result v1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    .line 341
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[EVENT_DELAYED_SEND_PHB_CHANGE] isReady : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 342
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    invoke-direct {p0, v1, v3}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->broadcastPhbStateChangedIntent(ZZ)V

    .line 343
    goto/16 :goto_144

    .line 309
    :sswitch_ad
    const-string v1, "Event EVENT_GET_EST_DONE Received"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 310
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 311
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_c1

    .line 312
    const-string v2, "EVENT_GET_EST_DONE failed"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogi(Ljava/lang/String;)V

    .line 313
    goto/16 :goto_144

    .line 315
    :cond_c1
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [B

    iput-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mEnableService:[B

    .line 317
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mEnableService[0]: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mEnableService:[B

    aget-byte v3, v4, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", mEnableService.length: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mEnableService:[B

    array-length v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 319
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->updateIccFdnStatus()V

    .line 320
    goto :goto_144

    .line 288
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_f2
    const-string v1, "Event EVENT_GET_SST_DONE Received"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 289
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->onGetSstDone(Landroid/os/Message;)V

    .line 290
    goto :goto_144

    .line 293
    :sswitch_fb
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 294
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v4, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v4, [Ljava/lang/String;

    .line 295
    .local v4, "localTemp":[Ljava/lang/String;
    iget-object v5, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v5, :cond_108

    .line 296
    goto :goto_144

    .line 299
    :cond_108
    aget-object v3, v4, v3

    iput-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mMyMobileNumber:Ljava/lang/String;

    .line 300
    const/4 v3, 0x3

    aget-object v3, v4, v3

    iput-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mMin2Min1:Ljava/lang/String;

    .line 301
    aget-object v2, v4, v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPrlVersion:Ljava/lang/String;

    .line 303
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MDN: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mMyMobileNumber:Ljava/lang/String;

    const/16 v5, 0x8

    invoke-static {v3, v5}, Lcom/mediatek/internal/telephony/uicc/MtkIccUtilsEx;->getPrintableString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " MIN: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mMin2Min1:Ljava/lang/String;

    .line 304
    invoke-static {v3, v5}, Lcom/mediatek/internal/telephony/uicc/MtkIccUtilsEx;->getPrintableString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 303
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V
    :try_end_143
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_143} :catch_14c
    .catchall {:try_start_32 .. :try_end_143} :catchall_14a

    .line 305
    nop

    .line 355
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v4    # "localTemp":[Ljava/lang/String;
    :cond_144
    :goto_144
    if-eqz v0, :cond_158

    .line 356
    :goto_146
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->onRecordLoaded()V

    goto :goto_158

    .line 355
    :catchall_14a
    move-exception v1

    goto :goto_159

    .line 350
    :catch_14c
    move-exception v1

    .line 352
    .local v1, "exc":Ljava/lang/RuntimeException;
    :try_start_14d
    const-string v2, "RuimRecords"

    const-string v3, "Exception parsing RUIM record"

    invoke-static {v2, v3, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_154
    .catchall {:try_start_14d .. :try_end_154} :catchall_14a

    .line 355
    nop

    .end local v1    # "exc":Ljava/lang/RuntimeException;
    if-eqz v0, :cond_158

    .line 356
    goto :goto_146

    .line 359
    :cond_158
    :goto_158
    return-void

    .line 355
    :goto_159
    if-eqz v0, :cond_15e

    .line 356
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->onRecordLoaded()V

    .line 358
    :cond_15e
    throw v1

    nop

    :sswitch_data_160
    .sparse-switch
        0xa -> :sswitch_fb
        0x11 -> :sswitch_f2
        0x1f5 -> :sswitch_ad
        0x1f7 -> :sswitch_88
        0x1f8 -> :sswitch_3e
    .end sparse-switch
.end method

.method protected blacklist handleRefresh(Lcom/android/internal/telephony/uicc/IccRefreshResponse;)V
    .registers 4
    .param p1, "refreshResponse"    # Lcom/android/internal/telephony/uicc/IccRefreshResponse;

    .line 677
    if-nez p1, :cond_8

    .line 678
    const-string v0, "handleRefresh received without input"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 679
    return-void

    .line 682
    :cond_8
    iget-object v0, p1, Lcom/android/internal/telephony/uicc/IccRefreshResponse;->aid:Ljava/lang/String;

    if-eqz v0, :cond_28

    iget-object v0, p1, Lcom/android/internal/telephony/uicc/IccRefreshResponse;->aid:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p1, Lcom/android/internal/telephony/uicc/IccRefreshResponse;->aid:Ljava/lang/String;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 683
    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getAid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    iget v0, p1, Lcom/android/internal/telephony/uicc/IccRefreshResponse;->refreshResult:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_28

    .line 687
    return-void

    .line 690
    :cond_28
    iget v0, p1, Lcom/android/internal/telephony/uicc/IccRefreshResponse;->refreshResult:I

    const/4 v1, -0x1

    packed-switch v0, :pswitch_data_50

    .line 708
    :pswitch_2e
    const-string v0, "handleRefresh,callback to super"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 709
    invoke-super {p0, p1}, Lcom/android/internal/telephony/uicc/RuimRecords;->handleRefresh(Lcom/android/internal/telephony/uicc/IccRefreshResponse;)V

    goto :goto_4f

    .line 702
    :pswitch_37
    const-string v0, "handleRefresh with REFRESH_INIT_FULL_FILE_UPDATED"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 704
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->handleFileUpdate(I)V

    .line 705
    goto :goto_4f

    .line 698
    :pswitch_40
    const-string v0, "handleRefresh with SIM_REFRESH_RESET"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 699
    goto :goto_4f

    .line 692
    :pswitch_46
    const-string v0, "handleRefresh with SIM_REFRESH_INIT"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 694
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->handleFileUpdate(I)V

    .line 695
    nop

    .line 712
    :goto_4f
    return-void

    :pswitch_data_50
    .packed-switch 0x1
        :pswitch_46
        :pswitch_40
        :pswitch_2e
        :pswitch_37
    .end packed-switch
.end method

.method public blacklist isCdma4GDualModeCard()Z
    .registers 6

    .line 480
    const/4 v0, 0x0

    .line 481
    .local v0, "prop":Ljava/lang/String;
    const/4 v1, 0x0

    .line 483
    .local v1, "values":[Ljava/lang/String;
    iget v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    const/4 v3, 0x0

    if-ltz v2, :cond_77

    iget v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    sget-object v4, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

    array-length v4, v4

    if-lt v2, v4, :cond_f

    goto :goto_77

    .line 487
    :cond_f
    sget-object v2, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->PROPERTY_RIL_FULL_UICC_TYPE:[Ljava/lang/String;

    iget v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    aget-object v2, v2, v4

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 488
    if-eqz v0, :cond_27

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_27

    .line 489
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 491
    :cond_27
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isCdma4GDualModeCard PhoneId "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", prop value= "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", size= "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 492
    if-eqz v1, :cond_4c

    array-length v4, v1

    goto :goto_4d

    :cond_4c
    move v4, v3

    :goto_4d
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 491
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 493
    if-eqz v1, :cond_76

    .line 494
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v4, "USIM"

    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_74

    .line 495
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v4, "CSIM"

    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_74

    const/4 v3, 0x1

    goto :goto_75

    :cond_74
    nop

    .line 494
    :goto_75
    return v3

    .line 497
    :cond_76
    return v3

    .line 484
    :cond_77
    :goto_77
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isCdma4GDualModeCard: invalid PhoneId "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 485
    return v3
.end method

.method public blacklist isPhbReady()Z
    .registers 10

    .line 517
    const-string v0, "false"

    .line 518
    .local v0, "strPhbReady":Ljava/lang/String;
    const-string v1, ""

    .line 519
    .local v1, "strAllSimState":Ljava/lang/String;
    const-string v2, ""

    .line 520
    .local v2, "strCurSimState":Ljava/lang/String;
    const/4 v3, 0x0

    .line 522
    .local v3, "isSimLocked":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[phbReady] Start mPhbReady: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhbReady:Z

    const-string v6, "false"

    const-string v7, "true"

    if-eqz v5, :cond_1c

    move-object v5, v7

    goto :goto_1d

    :cond_1c
    move-object v5, v6

    :goto_1d
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 524
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    const/4 v5, 0x0

    if-nez v4, :cond_2e

    .line 525
    return v5

    .line 527
    :cond_2e
    iget v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    const-string v8, "vendor.gsm.sim.ril.phbready"

    invoke-static {v4, v8, v6}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 530
    const-string v4, "ro.vendor.mtk_ril_mode"

    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "c6m_1rild"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_49

    .line 531
    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    return v4

    .line 533
    :cond_49
    const-string v4, "gsm.sim.state"

    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 534
    if-eqz v1, :cond_70

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_70

    .line 535
    const-string v4, ","

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 536
    .local v4, "values":[Ljava/lang/String;
    iget v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    if-ltz v6, :cond_70

    iget v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    array-length v8, v4

    if-ge v6, v8, :cond_70

    iget v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    aget-object v6, v4, v6

    if-eqz v6, :cond_70

    .line 537
    iget v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    aget-object v2, v4, v6

    .line 540
    .end local v4    # "values":[Ljava/lang/String;
    :cond_70
    const-string v4, "NETWORK_LOCKED"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x1

    if-nez v4, :cond_84

    .line 541
    const-string v4, "PIN_REQUIRED"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_82

    goto :goto_84

    :cond_82
    move v4, v5

    goto :goto_85

    :cond_84
    :goto_84
    move v4, v6

    :goto_85
    move v3, v4

    .line 543
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[phbReady] End strPhbReady: "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ", strAllSimState: "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 546
    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_af

    if-nez v3, :cond_af

    move v5, v6

    :cond_af
    return v5
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 423
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[RuimRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RuimRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 428
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[RuimRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RuimRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    return-void
.end method

.method protected blacklist onAllRecordsLoaded()V
    .registers 5

    .line 363
    invoke-super {p0}, Lcom/android/internal/telephony/uicc/RuimRecords;->onAllRecordsLoaded()V

    .line 366
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAllRecordsLoaded, mParentApp.getType() = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 368
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;->APPTYPE_RUIM:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    const/16 v2, 0x11

    const/16 v3, 0x6f32

    if-ne v0, v1, :cond_37

    .line 369
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFTransparent(ILandroid/os/Message;)V

    goto :goto_57

    .line 370
    :cond_37
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;->APPTYPE_CSIM:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    if-ne v0, v1, :cond_57

    .line 371
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFTransparent(ILandroid/os/Message;)V

    .line 372
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    const/16 v1, 0x1f5

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const/16 v2, 0x6f75

    invoke-virtual {v0, v2, v1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFTransparent(ILandroid/os/Message;)V

    .line 375
    :cond_57
    :goto_57
    return-void
.end method

.method protected blacklist onGetImsiDone(Ljava/lang/String;)V
    .registers 5
    .param p1, "imsi"    # Ljava/lang/String;

    .line 664
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mImsi:Ljava/lang/String;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mImsi:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mImsi:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_23

    .line 665
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mImsi:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "vendor.cdma.icc.operator.mcc"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 668
    :cond_23
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mImsi:Ljava/lang/String;

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mImsi:Ljava/lang/String;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mRuimImsi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3f

    .line 669
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mImsi:Ljava/lang/String;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mRuimImsi:Ljava/lang/String;

    .line 670
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mImsiReadyRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    .line 671
    const-string v0, "MtkRuimRecords: mImsiReadyRegistrants.notifyRegistrants"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 673
    :cond_3f
    return-void
.end method

.method protected blacklist onGetSstDone(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 716
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 717
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_e

    .line 718
    const-string v1, "EVENT_GET_SST_DONE failed"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogi(Ljava/lang/String;)V

    .line 719
    return-void

    .line 721
    :cond_e
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [B

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSimService:[B

    .line 723
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mSimService[0]: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSimService:[B

    const/4 v3, 0x0

    aget-byte v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", data.length: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mSimService:[B

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 725
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->updateIccFdnStatus()V

    .line 726
    return-void
.end method

.method protected blacklist updateIccFdnStatus()V
    .registers 3

    .line 503
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateIccFdnStatus mParentAPP="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  getSIMServiceStatus(Phone.IccService.FDN)="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;->FDN:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;

    .line 505
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->getSIMServiceStatus(Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;)Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  IccServiceStatus.ACTIVATE="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->ACTIVATED:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 503
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mtkLogd(Ljava/lang/String;)V

    .line 508
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    if-eqz v0, :cond_47

    sget-object v0, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;->FDN:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;

    .line 509
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->getSIMServiceStatus(Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;)Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    move-result-object v0

    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->ACTIVATED:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    if-ne v0, v1, :cond_47

    .line 511
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkRuimRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->queryFdn()V

    .line 513
    :cond_47
    return-void
.end method
