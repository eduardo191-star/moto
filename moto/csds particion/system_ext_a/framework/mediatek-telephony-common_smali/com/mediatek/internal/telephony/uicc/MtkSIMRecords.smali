.class public Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;
.super Lcom/android/internal/telephony/uicc/SIMRecords;
.source "MtkSIMRecords.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$SIMBroadCastReceiver;,
        Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;,
        Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener;
    }
.end annotation


# static fields
.field protected static final blacklist ENGDEBUG:Z

.field private static final blacklist EVENT_CFU_IND:I = 0x3fd

.field private static final blacklist EVENT_DELAYED_SEND_PHB_CHANGE:I = 0x402

.field private static final blacklist EVENT_GET_ALL_OPL5G_DONE:I = 0x406

.field private static final blacklist EVENT_GET_CPHSONS_DONE:I = 0x3f1

.field private static final blacklist EVENT_GET_SHORT_CPHSONS_DONE:I = 0x3f2

.field private static final blacklist EVENT_GET_SMSP_DONE:I = 0x3fa

.field private static final blacklist EVENT_IMSI_REFRESH_QUERY:I = 0x3fe

.field private static final blacklist EVENT_IMSI_REFRESH_QUERY_DONE:I = 0x3ff

.field public static final blacklist EVENT_MSISDN:I = 0x64

.field public static final blacklist EVENT_OPL5G:I = 0x67

.field private static final blacklist EVENT_PHB_READY:I = 0x403

.field private static final blacklist EVENT_QUERY_MENU_TITLE_DONE:I = 0x3ed

.field private static final blacklist EVENT_RADIO_AVAILABLE:I = 0x3e9

.field private static final blacklist EVENT_RADIO_STATE_CHANGED:I = 0x3f4

.field private static final blacklist EVENT_RSU_SIM_LOCK_CHANGED:I = 0x405

.field private static final blacklist GSM_PHB_NOT_READY:I = 0x0

.field private static final blacklist GSM_PHB_READY:I = 0x1

.field protected static final blacklist LOG_TAG_EX:Ljava/lang/String; = "MtkSIMRecords"

.field private static final blacklist MTK_SIM_RECORD_EVENT_BASE:I = 0x3e8

.field private static final blacklist SIMRECORD_PROPERTY_RIL_PHB_READY:Ljava/lang/String; = "vendor.gsm.sim.ril.phbready"

.field static final blacklist SIMRECORD_PROPERTY_RIL_PUK1:[Ljava/lang/String;

.field protected static final blacklist USERDEBUG:Z

.field private static final blacklist simServiceNumber:[I

.field private static final blacklist usimServiceNumber:[I


# instance fields
.field blacklist cphsOnsl:Ljava/lang/String;

.field blacklist cphsOnss:Ljava/lang/String;

.field private blacklist isDispose:Z

.field private blacklist isValidMBI:Z

.field private blacklist m5gsOperatorList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mEfSST:[B

.field private blacklist mIsPhbEfResetDone:Z

.field private blacklist mMenuTitleFromEf:Ljava/lang/String;

.field protected blacklist mOldMccMnc:Ljava/lang/String;

.field private blacklist mOldOperatorDefaultName:Ljava/lang/String;

.field private blacklist mPendingPhbNotify:Z

.field private blacklist mPhbReady:Z

.field private blacklist mPhbReceiver:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;

.field private blacklist mPhbWaitSub:Z

.field private blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field private blacklist mSimImsi:Ljava/lang/String;

.field private blacklist mSimReceiver:Landroid/content/BroadcastReceiver;

.field protected blacklist mSlotId:I

.field private blacklist mSpNameInEfSpn:Ljava/lang/String;

.field private blacklist mSpnOverride:Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

.field private blacklist mSubId:I

.field private blacklist mUiccCard:Lcom/android/internal/telephony/uicc/UiccCard;

.field private blacklist mUiccController:Lcom/android/internal/telephony/uicc/UiccController;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmPendingPhbNotify(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPendingPhbNotify:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhbReady(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbWaitSub:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhone(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Lcom/android/internal/telephony/Phone;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPendingPhbNotify(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPendingPhbNotify:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPhbReady(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPhbWaitSub(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbWaitSub:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mbroadcastPhbStateChangedIntent(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;ZZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->broadcastPhbStateChangedIntent(ZZ)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mmtkLog(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 109
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "eng"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->ENGDEBUG:Z

    .line 110
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "user"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->USERDEBUG:Z

    .line 170
    const-string v0, "vendor.gsm.sim.retry.puk1.3"

    const-string v1, "vendor.gsm.sim.retry.puk1.4"

    const-string v2, "vendor.gsm.sim.retry.puk1"

    const-string v3, "vendor.gsm.sim.retry.puk1.2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->SIMRECORD_PROPERTY_RIL_PUK1:[Ljava/lang/String;

    .line 186
    const/16 v0, 0xd

    new-array v1, v0, [I

    fill-array-data v1, :array_34

    sput-object v1, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->simServiceNumber:[I

    .line 190
    new-array v0, v0, [I

    fill-array-data v0, :array_52

    sput-object v0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->usimServiceNumber:[I

    return-void

    nop

    :array_34
    .array-data 4
        0x1
        0x11
        0x33
        0x34
        0x36
        0x37
        0x38
        0x0
        0xc
        0x3
        0x7
        0x0
        0x0
    .end array-data

    :array_52
    .array-data 4
        0x0
        0x13
        0x2d
        0x2e
        0x30
        0x31
        0x33
        0x47
        0xc
        0x2
        0x0
        0x2a
        0x0
    .end array-data
.end method

.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 10
    .param p1, "app"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;
    .param p2, "c"    # Landroid/content/Context;
    .param p3, "ci"    # Lcom/android/internal/telephony/CommandsInterface;

    .line 208
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/uicc/SIMRecords;-><init>(Lcom/android/internal/telephony/uicc/UiccCardApplication;Landroid/content/Context;Lcom/android/internal/telephony/CommandsInterface;)V

    .line 152
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSubId:I

    .line 153
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    .line 154
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbWaitSub:Z

    .line 155
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mIsPhbEfResetDone:Z

    .line 158
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPendingPhbNotify:Z

    .line 161
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isValidMBI:Z

    .line 167
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSimImsi:Ljava/lang/String;

    .line 168
    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mEfSST:[B

    .line 178
    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->m5gsOperatorList:Ljava/util/ArrayList;

    .line 180
    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpNameInEfSpn:Ljava/lang/String;

    .line 182
    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMenuTitleFromEf:Ljava/lang/String;

    .line 185
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isDispose:Z

    .line 199
    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpnOverride:Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    .line 204
    const-string v2, ""

    iput-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOldMccMnc:Ljava/lang/String;

    .line 205
    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOldOperatorDefaultName:Ljava/lang/String;

    .line 209
    const-string v2, "MtkSIMRecords constructor"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 211
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->getPhoneId()I

    move-result v2

    iput v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    .line 212
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    .line 213
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    iget v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccCard(I)Lcom/android/internal/telephony/uicc/UiccCard;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mUiccCard:Lcom/android/internal/telephony/uicc/UiccCard;

    .line 214
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mUiccCard Instance = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mUiccCard:Lcom/android/internal/telephony/uicc/UiccCard;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 215
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccCardApplication;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 217
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpnOverride:Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    .line 219
    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->cphsOnsl:Ljava/lang/String;

    .line 220
    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->cphsOnss:Ljava/lang/String;

    .line 222
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0x3fd

    invoke-virtual {v2, p0, v3, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForCallForwardingInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 223
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v3, 0x3f4

    invoke-interface {v2, p0, v3, v1}, Lcom/android/internal/telephony/CommandsInterface;->registerForRadioStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 224
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v3, 0x3e9

    invoke-interface {v2, p0, v3, v1}, Lcom/android/internal/telephony/CommandsInterface;->registerForAvailable(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 226
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0x3fe

    invoke-virtual {v2, p0, v3, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForImsiRefreshDone(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 227
    new-instance v2, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$SIMBroadCastReceiver;

    invoke-direct {v2, p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$SIMBroadCastReceiver;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$SIMBroadCastReceiver-IA;)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSimReceiver:Landroid/content/BroadcastReceiver;

    .line 228
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 229
    .local v2, "filter":Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 230
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSimReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 232
    new-instance v3, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-direct {v3, v4, p3, p1}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/uicc/UiccCardApplication;)V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    .line 233
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v4, 0x403

    invoke-virtual {v3, p0, v4, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForPhbReady(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 234
    new-instance v3, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;

    invoke-direct {v3, p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver-IA;)V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReceiver:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;

    .line 235
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 236
    .local v3, "phbFilter":Landroid/content/IntentFilter;
    const-string v4, "com.mediatek.intent.action.ACTION_SUBINFO_RECORD_UPDATED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 239
    const-string v4, "android.intent.action.RADIO_TECHNOLOGY"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 240
    const-string v4, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 241
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReceiver:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;

    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 244
    const-string v4, "SIMRecords updateIccRecords"

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 245
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v4, :cond_f3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getIccPhoneBookInterfaceManager()Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;

    move-result-object v4

    if-eqz v4, :cond_f3

    .line 246
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getIccPhoneBookInterfaceManager()Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;

    move-result-object v4

    invoke-virtual {v4, p0}, Lcom/android/internal/telephony/IccPhoneBookInterfaceManager;->updateIccRecords(Lcom/android/internal/telephony/uicc/IccRecords;)V

    .line 251
    :cond_f3
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isPhbReady()Z

    move-result v4

    if-eqz v4, :cond_106

    .line 252
    const-string v4, "Phonebook is ready."

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 253
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    .line 254
    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    invoke-direct {p0, v4, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->broadcastPhbStateChangedIntent(ZZ)V

    .line 259
    :cond_106
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v4, 0x405

    invoke-virtual {v0, p0, v4, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForRsuSimLockChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 261
    return-void
.end method

.method static synthetic blacklist access$002(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;
    .param p1, "x1"    # Ljava/lang/String;

    .line 107
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMsisdn:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic blacklist access$100(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Lcom/android/internal/telephony/RegistrantList;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    .line 107
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsEventsRegistrants:Lcom/android/internal/telephony/RegistrantList;

    return-object v0
.end method

.method static synthetic blacklist access$200(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Landroid/content/Context;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    .line 107
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic blacklist access$300(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    .line 107
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    return-object v0
.end method

.method static synthetic blacklist access$400(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    .line 107
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    return-object v0
.end method

.method static synthetic blacklist access$500(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Lcom/android/internal/telephony/uicc/AdnRecordCache;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    .line 107
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    return-object v0
.end method

.method static synthetic blacklist access$600(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)Lcom/android/internal/telephony/uicc/AdnRecordCache;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;

    .line 107
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    return-object v0
.end method

.method private blacklist broadcastPhbStateChangedIntent(ZZ)V
    .registers 14
    .param p1, "isReady"    # Z
    .param p2, "isForceSendIntent"    # Z

    .line 1368
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v1, 0x1

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    if-eq v0, v1, :cond_1b

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isDispose:Z

    if-eqz v0, :cond_13

    if-eqz p1, :cond_1b

    .line 1370
    :cond_13
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPendingPhbNotify:Z

    .line 1371
    const-string v0, "broadcastPhbStateChangedIntent, No active Phone, will notfiy when dispose"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1372
    return-void

    .line 1375
    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "broadcastPhbStateChangedIntent, mPhbReady "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSubId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1376
    if-ne p1, v1, :cond_7c

    .line 1377
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSubscriptionManager;->getSubIdUsingPhoneId(I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSubId:I

    .line 1379
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-static {v0}, Landroid/telephony/TelephonyManager;->getSimStateForSlotIndex(I)I

    move-result v0

    .line 1381
    .local v0, "curSimState":I
    iget v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSubId:I

    if-lez v2, :cond_57

    if-nez v0, :cond_56

    goto :goto_57

    .line 1387
    .end local v0    # "curSimState":I
    :cond_56
    goto :goto_94

    .line 1382
    .restart local v0    # "curSimState":I
    :cond_57
    :goto_57
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "broadcastPhbStateChangedIntent, mSubId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSubId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", sim state "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1384
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbWaitSub:Z

    .line 1385
    return-void

    .line 1388
    .end local v0    # "curSimState":I
    :cond_7c
    if-ne p2, v1, :cond_8a

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    if-ne v0, v1, :cond_8a

    .line 1389
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/MtkSubscriptionManager;->getSubIdUsingPhoneId(I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSubId:I

    .line 1391
    :cond_8a
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSubId:I

    if-gtz v0, :cond_94

    .line 1392
    const-string v0, "broadcastPhbStateChangedIntent, isReady == false and mSubId <= 0"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1393
    return-void

    .line 1396
    :cond_94
    :goto_94
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    const-string v2, "user"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 1397
    .local v0, "userManager":Landroid/os/UserManager;
    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v2

    .line 1398
    .local v2, "isUnlock":Z
    const-string v3, "sys.boot_completed"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "1"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_132

    if-nez v2, :cond_b4

    goto/16 :goto_132

    .line 1403
    :cond_b4
    new-instance v1, Landroid/content/Intent;

    const-string v3, "mediatek.intent.action.PHB_STATE_CHANGED"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1404
    .local v1, "intent":Landroid/content/Intent;
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v4

    .line 1405
    .local v4, "options":Landroid/app/BroadcastOptions;
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    .line 1406
    const-string v5, "ready"

    invoke-virtual {v1, v5, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1407
    iget v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSubId:I

    const-string v7, "subscription"

    invoke-virtual {v1, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1408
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

    iget v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSubId:I

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " phoneId "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 1409
    invoke-virtual {v8}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1408
    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1411
    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    sget-object v8, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v9, 0x0

    invoke-virtual {v4}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v10

    invoke-virtual {v6, v1, v8, v9, v10}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1413
    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v3, v6

    .line 1414
    .local v3, "bootIntent":Landroid/content/Intent;
    invoke-virtual {v3, v5, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1415
    iget v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSubId:I

    invoke-virtual {v3, v7, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1416
    const-string v5, "com.mediatek.simprocessor"

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1418
    const-string v5, "Broadcasting ACTION_PHB_STATE_CHANGED to package: simprocessor"

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1420
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    sget-object v6, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v5, v3, v6}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 1422
    if-nez p1, :cond_131

    .line 1423
    const/4 v5, -0x1

    iput v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSubId:I

    .line 1425
    :cond_131
    return-void

    .line 1399
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v3    # "bootIntent":Landroid/content/Intent;
    .end local v4    # "options":Landroid/app/BroadcastOptions;
    :cond_132
    :goto_132
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "broadcastPhbStateChangedIntent, boot not completed, isUnlock:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1400
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPendingPhbNotify:Z

    .line 1401
    return-void
.end method

.method private blacklist fetchCPHSOns()V
    .registers 4

    .line 1072
    const-string v0, "fetchCPHSOns()"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1073
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->cphsOnsl:Ljava/lang/String;

    .line 1074
    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->cphsOnss:Ljava/lang/String;

    .line 1075
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    .line 1076
    const/16 v1, 0x3f1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 1075
    const/16 v2, 0x6f14

    invoke-virtual {v0, v2, v1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFTransparent(ILandroid/os/Message;)V

    .line 1077
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    .line 1078
    const/16 v1, 0x3f2

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 1077
    const/16 v2, 0x6f18

    invoke-virtual {v0, v2, v1}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFTransparent(ILandroid/os/Message;)V

    .line 1079
    return-void
.end method

.method private blacklist fetchOpl5g()V
    .registers 5

    .line 1750
    const-string v0, "fetchOpl5g..."

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1751
    const-string v0, "3F007FFF5FC0"

    .line 1752
    .local v0, "filePath":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    .line 1753
    const/16 v2, 0x406

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 1752
    const/16 v3, 0x4f08

    invoke-virtual {v1, v3, v0, v2}, Lcom/android/internal/telephony/uicc/IccFileHandler;->loadEFLinearFixedAll(ILjava/lang/String;Landroid/os/Message;)V

    .line 1754
    return-void
.end method

.method private blacklist findBestLanguage([B)Ljava/lang/String;
    .registers 11
    .param p1, "languages"    # [B

    .line 660
    const/4 v0, 0x0

    .line 661
    .local v0, "bestMatch":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/AssetManager;->getLocales()[Ljava/lang/String;

    move-result-object v1

    .line 663
    .local v1, "locales":[Ljava/lang/String;
    const/4 v2, 0x0

    if-eqz p1, :cond_75

    if-nez v1, :cond_11

    goto :goto_75

    .line 666
    :cond_11
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_12
    add-int/lit8 v4, v3, 0x1

    array-length v5, p1

    if-ge v4, v5, :cond_74

    .line 668
    :try_start_17
    new-instance v4, Ljava/lang/String;

    const-string v5, "ISO-8859-1"

    const/4 v6, 0x2

    invoke-direct {v4, p1, v3, v6, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 669
    .local v4, "lang":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "languages from sim = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 670
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_36
    array-length v7, v1

    if-ge v5, v7, :cond_56

    .line 671
    aget-object v7, v1, v5

    if-eqz v7, :cond_53

    aget-object v7, v1, v5

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-lt v7, v6, :cond_53

    aget-object v7, v1, v5

    .line 672
    const/4 v8, 0x0

    invoke-virtual {v7, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7
    :try_end_50
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_17 .. :try_end_50} :catch_5a

    if-eqz v7, :cond_53

    .line 673
    return-object v4

    .line 670
    :cond_53
    add-int/lit8 v5, v5, 0x1

    goto :goto_36

    .line 676
    .end local v5    # "j":I
    :cond_56
    if-eqz v0, :cond_59

    goto :goto_74

    .line 679
    .end local v4    # "lang":Ljava/lang/String;
    :cond_59
    goto :goto_71

    .line 677
    :catch_5a
    move-exception v4

    .line 678
    .local v4, "e":Ljava/io/UnsupportedEncodingException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to parse USIM language records"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 666
    .end local v4    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_71
    add-int/lit8 v3, v3, 0x2

    goto :goto_12

    .line 682
    .end local v3    # "i":I
    :cond_74
    :goto_74
    return-object v2

    .line 663
    :cond_75
    :goto_75
    return-object v2
.end method

.method private blacklist isMatchingPlmnForEfOpl(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 14
    .param p1, "simPlmn"    # Ljava/lang/String;
    .param p2, "bcchPlmn"    # Ljava/lang/String;

    .line 1083
    const/4 v0, 0x0

    if-eqz p1, :cond_b4

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b4

    if-eqz p2, :cond_b4

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    goto/16 :goto_b4

    .line 1086
    :cond_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isMatchingPlmnForEfOpl(): simPlmn = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", bcchPlmn = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1093
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 1094
    .local v1, "simPlmnLen":I
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    .line 1095
    .local v2, "bcchPlmnLen":I
    const/4 v3, 0x5

    if-lt v1, v3, :cond_b3

    if-ge v2, v3, :cond_44

    goto/16 :goto_b3

    .line 1098
    :cond_44
    const/4 v4, 0x0

    .line 1099
    .local v4, "i":I
    const/4 v4, 0x0

    :goto_46
    const/16 v5, 0x44

    const/16 v6, 0x64

    if-ge v4, v3, :cond_67

    .line 1100
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-eq v7, v6, :cond_64

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v5, :cond_59

    .line 1101
    goto :goto_64

    .line 1102
    :cond_59
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {p2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v5, v6, :cond_64

    .line 1103
    return v0

    .line 1099
    :cond_64
    :goto_64
    add-int/lit8 v4, v4, 0x1

    goto :goto_46

    .line 1106
    :cond_67
    const/4 v7, 0x1

    const/4 v8, 0x6

    if-ne v1, v8, :cond_86

    if-ne v2, v8, :cond_86

    .line 1107
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-eq v8, v6, :cond_85

    .line 1108
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v6, v5, :cond_85

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v5, v3, :cond_84

    goto :goto_85

    .line 1111
    :cond_84
    return v0

    .line 1109
    :cond_85
    :goto_85
    return v7

    .line 1113
    :cond_86
    const/16 v9, 0x30

    if-ne v2, v8, :cond_9d

    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-eq v10, v9, :cond_9d

    .line 1114
    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-eq v10, v6, :cond_9d

    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-eq v10, v5, :cond_9d

    .line 1115
    return v0

    .line 1116
    :cond_9d
    if-ne v1, v8, :cond_b2

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-eq v8, v9, :cond_b2

    .line 1117
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-eq v8, v6, :cond_b2

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v5, :cond_b2

    .line 1118
    return v0

    .line 1121
    :cond_b2
    return v7

    .line 1096
    .end local v4    # "i":I
    :cond_b3
    :goto_b3
    return v0

    .line 1084
    .end local v1    # "simPlmnLen":I
    .end local v2    # "bcchPlmnLen":I
    :cond_b4
    :goto_b4
    return v0
.end method

.method private blacklist isPlmnEqualsSimNumeric(Ljava/lang/String;)Z
    .registers 8
    .param p1, "plmn"    # Ljava/lang/String;

    .line 1125
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    .line 1126
    .local v0, "mccmnc":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 1128
    :cond_8
    if-eqz v0, :cond_35

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    goto :goto_35

    .line 1133
    :cond_13
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1b

    .line 1134
    return v3

    .line 1136
    :cond_1b
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x5

    if-ne v2, v4, :cond_34

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v5, 0x6

    if-ne v2, v5, :cond_34

    .line 1137
    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 1138
    return v3

    .line 1141
    :cond_34
    return v1

    .line 1129
    :cond_35
    :goto_35
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isPlmnEqualsSimNumeric: getOperatorNumeric error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1130
    return v1
.end method

.method private blacklist mtkLog(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1570
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SIMRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSIMRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1571
    return-void
.end method

.method private blacklist mtkLoge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1574
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SIMRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSIMRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1575
    return-void
.end method

.method private blacklist mtkLogi(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1586
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SIMRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSIMRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1587
    return-void
.end method

.method private blacklist mtkLogv(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SIMRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSIMRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1583
    return-void
.end method

.method private blacklist mtkLogw(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "tr"    # Ljava/lang/Throwable;

    .line 1578
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SIMRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSIMRecords"

    invoke-static {v1, v0, p2}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1579
    return-void
.end method

.method private blacklist parseEFopl5g(Ljava/util/ArrayList;)V
    .registers 15
    .param p1, "messages"    # Ljava/util/ArrayList;

    .line 1026
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1027
    .local v0, "count":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "parseEFopl5g(): opl has "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " records"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLogi(Ljava/lang/String;)V

    .line 1029
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->m5gsOperatorList:Ljava/util/ArrayList;

    .line 1030
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_28
    if-ge v1, v0, :cond_de

    .line 1031
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 1033
    .local v2, "data":[B
    const/4 v3, 0x0

    const/4 v4, 0x3

    invoke-static {v2, v3, v4}, Lcom/mediatek/internal/telephony/MtkIccUtils;->parsePlmnToStringForEfOpl([BII)Ljava/lang/String;

    move-result-object v5

    .line 1035
    .local v5, "sPlmn":Ljava/lang/String;
    new-array v6, v4, [B

    .line 1036
    .local v6, "minLac":[B
    aget-byte v7, v2, v4

    aput-byte v7, v6, v3

    .line 1037
    const/4 v7, 0x4

    aget-byte v7, v2, v7

    const/4 v8, 0x1

    aput-byte v7, v6, v8

    .line 1038
    const/4 v7, 0x5

    aget-byte v7, v2, v7

    const/4 v9, 0x2

    aput-byte v7, v6, v9

    .line 1039
    invoke-static {v6}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v7

    const/16 v10, 0x10

    invoke-static {v7, v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v7

    .line 1041
    .local v7, "minLAC":I
    new-array v4, v4, [B

    .line 1042
    .local v4, "maxLac":[B
    const/4 v11, 0x6

    aget-byte v11, v2, v11

    aput-byte v11, v4, v3

    .line 1043
    const/4 v11, 0x7

    aget-byte v11, v2, v11

    aput-byte v11, v4, v8

    .line 1044
    const/16 v11, 0x8

    aget-byte v11, v2, v11

    aput-byte v11, v4, v9

    .line 1045
    invoke-static {v4}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v9

    .line 1047
    .local v9, "maxLAC":I
    new-array v8, v8, [B

    .line 1048
    .local v8, "pnnRecordIndex":[B
    const/16 v11, 0x9

    aget-byte v11, v2, v11

    aput-byte v11, v8, v3

    .line 1049
    invoke-static {v8}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    .line 1051
    .local v3, "pnnIndex":I
    new-instance v10, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;

    invoke-direct {v10, v5, v7, v9, v3}, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;-><init>(Ljava/lang/String;III)V

    .line 1053
    .local v10, "oplRec":Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "parseEFopl5g(): record="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " content="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 1054
    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " sPlmn="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v12, v10, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->plmnNumericPattern:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " nMinLAC="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v10, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->lacTacStart:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " nMaxLAC="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v10, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->lacTacEnd:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " nPnnIndex="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v10, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->pnnRecordId:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1053
    invoke-direct {p0, v11}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLogi(Ljava/lang/String;)V

    .line 1059
    iget-object v11, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->m5gsOperatorList:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1030
    .end local v2    # "data":[B
    .end local v3    # "pnnIndex":I
    .end local v4    # "maxLac":[B
    .end local v5    # "sPlmn":Ljava/lang/String;
    .end local v6    # "minLac":[B
    .end local v7    # "minLAC":I
    .end local v8    # "pnnRecordIndex":[B
    .end local v9    # "maxLAC":I
    .end local v10    # "oplRec":Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_28

    .line 1061
    .end local v1    # "i":I
    :cond_de
    return-void
.end method

.method private blacklist setSystemProperty(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "val"    # Ljava/lang/String;

    .line 747
    const-string v0, "vendor.gsm.sim.operator.default-name"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 748
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOldOperatorDefaultName:Ljava/lang/String;

    if-nez v0, :cond_e

    if-eqz p2, :cond_1a

    :cond_e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOldOperatorDefaultName:Ljava/lang/String;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOldOperatorDefaultName:Ljava/lang/String;

    .line 749
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 750
    :cond_1a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "set PROPERTY_ICC_OPERATOR_DEFAULT_NAME same value. val:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 751
    return-void

    .line 753
    :cond_31
    iput-object p2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOldOperatorDefaultName:Ljava/lang/String;

    .line 756
    :cond_33
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v0

    invoke-direct {p0, v0, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->setTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 757
    return-void
.end method

.method private blacklist setTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)V
    .registers 13
    .param p1, "phoneId"    # I
    .param p2, "property"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/String;

    .line 763
    const-string v0, ""

    .line 764
    .local v0, "propVal":Ljava/lang/String;
    const/4 v1, 0x0

    .line 765
    .local v1, "p":[Ljava/lang/String;
    invoke-static {p2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 767
    .local v2, "prop":Ljava/lang/String;
    if-nez p3, :cond_b

    .line 768
    const-string p3, ""

    .line 770
    :cond_b
    const/16 v3, 0x2c

    const/16 v4, 0x20

    invoke-virtual {p3, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 771
    const-string v3, ","

    if-eqz v2, :cond_1a

    .line 772
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 775
    :cond_1a
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v4

    const-string v5, " value: "

    const-string v6, " property="

    if-nez v4, :cond_55

    .line 776
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setTelephonyProperty: invalid phoneId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " prop="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 778
    return-void

    .line 781
    :cond_55
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_56
    if-ge v4, p1, :cond_79

    .line 782
    const-string v7, ""

    .line 783
    .local v7, "str":Ljava/lang/String;
    if-eqz v1, :cond_61

    array-length v8, v1

    if-ge v4, v8, :cond_61

    .line 784
    aget-object v7, v1, v4

    .line 786
    :cond_61
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 781
    .end local v7    # "str":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_56

    .line 789
    .end local v4    # "i":I
    :cond_79
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 790
    if-eqz v1, :cond_ab

    .line 791
    add-int/lit8 v4, p1, 0x1

    .restart local v4    # "i":I
    :goto_8e
    array-length v7, v1

    if-ge v4, v7, :cond_ab

    .line 792
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v1, v4

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 791
    add-int/lit8 v4, v4, 0x1

    goto :goto_8e

    .line 796
    .end local v4    # "i":I
    :cond_ab
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    .line 798
    .local v3, "propValLen":I
    :try_start_af
    const-string v4, "utf-8"

    invoke-virtual {v0, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    array-length v4, v4
    :try_end_b6
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_af .. :try_end_b6} :catch_b8

    move v3, v4

    .line 801
    goto :goto_be

    .line 799
    :catch_b8
    move-exception v4

    .line 800
    .local v4, "e":Ljava/io/UnsupportedEncodingException;
    const-string v7, "setTelephonyProperty: utf-8 not supported"

    invoke-direct {p0, v7}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 802
    .end local v4    # "e":Ljava/io/UnsupportedEncodingException;
    :goto_be
    const/16 v4, 0x5b

    if-le v3, v4, :cond_f3

    .line 803
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "setTelephonyProperty: property too long phoneId="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " propVal="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 805
    return-void

    .line 808
    :cond_f3
    invoke-static {p2, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 809
    return-void
.end method

.method private blacklist updatePHBStatus(IZ)V
    .registers 7
    .param p1, "status"    # I
    .param p2, "isSimLocked"    # Z

    .line 1527
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[PHBStatus] status : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | isSimLocked : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " | mPhbReady : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1529
    const/4 v0, 0x0

    .line 1531
    .local v0, "simLockedState":Z
    const-string v1, "ro.vendor.mtk_ril_mode"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "c6m_1rild"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 1532
    const/4 v0, 0x0

    goto :goto_3e

    .line 1534
    :cond_3d
    move v0, p2

    .line 1537
    :goto_3e
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_56

    .line 1538
    if-nez v0, :cond_50

    .line 1539
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    if-nez v3, :cond_68

    .line 1540
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    .line 1541
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    invoke-direct {p0, v2, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->broadcastPhbStateChangedIntent(ZZ)V

    goto :goto_68

    .line 1544
    :cond_50
    const-string v1, "phb ready but sim is not ready."

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    goto :goto_68

    .line 1546
    :cond_56
    if-nez p1, :cond_68

    .line 1547
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    if-ne v3, v2, :cond_68

    .line 1548
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/AdnRecordCache;->reset()V

    .line 1549
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    .line 1550
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    invoke-direct {p0, v2, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->broadcastPhbStateChangedIntent(ZZ)V

    .line 1553
    :cond_68
    :goto_68
    return-void
.end method


# virtual methods
.method protected blacklist checkCdma3gCard()Z
    .registers 4

    .line 740
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-static {v0}, Lcom/mediatek/internal/telephony/uicc/MtkIccUtilsEx;->checkCdma3gCard(I)I

    move-result v0

    if-gtz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 741
    .local v0, "result":Z
    :goto_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkCdma3gCard result: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 743
    return v0
.end method

.method public blacklist checkEfCfis()Z
    .registers 6

    .line 310
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mEfCfis:[B

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mEfCfis:[B

    array-length v0, v0

    const/16 v3, 0x10

    if-ne v0, v3, :cond_f

    move v0, v1

    goto :goto_10

    :cond_f
    move v0, v2

    .line 311
    .local v0, "isValid":Z
    :goto_10
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mEfCfis is null? = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mEfCfis:[B

    if-nez v4, :cond_20

    goto :goto_21

    :cond_20
    move v1, v2

    :goto_21
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 312
    return v0
.end method

.method public blacklist continueHandleRefresh(I)Z
    .registers 3
    .param p1, "refreshResult"    # I

    .line 1672
    const/4 v0, 0x4

    if-eq p1, v0, :cond_5

    const/4 v0, 0x1

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    return v0
.end method

.method public blacklist dispose()V
    .registers 4

    .line 265
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Disposing MtkSIMRecords this="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 267
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isDispose:Z

    .line 268
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForCallForwardingInfo(Landroid/os/Handler;)V

    .line 269
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v1, p0}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForRadioStateChanged(Landroid/os/Handler;)V

    .line 272
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSimReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 273
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mIccId:Ljava/lang/String;

    .line 274
    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    .line 276
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForPhbReady(Landroid/os/Handler;)V

    .line 277
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReceiver:Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$PhbBroadCastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 278
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbWaitSub:Z

    .line 282
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    if-eq v2, v0, :cond_4a

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPendingPhbNotify:Z

    if-ne v2, v0, :cond_77

    .line 283
    :cond_4a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MtkSIMRecords Disposing  set PHB unready mPendingPhbNotify="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPendingPhbNotify:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", mPhbReady="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 285
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    .line 286
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPendingPhbNotify:Z

    .line 287
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    invoke-direct {p0, v0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->broadcastPhbStateChangedIntent(ZZ)V

    .line 291
    :cond_77
    iput v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCallForwardingStatus:I

    .line 292
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$1;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$1;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 297
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 300
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForRsuSimLockChanged(Landroid/os/Handler;)V

    .line 302
    invoke-super {p0}, Lcom/android/internal/telephony/uicc/SIMRecords;->dispose()V

    .line 303
    return-void
.end method

.method public blacklist get5GEonsIfExist(Ljava/lang/String;IZ)Ljava/lang/String;
    .registers 12
    .param p1, "plmn"    # Ljava/lang/String;
    .param p2, "nLac"    # I
    .param p3, "bLongNameRequired"    # Z

    .line 1146
    const/16 v0, 0x2a

    .line 1147
    .local v0, "mask":C
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1148
    .local v1, "lac_sb":Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_28

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_1a

    goto :goto_28

    .line 1151
    :cond_1a
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    div-int/2addr v5, v4

    if-ge v2, v5, :cond_2c

    .line 1152
    invoke-virtual {v1, v2, v0}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 1151
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    .line 1149
    .end local v2    # "i":I
    :cond_28
    :goto_28
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 1155
    :cond_2c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EONS get5GEonsIfExist: plmn is "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " nLac is "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1156
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " bLongNameRequired: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1155
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1158
    .end local v0    # "mask":C
    .end local v1    # "lac_sb":Ljava/lang/StringBuilder;
    const/4 v0, 0x0

    if-eqz p1, :cond_14b

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    if-eqz v1, :cond_14b

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    array-length v1, v1

    if-nez v1, :cond_68

    goto/16 :goto_14b

    .line 1162
    :cond_68
    const/4 v1, -0x1

    .line 1163
    .local v1, "nPnnIndex":I
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isPlmnEqualsSimNumeric(Ljava/lang/String;)Z

    move-result v2

    .line 1165
    .local v2, "isHPLMN":Z
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->m5gsOperatorList:Ljava/util/ArrayList;

    if-nez v4, :cond_80

    .line 1167
    if-eqz v2, :cond_7a

    .line 1168
    const-string v0, "get5GEonsIfExist: Plmn is HPLMN, return PNN\'s first record"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1169
    const/4 v1, 0x1

    goto :goto_c1

    .line 1172
    :cond_7a
    const-string v3, "get5GEonsIfExist: Plmn is not HPLMN and no m5gsOperatorList, return null"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1174
    return-object v0

    .line 1178
    :cond_80
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_81
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->m5gsOperatorList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_c1

    .line 1179
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->m5gsOperatorList:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;

    .line 1181
    .local v5, "oplRec":Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;
    iget-object v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->plmnNumericPattern:Ljava/lang/String;

    invoke-direct {p0, v6, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isMatchingPlmnForEfOpl(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_be

    iget v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->lacTacStart:I

    if-nez v6, :cond_a4

    iget v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->lacTacEnd:I

    const v7, 0xfffffe

    if-eq v6, v7, :cond_ac

    :cond_a4
    iget v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->lacTacStart:I

    if-gt v6, p2, :cond_be

    iget v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->lacTacEnd:I

    if-lt v6, p2, :cond_be

    .line 1184
    :cond_ac
    const-string v6, "get5GEonsIfExist: find it in EF_5GOPL"

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1185
    iget v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->pnnRecordId:I

    if-nez v6, :cond_bb

    .line 1187
    const-string v3, "get5GEonsIfExist: oplRec.nPnnIndex is 0, from other sources"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1189
    return-object v0

    .line 1191
    :cond_bb
    iget v1, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->pnnRecordId:I

    .line 1192
    goto :goto_c1

    .line 1178
    .end local v5    # "oplRec":Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;
    :cond_be
    add-int/lit8 v4, v4, 0x1

    goto :goto_81

    .line 1197
    .end local v4    # "i":I
    :cond_c1
    :goto_c1
    const/4 v0, -0x1

    if-ne v1, v0, :cond_d5

    if-eqz v2, :cond_d5

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->m5gsOperatorList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne v0, v3, :cond_d5

    .line 1199
    const-string v0, "get5GEonsIfExist: not find it in EF_5GOPL, but Plmn is HPLMN, return PNN\'s first record"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1202
    const/4 v1, 0x1

    goto :goto_f4

    .line 1204
    :cond_d5
    if-le v1, v3, :cond_e5

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    array-length v0, v0

    if-le v1, v0, :cond_e5

    if-eqz v2, :cond_e5

    .line 1206
    const-string v0, "get5GEonsIfExist: find it in EF_5GOPL, but index in EF_5GOPL > EF_PNN list length & Plmn is HPLMN, return PNN\'s first record"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1209
    const/4 v1, 0x1

    goto :goto_f4

    .line 1211
    :cond_e5
    if-le v1, v3, :cond_f4

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    array-length v0, v0

    if-le v1, v0, :cond_f4

    if-nez v2, :cond_f4

    .line 1213
    const-string v0, "get5GEonsIfExist: find it in EF_5GOPL, but index in EF_5GOPL > EF_PNN list length & Plmn is not HPLMN, return PNN\'s first record"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1216
    const/4 v1, -0x1

    .line 1219
    :cond_f4
    :goto_f4
    const/4 v0, 0x0

    .line 1220
    .local v0, "sEons":Ljava/lang/String;
    if-lt v1, v3, :cond_134

    .line 1221
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    add-int/lit8 v4, v1, -0x1

    aget-object v3, v3, v4

    .line 1222
    .local v3, "opName":Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;
    if-eqz p3, :cond_119

    .line 1223
    iget-object v4, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->fullName:Ljava/lang/String;

    if-eqz v4, :cond_10c

    .line 1224
    new-instance v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->fullName:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v0, v4

    goto :goto_134

    .line 1225
    :cond_10c
    iget-object v4, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->shortName:Ljava/lang/String;

    if-eqz v4, :cond_134

    .line 1226
    new-instance v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->shortName:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v0, v4

    goto :goto_134

    .line 1228
    :cond_119
    if-nez p3, :cond_134

    .line 1229
    iget-object v4, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->shortName:Ljava/lang/String;

    if-eqz v4, :cond_128

    .line 1230
    new-instance v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->shortName:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v0, v4

    goto :goto_134

    .line 1231
    :cond_128
    iget-object v4, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->fullName:Ljava/lang/String;

    if-eqz v4, :cond_134

    .line 1232
    new-instance v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->fullName:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v0, v4

    .line 1236
    .end local v3    # "opName":Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;
    :cond_134
    :goto_134
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get5GEonsIfExist: sEons is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLogi(Ljava/lang/String;)V

    .line 1237
    return-object v0

    .line 1159
    .end local v0    # "sEons":Ljava/lang/String;
    .end local v1    # "nPnnIndex":I
    .end local v2    # "isHPLMN":Z
    :cond_14b
    :goto_14b
    return-object v0
.end method

.method public blacklist getEonsIfExist(Ljava/lang/String;IZ)Ljava/lang/String;
    .registers 12
    .param p1, "plmn"    # Ljava/lang/String;
    .param p2, "nLac"    # I
    .param p3, "bLongNameRequired"    # Z

    .line 1243
    const/16 v0, 0x2a

    .line 1244
    .local v0, "mask":C
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1245
    .local v1, "lac_sb":Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_28

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_1a

    goto :goto_28

    .line 1248
    :cond_1a
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    div-int/2addr v5, v4

    if-ge v2, v5, :cond_2c

    .line 1249
    invoke-virtual {v1, v2, v0}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 1248
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    .line 1246
    .end local v2    # "i":I
    :cond_28
    :goto_28
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 1252
    :cond_2c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EONS getEonsIfExist: plmn is "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " nLac is "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1253
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " bLongNameRequired: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1252
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1255
    .end local v0    # "mask":C
    .end local v1    # "lac_sb":Ljava/lang/StringBuilder;
    const/4 v0, 0x0

    if-eqz p1, :cond_141

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    if-eqz v1, :cond_141

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    array-length v1, v1

    if-nez v1, :cond_68

    goto/16 :goto_141

    .line 1259
    :cond_68
    const/4 v1, -0x1

    .line 1260
    .local v1, "nPnnIndex":I
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isPlmnEqualsSimNumeric(Ljava/lang/String;)Z

    move-result v2

    .line 1262
    .local v2, "isHPLMN":Z
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOpl:[Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;

    if-nez v4, :cond_80

    .line 1264
    if-eqz v2, :cond_7a

    .line 1265
    const-string v0, "getEonsIfExist: Plmn is HPLMN, return PNN\'s first record"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1266
    const/4 v1, 0x1

    goto :goto_ba

    .line 1269
    :cond_7a
    const-string v3, "getEonsIfExist: Plmn is not HPLMN and no mOpl, return null"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1271
    return-object v0

    .line 1275
    :cond_80
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_81
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOpl:[Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;

    array-length v5, v5

    if-ge v4, v5, :cond_ba

    .line 1276
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOpl:[Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;

    aget-object v5, v5, v4

    .line 1281
    .local v5, "oplRec":Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;
    iget-object v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->plmnNumericPattern:Ljava/lang/String;

    invoke-direct {p0, v6, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isMatchingPlmnForEfOpl(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b7

    iget v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->lacTacStart:I

    if-nez v6, :cond_9d

    iget v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->lacTacEnd:I

    const v7, 0xfffe

    if-eq v6, v7, :cond_a5

    :cond_9d
    iget v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->lacTacStart:I

    if-gt v6, p2, :cond_b7

    iget v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->lacTacEnd:I

    if-lt v6, p2, :cond_b7

    .line 1284
    :cond_a5
    const-string v6, "getEonsIfExist: find it in EF_OPL"

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1285
    iget v6, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->pnnRecordId:I

    if-nez v6, :cond_b4

    .line 1287
    const-string v3, "getEonsIfExist: oplRec.nPnnIndex is 0, from other sources"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1289
    return-object v0

    .line 1291
    :cond_b4
    iget v1, v5, Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;->pnnRecordId:I

    .line 1292
    goto :goto_ba

    .line 1275
    .end local v5    # "oplRec":Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;
    :cond_b7
    add-int/lit8 v4, v4, 0x1

    goto :goto_81

    .line 1298
    .end local v4    # "i":I
    :cond_ba
    :goto_ba
    const/4 v0, -0x1

    if-ne v1, v0, :cond_cb

    if-eqz v2, :cond_cb

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOpl:[Lcom/android/internal/telephony/uicc/IccRecords$OperatorPlmnInfo;

    array-length v0, v0

    if-ne v0, v3, :cond_cb

    .line 1300
    const-string v0, "getEonsIfExist: not find it in EF_OPL, but Plmn is HPLMN, return PNN\'s first record"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1303
    const/4 v1, 0x1

    goto :goto_ea

    .line 1305
    :cond_cb
    if-le v1, v3, :cond_db

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    array-length v0, v0

    if-le v1, v0, :cond_db

    if-eqz v2, :cond_db

    .line 1307
    const-string v0, "getEonsIfExist: find it in EF_OPL, but index in EF_OPL > EF_PNN list length & Plmn is HPLMN, return PNN\'s first record"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1310
    const/4 v1, 0x1

    goto :goto_ea

    .line 1312
    :cond_db
    if-le v1, v3, :cond_ea

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    array-length v0, v0

    if-le v1, v0, :cond_ea

    if-nez v2, :cond_ea

    .line 1314
    const-string v0, "getEonsIfExist: find it in EF_OPL, but index in EF_OPL > EF_PNN list length & Plmn is not HPLMN, return PNN\'s first record"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1317
    const/4 v1, -0x1

    .line 1320
    :cond_ea
    :goto_ea
    const/4 v0, 0x0

    .line 1321
    .local v0, "sEons":Ljava/lang/String;
    if-lt v1, v3, :cond_12a

    .line 1322
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    add-int/lit8 v4, v1, -0x1

    aget-object v3, v3, v4

    .line 1323
    .local v3, "opName":Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;
    if-eqz p3, :cond_10f

    .line 1324
    iget-object v4, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->fullName:Ljava/lang/String;

    if-eqz v4, :cond_102

    .line 1325
    new-instance v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->fullName:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v0, v4

    goto :goto_12a

    .line 1326
    :cond_102
    iget-object v4, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->shortName:Ljava/lang/String;

    if-eqz v4, :cond_12a

    .line 1327
    new-instance v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->shortName:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v0, v4

    goto :goto_12a

    .line 1329
    :cond_10f
    if-nez p3, :cond_12a

    .line 1330
    iget-object v4, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->shortName:Ljava/lang/String;

    if-eqz v4, :cond_11e

    .line 1331
    new-instance v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->shortName:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v0, v4

    goto :goto_12a

    .line 1332
    :cond_11e
    iget-object v4, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->fullName:Ljava/lang/String;

    if-eqz v4, :cond_12a

    .line 1333
    new-instance v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->fullName:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v0, v4

    .line 1337
    .end local v3    # "opName":Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;
    :cond_12a
    :goto_12a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getEonsIfExist: sEons is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLogi(Ljava/lang/String;)V

    .line 1338
    return-object v0

    .line 1256
    .end local v0    # "sEons":Ljava/lang/String;
    .end local v1    # "nPnnIndex":I
    .end local v2    # "isHPLMN":Z
    :cond_141
    :goto_141
    return-object v0
.end method

.method public blacklist getFirstFullNameInEfPnn()Ljava/lang/String;
    .registers 5

    .line 856
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    const/4 v1, 0x0

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    array-length v0, v0

    if-nez v0, :cond_b

    goto :goto_35

    .line 861
    :cond_b
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPnns:[Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    .line 862
    .local v0, "opName":Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getFirstFullNameInEfPnn(): first fullname: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->fullName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 863
    iget-object v2, v0, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->fullName:Ljava/lang/String;

    if-eqz v2, :cond_34

    .line 864
    new-instance v1, Ljava/lang/String;

    iget-object v2, v0, Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;->fullName:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v1

    .line 865
    :cond_34
    return-object v1

    .line 857
    .end local v0    # "opName":Lcom/android/internal/telephony/uicc/IccRecords$PlmnNetworkName;
    :cond_35
    :goto_35
    const-string v0, "getFirstFullNameInEfPnn(): empty"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 858
    return-object v1
.end method

.method public blacklist getMenuTitleFromEf()Ljava/lang/String;
    .registers 2

    .line 1068
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMenuTitleFromEf:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getMncLength()I
    .registers 3

    .line 1346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mncLength = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMncLength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1347
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMncLength:I

    return v0
.end method

.method public blacklist getMvnoMatchType()Ljava/lang/String;
    .registers 9

    .line 878
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getIMSI()Ljava/lang/String;

    move-result-object v0

    .line 879
    .local v0, "IMSI":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getSpNameInEfSpn()Ljava/lang/String;

    move-result-object v1

    .line 880
    .local v1, "SPN":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getFirstFullNameInEfPnn()Ljava/lang/String;

    move-result-object v2

    .line 881
    .local v2, "PNN":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getGid1()Ljava/lang/String;

    move-result-object v3

    .line 882
    .local v3, "GID1":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v4

    .line 884
    .local v4, "MCCMNC":Ljava/lang/String;
    sget-boolean v5, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->USERDEBUG:Z

    const-string v6, ", spn = "

    if-eqz v5, :cond_39

    .line 885
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getMvnoMatchType(): imsi = ***, mccmnc = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    goto :goto_61

    .line 888
    :cond_39
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getMvnoMatchType(): imsi = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ", mccmnc = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 893
    :goto_61
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v5

    invoke-virtual {v5, v4, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByEfSpn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_6e

    .line 894
    const-string v5, "spn"

    return-object v5

    .line 896
    :cond_6e
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v5

    invoke-virtual {v5, v4, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByImsi(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7b

    .line 897
    const-string v5, "imsi"

    return-object v5

    .line 899
    :cond_7b
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v5

    invoke-virtual {v5, v4, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByEfPnn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_88

    .line 900
    const-string v5, "pnn"

    return-object v5

    .line 902
    :cond_88
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v5

    invoke-virtual {v5, v4, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByEfGid1(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_95

    .line 903
    const-string v5, "gid"

    return-object v5

    .line 905
    :cond_95
    const-string v5, ""

    return-object v5
.end method

.method public blacklist getSIMCPHSOns()Ljava/lang/String;
    .registers 2

    .line 336
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->cphsOnsl:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 337
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->cphsOnsl:Ljava/lang/String;

    return-object v0

    .line 339
    :cond_7
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->cphsOnss:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getSIMServiceStatus(Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;)Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;
    .registers 11
    .param p1, "enService"    # Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;

    .line 961
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;->getIndex()I

    move-result v0

    .line 962
    .local v0, "nServiceNum":I
    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->UNKNOWN:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    .line 964
    .local v1, "simServiceStatus":Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getSIMServiceStatus enService is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Service Index is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 968
    if-ltz v0, :cond_da

    sget-object v2, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;->UNSUPPORTED_SERVICE:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;

    .line 969
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccService;->getIndex()I

    move-result v2

    if-ge v0, v2, :cond_da

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mEfSST:[B

    if-eqz v2, :cond_da

    .line 971
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getType()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    move-result-object v2

    sget-object v3, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;->APPTYPE_USIM:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppType;

    const-string v4, " nbit: "

    if-ne v2, v3, :cond_87

    .line 972
    sget-object v2, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->usimServiceNumber:[I

    aget v2, v2, v0

    .line 973
    .local v2, "nUSTIndex":I
    if-gtz v2, :cond_49

    .line 974
    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->NOT_EXIST_IN_USIM:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    goto :goto_86

    .line 976
    :cond_49
    div-int/lit8 v3, v2, 0x8

    .line 977
    .local v3, "nbyte":I
    rem-int/lit8 v5, v2, 0x8

    .line 978
    .local v5, "nbit":I
    if-nez v5, :cond_53

    .line 979
    const/4 v5, 0x7

    .line 980
    add-int/lit8 v3, v3, -0x1

    goto :goto_55

    .line 982
    :cond_53
    add-int/lit8 v5, v5, -0x1

    .line 984
    :goto_55
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getSIMServiceStatus USIM nbyte: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 986
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mEfSST:[B

    array-length v4, v4

    if-le v4, v3, :cond_84

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mEfSST:[B

    aget-byte v4, v4, v3

    const/4 v6, 0x1

    shl-int/2addr v6, v5

    and-int/2addr v4, v6

    if-lez v4, :cond_84

    .line 987
    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->ACTIVATED:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    goto :goto_86

    .line 989
    :cond_84
    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->INACTIVATED:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    .line 992
    .end local v2    # "nUSTIndex":I
    .end local v3    # "nbyte":I
    .end local v5    # "nbit":I
    :goto_86
    goto :goto_da

    .line 993
    :cond_87
    sget-object v2, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->simServiceNumber:[I

    aget v2, v2, v0

    .line 994
    .local v2, "nSSTIndex":I
    if-gtz v2, :cond_90

    .line 995
    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->NOT_EXIST_IN_SIM:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    goto :goto_da

    .line 997
    :cond_90
    div-int/lit8 v3, v2, 0x4

    .line 998
    .restart local v3    # "nbyte":I
    rem-int/lit8 v5, v2, 0x4

    .line 999
    .restart local v5    # "nbit":I
    if-nez v5, :cond_9a

    .line 1000
    const/4 v5, 0x3

    .line 1001
    add-int/lit8 v3, v3, -0x1

    goto :goto_9c

    .line 1003
    :cond_9a
    add-int/lit8 v5, v5, -0x1

    .line 1006
    :goto_9c
    mul-int/lit8 v6, v5, 0x2

    const/4 v7, 0x2

    shl-int v6, v7, v6

    .line 1007
    .local v6, "nMask":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getSIMServiceStatus SIM nbyte: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " nMask: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1009
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mEfSST:[B

    array-length v4, v4

    if-le v4, v3, :cond_d8

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mEfSST:[B

    aget-byte v4, v4, v3

    and-int/2addr v4, v6

    if-ne v4, v6, :cond_d8

    .line 1010
    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->ACTIVATED:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    goto :goto_da

    .line 1012
    :cond_d8
    sget-object v1, Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;->INACTIVATED:Lcom/mediatek/internal/telephony/uicc/IccServiceInfo$IccServiceStatus;

    .line 1018
    .end local v2    # "nSSTIndex":I
    .end local v3    # "nbyte":I
    .end local v5    # "nbit":I
    .end local v6    # "nMask":I
    :cond_da
    :goto_da
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getSIMServiceStatus simServiceStatus: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1019
    return-object v1
.end method

.method public blacklist getSpNameInEfSpn()Ljava/lang/String;
    .registers 3

    .line 832
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSpNameInEfSpn(): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpNameInEfSpn:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 833
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpNameInEfSpn:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getVoiceMailNumber()Ljava/lang/String;
    .registers 4

    .line 318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getVoiceMailNumber "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mVoiceMailNum:Ljava/lang/String;

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkIccUtilsEx;->getPrintableString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 319
    invoke-super {p0}, Lcom/android/internal/telephony/uicc/SIMRecords;->getVoiceMailNumber()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist handleFileUpdate(I)V
    .registers 5
    .param p1, "efid"    # I

    .line 615
    const/4 v0, 0x0

    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_62

    .line 642
    const-string v2, "handleFileUpdate default"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 643
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    check-cast v2, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/phb/MtkAdnRecordCache;->getUsimPhoneBookManager()Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;

    move-result-object v2

    .line 644
    invoke-virtual {v2, p1}, Lcom/mediatek/internal/telephony/phb/MtkUsimPhoneBookManager;->isUsimPhbEfAndNeedReset(I)Z

    move-result v2

    if-ne v2, v1, :cond_58

    .line 645
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mIsPhbEfResetDone:Z

    if-nez v2, :cond_58

    .line 646
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mIsPhbEfResetDone:Z

    .line 647
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/AdnRecordCache;->reset()V

    .line 648
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->setPhbReady(Z)V

    goto :goto_58

    .line 633
    :sswitch_27
    const-string v0, "SIM Refresh called for EF_CFIS"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 634
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->loadCfIfFile()V

    .line 635
    goto :goto_60

    .line 617
    :sswitch_30
    const-string v2, "SIM Refresh called for EF_FDN"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 618
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->queryFdn()V

    goto :goto_44

    .line 637
    :sswitch_3b
    const-string v0, "SIM Refresh called for EF_CFF_CPHS"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 638
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->loadCffFile()V

    .line 639
    goto :goto_60

    .line 624
    :goto_44
    :sswitch_44
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mIsPhbEfResetDone:Z

    if-nez v2, :cond_60

    .line 625
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mIsPhbEfResetDone:Z

    .line 626
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mAdnCache:Lcom/android/internal/telephony/uicc/AdnRecordCache;

    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/AdnRecordCache;->reset()V

    .line 627
    const-string v1, "handleFileUpdate ADN like"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 628
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->setPhbReady(Z)V

    goto :goto_60

    .line 652
    :cond_58
    :goto_58
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 653
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->fetchSimRecords()V

    .line 656
    :cond_60
    :goto_60
    return-void

    nop

    :sswitch_data_62
    .sparse-switch
        0x4f30 -> :sswitch_44
        0x6f13 -> :sswitch_3b
        0x6f3a -> :sswitch_44
        0x6f3b -> :sswitch_30
        0x6f49 -> :sswitch_44
        0x6fcb -> :sswitch_27
    .end sparse-switch
.end method

.method protected blacklist handleMBIEvent()V
    .registers 6

    .line 1639
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isCphsMailboxEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_21

    .line 1640
    const-string v0, "EVENT_GET_MBI_DONE, to load EF_MAILBOX_CPHS"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1641
    new-instance v0, Lcom/android/internal/telephony/uicc/AdnRecordLoader;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-direct {v0, v2}, Lcom/android/internal/telephony/uicc/AdnRecordLoader;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;)V

    .line 1643
    const/16 v2, 0xb

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 1641
    const/16 v3, 0x6f17

    const/16 v4, 0x6f4a

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/android/internal/telephony/uicc/AdnRecordLoader;->loadFromEF(IIILandroid/os/Message;)V

    goto :goto_2b

    .line 1645
    :cond_21
    const-string v0, "EVENT_GET_MBI_DONE, do nothing"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1646
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsToLoad:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsToLoad:I

    .line 1648
    :goto_2b
    return-void
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 11
    .param p1, "msg"    # Landroid/os/Message;

    .line 350
    const/4 v0, 0x0

    .line 352
    .local v0, "isRecordLoadResponse":Z
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mDestroyed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->shallIgnoreMessage(Landroid/os/Message;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 353
    return-void

    .line 355
    :cond_10
    :try_start_10
    iget v1, p1, Landroid/os/Message;->what:I
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_12} :catch_3f4
    .catchall {:try_start_10 .. :try_end_12} :catchall_3f2

    const-string v2, ""

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    sparse-switch v1, :sswitch_data_404

    .line 601
    :try_start_1b
    invoke-super {p0, p1}, Lcom/android/internal/telephony/uicc/SIMRecords;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_3ec

    .line 399
    :sswitch_20
    const/4 v0, 0x0

    .line 400
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 402
    .local v1, "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_2b

    .line 403
    goto/16 :goto_3ec

    .line 406
    :cond_2b
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->parseEFopl5g(Ljava/util/ArrayList;)V

    .line 407
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsEventsRegistrants:Lcom/android/internal/telephony/RegistrantList;

    const/16 v3, 0x67

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 408
    goto/16 :goto_3ec

    .line 567
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_3f
    const-string v1, "[RSU-SIMLOCK] handleMessage (EVENT_RSU_SIM_LOCK_CHANGED)"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 569
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 571
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    if-eqz v1, :cond_3ec

    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_3ec

    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_3ec

    .line 572
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    .line 575
    .local v2, "simMelockEvent":[I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[RSU-SIMLOCK] sim melock event = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v5, v2, v6

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 578
    new-instance v3, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener;

    invoke-direct {v3, p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener-IA;)V

    .line 580
    .local v3, "listener":Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener;
    aget v4, v2, v6

    if-nez v4, :cond_a6

    .line 581
    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "Unlock Phone"

    .line 582
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const-string v5, "Please restart the phone now since unlock setting has changed."

    .line 583
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const-string v5, "OK"

    .line 586
    invoke-virtual {v4, v5, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 587
    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 589
    .local v4, "alertDialog":Landroid/app/AlertDialog;
    invoke-virtual {v4, v6}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 590
    invoke-virtual {v4, v6}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 592
    invoke-virtual {v4}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    const/16 v6, 0x7d3

    invoke-virtual {v5, v6}, Landroid/view/Window;->setType(I)V

    .line 594
    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    .line 596
    .end local v2    # "simMelockEvent":[I
    .end local v3    # "listener":Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords$RebootClickListener;
    .end local v4    # "alertDialog":Landroid/app/AlertDialog;
    :cond_a6
    goto/16 :goto_3ec

    .line 538
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_a8
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 540
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    if-eqz v1, :cond_3ec

    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_3ec

    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_3ec

    .line 542
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    .line 543
    .local v2, "phbReadyState":[I
    iget v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-static {v4}, Landroid/telephony/TelephonyManager;->getSimStateForSlotIndex(I)I

    move-result v4

    .line 544
    .local v4, "curSimState":I
    const/4 v7, 0x0

    .line 547
    .local v7, "isSimLocked":Z
    const/4 v8, 0x4

    if-eq v4, v8, :cond_c8

    if-ne v4, v3, :cond_c7

    goto :goto_c8

    :cond_c7
    move v5, v6

    :cond_c8
    :goto_c8
    move v3, v5

    .line 551
    .end local v7    # "isSimLocked":Z
    .local v3, "isSimLocked":Z
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "phbReadyState="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v7, v2, v6

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ",curSimState = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ", isSimLocked = "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 553
    aget v5, v2, v6

    invoke-direct {p0, v5, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->updatePHBStatus(IZ)V

    .line 554
    .end local v2    # "phbReadyState":[I
    .end local v3    # "isSimLocked":Z
    .end local v4    # "curSimState":I
    goto/16 :goto_3ec

    .line 559
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_fc
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isPhbReady()Z

    move-result v1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    .line 560
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[EVENT_DELAYED_SEND_PHB_CHANGE] isReady : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 561
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    invoke-direct {p0, v1, v6}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->broadcastPhbStateChangedIntent(ZZ)V

    .line 562
    goto/16 :goto_3ec

    .line 485
    :sswitch_121
    const-string v1, "handleMessage (EVENT_IMSI_REFRESH_QUERY_DONE)"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 487
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 488
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_148

    .line 489
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Exception querying IMSI, Exception:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLoge(Ljava/lang/String;)V

    .line 490
    goto/16 :goto_3ec

    .line 494
    :cond_148
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    .line 495
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    iget-object v3, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_163

    .line 496
    const-string v2, "Invalid IMSI padding digits received."

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLoge(Ljava/lang/String;)V

    .line 499
    :cond_163
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_16d

    .line 500
    iput-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    .line 503
    :cond_16d
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    if-eqz v2, :cond_182

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    const-string v3, "[0-9]+"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_182

    .line 504
    const-string v2, "Invalid non-numeric IMSI digits received."

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLoge(Ljava/lang/String;)V

    .line 505
    iput-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    .line 511
    :cond_182
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    const/4 v3, 0x6

    if-eqz v2, :cond_1b3

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v2, v3, :cond_199

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v7, 0xf

    if-le v2, v7, :cond_1b3

    .line 512
    :cond_199
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "invalid IMSI "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v7, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLoge(Ljava/lang/String;)V

    .line 513
    iput-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    .line 516
    :cond_1b3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IMSI: mMncLength="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMncLength:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 518
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    if-eqz v2, :cond_1f3

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v2, v3, :cond_1f3

    .line 519
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IMSI: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    invoke-virtual {v4, v6, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 523
    :cond_1f3
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->updateOperatorPlmn()V

    .line 525
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSimImsi:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_20e

    .line 526
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsi:Ljava/lang/String;

    iput-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSimImsi:Ljava/lang/String;

    .line 527
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mImsiReadyRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    .line 528
    const-string v2, "SimRecords: mImsiReadyRegistrants.notifyRegistrants"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 531
    :cond_20e
    iget v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsToLoad:I

    if-nez v2, :cond_3ec

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsRequested:Z

    if-ne v2, v5, :cond_3ec

    .line 532
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->onAllRecordsLoaded()V

    goto/16 :goto_3ec

    .line 476
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_21b
    sget-boolean v1, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->USERDEBUG:Z

    if-eqz v1, :cond_225

    .line 477
    const-string v1, "handleMessage (EVENT_IMSI_REFRESH_QUERY)"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    goto :goto_23f

    .line 479
    :cond_225
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage (EVENT_IMSI_REFRESH_QUERY) mImsi= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getIMSI()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 481
    :goto_23f
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v2}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getAid()Ljava/lang/String;

    move-result-object v2

    .line 482
    const/16 v3, 0x3ff

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    .line 481
    invoke-interface {v1, v2, v3}, Lcom/android/internal/telephony/CommandsInterface;->getIMSIForApp(Ljava/lang/String;Landroid/os/Message;)V

    .line 483
    goto/16 :goto_3ec

    .line 466
    :sswitch_252
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 468
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    if-eqz v1, :cond_3ec

    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_3ec

    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v2, :cond_3ec

    .line 470
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [I

    .line 471
    .local v2, "cfuResult":[I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handle EVENT_CFU_IND: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, v2, v6

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 472
    .end local v2    # "cfuResult":[I
    goto/16 :goto_3ec

    .line 424
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_27e
    const-string v1, "handleMessage (EVENT_GET_SHORT_CPHSONS_DONE)"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 425
    const/4 v0, 0x0

    .line 427
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 428
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    if-eqz v1, :cond_3ec

    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_3ec

    .line 429
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [B

    .line 430
    .local v2, "data":[B
    array-length v3, v2

    invoke-static {v2, v6, v3}, Lcom/android/internal/telephony/uicc/IccUtils;->adnStringFieldToString([BII)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->cphsOnss:Ljava/lang/String;

    .line 433
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Load EF_SPN_SHORT_CPHS: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->cphsOnss:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    goto/16 :goto_3ec

    .line 411
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "data":[B
    :sswitch_2b3
    const-string v1, "handleMessage (EVENT_GET_CPHSONS_DONE)"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 412
    const/4 v0, 0x0

    .line 414
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 415
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    if-eqz v1, :cond_3ec

    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_3ec

    .line 416
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [B

    .line 417
    .restart local v2    # "data":[B
    array-length v3, v2

    invoke-static {v2, v6, v3}, Lcom/android/internal/telephony/uicc/IccUtils;->adnStringFieldToString([BII)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->cphsOnsl:Ljava/lang/String;

    .line 419
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Load EF_SPN_CPHS: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->cphsOnsl:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    goto/16 :goto_3ec

    .line 438
    .end local v1    # "ar":Landroid/os/AsyncResult;
    .end local v2    # "data":[B
    :sswitch_2e8
    const-string v1, "[sume receive response message"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 439
    const/4 v0, 0x1

    .line 441
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 442
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    if-eqz v1, :cond_349

    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_349

    .line 443
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, [B

    .line 444
    .restart local v2    # "data":[B
    if-eqz v2, :cond_3ec

    array-length v4, v2

    if-lt v4, v3, :cond_3ec

    .line 445
    aget-byte v4, v2, v6

    and-int/lit16 v4, v4, 0xff

    .line 446
    .local v4, "tag":I
    aget-byte v5, v2, v5

    and-int/lit16 v5, v5, 0xff

    .line 447
    .local v5, "len":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[sume tag = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", len = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 448
    invoke-static {v2, v3, v5}, Lcom/android/internal/telephony/uicc/IccUtils;->adnStringFieldToString([BII)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMenuTitleFromEf:Ljava/lang/String;

    .line 449
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[sume menu title is "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMenuTitleFromEf:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 450
    .end local v4    # "tag":I
    .end local v5    # "len":I
    goto/16 :goto_3ec

    .line 452
    .end local v2    # "data":[B
    :cond_349
    const-string v2, "[sume null AsyncResult or exception."

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 454
    iput-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMenuTitleFromEf:Ljava/lang/String;

    .line 457
    goto/16 :goto_3ec

    .line 459
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :sswitch_352
    iput-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMsisdn:Ljava/lang/String;

    .line 461
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsEventsRegistrants:Lcom/android/internal/telephony/RegistrantList;

    const/16 v2, 0x64

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 462
    goto/16 :goto_3ec

    .line 357
    :sswitch_361
    const/4 v0, 0x1

    .line 358
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 360
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    sget-object v7, Lcom/android/internal/telephony/uicc/SIMRecords$GetSpnFsmState;->IDLE:Lcom/android/internal/telephony/uicc/SIMRecords$GetSpnFsmState;

    iput-object v7, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpnState:Lcom/android/internal/telephony/uicc/SIMRecords$GetSpnFsmState;

    .line 361
    if-eqz v1, :cond_3e4

    iget-object v7, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v7, :cond_3e4

    .line 362
    iget-object v7, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v7, [B

    .line 363
    .local v7, "data":[B
    aget-byte v8, v7, v6

    and-int/lit16 v8, v8, 0xff

    .line 364
    .local v8, "displayCondition":I
    iput v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCarrierNameDisplayCondition:I

    .line 366
    and-int/lit8 v6, v8, 0x1

    if-ne v6, v5, :cond_383

    .line 367
    iget v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCarrierNameDisplayCondition:I

    or-int/2addr v6, v5

    iput v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCarrierNameDisplayCondition:I

    .line 371
    :cond_383
    and-int/lit8 v6, v8, 0x2

    if-nez v6, :cond_38c

    .line 372
    iget v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCarrierNameDisplayCondition:I

    or-int/2addr v3, v6

    iput v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCarrierNameDisplayCondition:I

    .line 376
    :cond_38c
    array-length v3, v7

    sub-int/2addr v3, v5

    invoke-static {v7, v5, v3}, Lcom/android/internal/telephony/uicc/IccUtils;->adnStringFieldToString([BII)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->setServiceProviderName(Ljava/lang/String;)V

    .line 378
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getServiceProviderName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpNameInEfSpn:Ljava/lang/String;

    .line 379
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpNameInEfSpn:Ljava/lang/String;

    if-eqz v3, :cond_3ae

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpNameInEfSpn:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3ae

    .line 381
    const-string v2, "set mSpNameInEfSpn to null as parsing result is empty"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 383
    iput-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpNameInEfSpn:Ljava/lang/String;

    .line 386
    :cond_3ae
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Load EF_SPN: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getServiceProviderName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " carrierNameDisplayCondition: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCarrierNameDisplayCondition:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLogi(Ljava/lang/String;)V

    .line 388
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v3}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v3

    .line 389
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getServiceProviderName()Ljava/lang/String;

    move-result-object v4

    .line 388
    invoke-virtual {v2, v3, v4}, Landroid/telephony/TelephonyManager;->setSimOperatorNameForPhone(ILjava/lang/String;)V

    .line 390
    .end local v8    # "displayCondition":I
    goto :goto_3ec

    .line 391
    .end local v7    # "data":[B
    :cond_3e4
    const-string v2, "Read EF_SPN fail!"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLoge(Ljava/lang/String;)V

    .line 394
    iput v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCarrierNameDisplayCondition:I
    :try_end_3eb
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_3eb} :catch_3f4
    .catchall {:try_start_1b .. :try_end_3eb} :catchall_3f2

    .line 396
    nop

    .line 608
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :cond_3ec
    :goto_3ec
    if-eqz v0, :cond_3fd

    .line 609
    :goto_3ee
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->onRecordLoaded()V

    goto :goto_3fd

    .line 608
    :catchall_3f2
    move-exception v1

    goto :goto_3fe

    .line 603
    :catch_3f4
    move-exception v1

    .line 605
    .local v1, "exc":Ljava/lang/RuntimeException;
    :try_start_3f5
    const-string v2, "Exception parsing SIM record"

    invoke-direct {p0, v2, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLogw(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3fa
    .catchall {:try_start_3f5 .. :try_end_3fa} :catchall_3f2

    .line 608
    .end local v1    # "exc":Ljava/lang/RuntimeException;
    if-eqz v0, :cond_3fd

    .line 609
    goto :goto_3ee

    .line 612
    :cond_3fd
    :goto_3fd
    return-void

    .line 608
    :goto_3fe
    if-eqz v0, :cond_403

    .line 609
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->onRecordLoaded()V

    .line 611
    :cond_403
    throw v1

    :sswitch_data_404
    .sparse-switch
        0xc -> :sswitch_361
        0x3e9 -> :sswitch_352
        0x3ed -> :sswitch_2e8
        0x3f1 -> :sswitch_2b3
        0x3f2 -> :sswitch_27e
        0x3fd -> :sswitch_252
        0x3fe -> :sswitch_21b
        0x3ff -> :sswitch_121
        0x402 -> :sswitch_fc
        0x403 -> :sswitch_a8
        0x405 -> :sswitch_3f
        0x406 -> :sswitch_20
    .end sparse-switch
.end method

.method public blacklist handleRefreshExt(Lcom/android/internal/telephony/uicc/IccRefreshResponse;)V
    .registers 6
    .param p1, "refreshResponse"    # Lcom/android/internal/telephony/uicc/IccRefreshResponse;

    .line 1680
    const-string v0, "handleRefreshExt"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1681
    iget v0, p1, Lcom/android/internal/telephony/uicc/IccRefreshResponse;->refreshResult:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    packed-switch v0, :pswitch_data_94

    :pswitch_c
    goto/16 :goto_92

    .line 1725
    :pswitch_e
    const-string v0, "handleSimRefresh with REFRESH_SESSION_RESET"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1728
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->handleFileUpdate(I)V

    .line 1729
    goto/16 :goto_92

    .line 1712
    :pswitch_18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleRefresh with REFRESH_INIT_FILE_UPDATED, EFID = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p1, Lcom/android/internal/telephony/uicc/IccRefreshResponse;->efId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1715
    iget v0, p1, Lcom/android/internal/telephony/uicc/IccRefreshResponse;->efId:I

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->handleFileUpdate(I)V

    .line 1716
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->setPhbResetStatus(Z)V

    .line 1718
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getState()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;->APPSTATE_READY:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    if-ne v0, v1, :cond_92

    .line 1720
    const/16 v0, 0x101

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->sendMessage(Landroid/os/Message;)Z

    goto :goto_92

    .line 1705
    :pswitch_4c
    const-string v0, "handleRefresh with REFRESH_INIT_FULL_FILE_UPDATED"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1707
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->setPhbReady(Z)V

    .line 1708
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->handleFileUpdate(I)V

    .line 1709
    goto :goto_92

    .line 1690
    :pswitch_58
    const-string v0, "handleRefresh with SIM_REFRESH_RESET"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1691
    const-string v0, "ro.vendor.sim_refresh_reset_by_modem"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "1"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7d

    .line 1692
    const-string v0, "sim_refresh_reset_by_modem false"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1693
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    if-eqz v0, :cond_82

    .line 1694
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->restartRILD(Landroid/os/Message;)V

    goto :goto_82

    .line 1697
    :cond_7d
    const-string v0, "Sim reset by modem!"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1699
    :cond_82
    :goto_82
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->setPhbReady(Z)V

    .line 1700
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->handleFileUpdate(I)V

    .line 1701
    goto :goto_92

    .line 1683
    :pswitch_89
    const-string v0, "handleRefresh with SIM_REFRESH_INIT"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1686
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->handleFileUpdate(I)V

    .line 1687
    nop

    .line 1733
    :cond_92
    :goto_92
    return-void

    nop

    :pswitch_data_94
    .packed-switch 0x1
        :pswitch_89
        :pswitch_58
        :pswitch_c
        :pswitch_4c
        :pswitch_18
        :pswitch_e
    .end packed-switch
.end method

.method public blacklist isMncLengthInValid(I)Z
    .registers 3
    .param p1, "mncLength"    # I

    .line 1736
    const/4 v0, -0x1

    if-ne p1, v0, :cond_5

    const/4 v0, 0x1

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    return v0
.end method

.method public blacklist isOperatorMvnoForEfPnn()Ljava/lang/String;
    .registers 5

    .line 869
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    .line 870
    .local v0, "MCCMNC":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getFirstFullNameInEfPnn()Ljava/lang/String;

    move-result-object v1

    .line 871
    .local v1, "PNN":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isOperatorMvnoForEfPnn(): mccmnc = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", pnn = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 872
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByEfPnn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_33

    .line 873
    return-object v1

    .line 874
    :cond_33
    const/4 v2, 0x0

    return-object v2
.end method

.method public blacklist isOperatorMvnoForImsi()Ljava/lang/String;
    .registers 7

    .line 837
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v0

    .line 838
    .local v0, "spnOverride":Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v1

    .line 839
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getIMSI()Ljava/lang/String;

    move-result-object v2

    .line 838
    invoke-virtual {v0, v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->isOperatorMvnoForImsi(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 840
    .local v1, "imsiPattern":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v2

    .line 842
    .local v2, "mccmnc":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isOperatorMvnoForImsi(), imsiPattern: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mccmnc: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 845
    if-eqz v1, :cond_5c

    if-nez v2, :cond_39

    goto :goto_5c

    .line 848
    :cond_39
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 850
    .local v3, "result":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isOperatorMvnoForImsi(): "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 852
    return-object v3

    .line 846
    .end local v3    # "result":Ljava/lang/String;
    :cond_5c
    :goto_5c
    const/4 v3, 0x0

    return-object v3
.end method

.method public blacklist isPhbReady()Z
    .registers 11

    .line 1428
    const-string v0, "false"

    .line 1429
    .local v0, "strPhbReady":Ljava/lang/String;
    const-string v1, ""

    .line 1430
    .local v1, "strAllSimState":Ljava/lang/String;
    const-string v2, ""

    .line 1431
    .local v2, "strCurSimState":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1433
    .local v3, "isSimLocked":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "phbReady(): cached mPhbReady = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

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

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1435
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    const/4 v5, 0x0

    if-eqz v4, :cond_c9

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhone:Lcom/android/internal/telephony/Phone;

    if-nez v4, :cond_33

    goto/16 :goto_c9

    .line 1439
    :cond_33
    iget v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    const-string v8, "vendor.gsm.sim.ril.phbready"

    invoke-static {v4, v8, v6}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1442
    const-string v4, "ro.vendor.mtk_ril_mode"

    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "c6m_1rild"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "phbReady(): strPhbReady = "

    if-eqz v4, :cond_64

    .line 1444
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1446
    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    return v4

    .line 1448
    :cond_64
    const-string v4, "gsm.sim.state"

    invoke-static {v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1449
    if-eqz v1, :cond_8b

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_8b

    .line 1450
    const-string v4, ","

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 1451
    .local v4, "values":[Ljava/lang/String;
    iget v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    if-ltz v8, :cond_8b

    iget v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    array-length v9, v4

    if-ge v8, v9, :cond_8b

    iget v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    aget-object v8, v4, v8

    if-eqz v8, :cond_8b

    .line 1452
    iget v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    aget-object v2, v4, v8

    .line 1455
    .end local v4    # "values":[Ljava/lang/String;
    :cond_8b
    const-string v4, "NETWORK_LOCKED"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v8, 0x1

    if-nez v4, :cond_9f

    .line 1456
    const-string v4, "PIN_REQUIRED"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9d

    goto :goto_9f

    :cond_9d
    move v4, v5

    goto :goto_a0

    :cond_9f
    :goto_9f
    move v4, v8

    :goto_a0
    move v3, v4

    .line 1459
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ", strAllSimState = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1462
    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c8

    if-nez v3, :cond_c8

    move v5, v8

    :cond_c8
    return v5

    .line 1436
    :cond_c9
    :goto_c9
    return v5
.end method

.method protected blacklist loadMailboxCphs()V
    .registers 6

    .line 1663
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isValidMBI:Z

    if-nez v0, :cond_24

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isCphsMailboxEnabled()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 1664
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsToLoad:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsToLoad:I

    .line 1665
    new-instance v0, Lcom/android/internal/telephony/uicc/AdnRecordLoader;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mFh:Lcom/android/internal/telephony/uicc/IccFileHandler;

    invoke-direct {v0, v2}, Lcom/android/internal/telephony/uicc/AdnRecordLoader;-><init>(Lcom/android/internal/telephony/uicc/IccFileHandler;)V

    .line 1667
    const/16 v2, 0xb

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 1665
    const/16 v3, 0x6f17

    const/16 v4, 0x6f4a

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/android/internal/telephony/uicc/AdnRecordLoader;->loadFromEF(IIILandroid/os/Message;)V

    .line 1669
    :cond_24
    return-void
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1594
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SIMRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SIMRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1595
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1599
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SIMRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SIMRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1600
    return-void
.end method

.method protected blacklist logi(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1614
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SIMRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SIMRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1615
    return-void
.end method

.method protected blacklist logv(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1609
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SIMRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SIMRecords"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1610
    return-void
.end method

.method protected blacklist logw(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "tr"    # Ljava/lang/Throwable;

    .line 1604
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SIMRecords] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (slot "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SIMRecords"

    invoke-static {v1, v0, p2}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1605
    return-void
.end method

.method protected blacklist notifyMsisdnRecordChanged()V
    .registers 4

    .line 1652
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsEventsRegistrants:Lcom/android/internal/telephony/RegistrantList;

    const/16 v1, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 1653
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MSISDN: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMsisdn:Ljava/lang/String;

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkIccUtilsEx;->getPrintableString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1654
    return-void
.end method

.method protected blacklist onAllRecordsLoaded()V
    .registers 7

    .line 691
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getState()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;->APPSTATE_SUBSCRIPTION_PERSO:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_e

    .line 697
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsRequested:Z

    .line 699
    return-void

    .line 702
    :cond_e
    invoke-super {p0}, Lcom/android/internal/telephony/uicc/SIMRecords;->onAllRecordsLoaded()V

    .line 704
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getState()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;->APPSTATE_PIN:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    if-eq v0, v1, :cond_91

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 705
    invoke-virtual {v0}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getState()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;->APPSTATE_PUK:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    if-ne v0, v1, :cond_26

    goto :goto_91

    .line 713
    :cond_26
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->setSpnFromConfig(Ljava/lang/String;)V

    .line 717
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    .line 719
    .local v0, "operator":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAllRecordsLoaded operator = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", imsi = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 720
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getIMSI()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xa

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/uicc/MtkIccUtilsEx;->getPrintableString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 719
    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 722
    if-eqz v0, :cond_8a

    .line 723
    const/4 v1, 0x0

    .line 724
    .local v1, "newName":Ljava/lang/String;
    const-string v2, "46002"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6e

    const-string v2, "46007"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_70

    .line 725
    :cond_6e
    const-string v0, "46000"

    .line 727
    :cond_70
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 728
    invoke-virtual {v3}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/MtkSubscriptionManager;->getSubIdUsingPhoneId(I)I

    move-result v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    .line 727
    const/4 v5, 0x1

    invoke-virtual {v2, v3, v0, v5, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->lookupOperatorName(ILjava/lang/String;ZLandroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 730
    const-string v2, "vendor.gsm.sim.operator.default-name"

    invoke-direct {p0, v2, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->setSystemProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 733
    .end local v1    # "newName":Ljava/lang/String;
    :cond_8a
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->fetchCPHSOns()V

    .line 734
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->fetchOpl5g()V

    .line 736
    return-void

    .line 707
    .end local v0    # "operator":Ljava/lang/String;
    :cond_91
    :goto_91
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsRequested:Z

    .line 709
    return-void
.end method

.method protected blacklist onLocked()V
    .registers 3

    .line 1620
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsRequested:Z

    .line 1621
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1623
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mLockedRecordsReqReason:I

    if-eqz v0, :cond_16

    .line 1624
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsToLoad:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mRecordsToLoad:I

    .line 1625
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->onRecordLoaded()V

    .line 1626
    return-void

    .line 1629
    :cond_16
    invoke-super {p0}, Lcom/android/internal/telephony/uicc/SIMRecords;->onLocked()V

    .line 1630
    return-void
.end method

.method public blacklist setPhbReady(Z)V
    .registers 6
    .param p1, "isReady"    # Z

    .line 1467
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPhbReady(): isReady = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_10

    const-string v1, "true"

    goto :goto_12

    :cond_10
    const-string v1, "false"

    :goto_12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1468
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    if-eq v0, p1, :cond_42

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    if-eqz v0, :cond_42

    .line 1469
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    .line 1470
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_34

    .line 1471
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v3, v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->setPhonebookReady(ILandroid/os/Message;)V

    goto :goto_3d

    .line 1472
    :cond_34
    if-nez p1, :cond_3d

    .line 1473
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v2, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v2, v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->setPhonebookReady(ILandroid/os/Message;)V

    .line 1475
    :cond_3d
    :goto_3d
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mPhbReady:Z

    invoke-direct {p0, v1, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->broadcastPhbStateChangedIntent(ZZ)V

    .line 1477
    :cond_42
    return-void
.end method

.method public blacklist setPhbResetStatus(Z)V
    .registers 2
    .param p1, "status"    # Z

    .line 1676
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mIsPhbEfResetDone:Z

    .line 1677
    return-void
.end method

.method protected blacklist setSSTdata([B)V
    .registers 2
    .param p1, "data"    # [B

    .line 1658
    iput-object p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mEfSST:[B

    .line 1659
    return-void
.end method

.method protected blacklist setSpnFromConfig(Ljava/lang/String;)V
    .registers 5
    .param p1, "carrier"    # Ljava/lang/String;

    .line 813
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->getServiceProviderName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpnOverride:Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->containsCarrier(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 814
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mParentApp:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 815
    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPhoneId()I

    move-result v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mSpnOverride:Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    invoke-virtual {v2, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 814
    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->setSimOperatorNameForPhone(ILjava/lang/String;)V

    .line 817
    :cond_23
    return-void
.end method

.method protected blacklist setValidMBIStatus(Z)V
    .registers 2
    .param p1, "mbiStatus"    # Z

    .line 1634
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isValidMBI:Z

    .line 1635
    return-void
.end method

.method protected blacklist setVoiceMailByCountry(Ljava/lang/String;)V
    .registers 3
    .param p1, "spn"    # Ljava/lang/String;

    .line 822
    invoke-super {p0, p1}, Lcom/android/internal/telephony/uicc/SIMRecords;->setVoiceMailByCountry(Ljava/lang/String;)V

    .line 823
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mVmConfig:Lcom/android/internal/telephony/uicc/VoiceMailConstants;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/uicc/VoiceMailConstants;->containsCarrier(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 825
    const-string v0, "setVoiceMailByCountry"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 828
    :cond_10
    return-void
.end method

.method public blacklist setVoiceMailNumber(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    .registers 6
    .param p1, "alphaTag"    # Ljava/lang/String;
    .param p2, "voiceNumber"    # Ljava/lang/String;
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setVoiceMailNumber, mIsVoiceMailFixed:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mIsVoiceMailFixed:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMailboxIndex:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mMailboxIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isCphsMailboxEnabled:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 329
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->isCphsMailboxEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", alphaTag:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", voiceNumber:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 330
    const/16 v1, 0x8

    invoke-static {p2, v1}, Lcom/mediatek/internal/telephony/uicc/MtkIccUtilsEx;->getPrintableString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 327
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 332
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/uicc/SIMRecords;->setVoiceMailNumber(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 333
    return-void
.end method

.method protected blacklist shallIgnoreMessage(Landroid/os/Message;)Z
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 1558
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x5a

    const-string v2, "["

    const-string v3, "Received message "

    if-eq v0, v1, :cond_37

    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x29

    if-ne v0, v1, :cond_11

    goto :goto_37

    .line 1564
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]  while being destroyed. Ignoring."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLoge(Ljava/lang/String;)V

    .line 1566
    const/4 v0, 0x1

    return v0

    .line 1560
    :cond_37
    :goto_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]  while being destroyed. Keep going!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLoge(Ljava/lang/String;)V

    .line 1562
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist updateMccMncConfiguration(Ljava/lang/String;I)V
    .registers 6
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "mncLength"    # I

    .line 1740
    add-int/lit8 v0, p2, 0x3

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1741
    .local v0, "numeric":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOldMccMnc:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f

    .line 1742
    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOldMccMnc:Ljava/lang/String;

    .line 1743
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mOldMccMnc:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/android/internal/telephony/MccTable;->updateMccMncConfiguration(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_24

    .line 1745
    :cond_1f
    const-string v1, "Do not update configuration if mcc mnc no change."

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkSIMRecords;->mtkLog(Ljava/lang/String;)V

    .line 1747
    :goto_24
    return-void
.end method
