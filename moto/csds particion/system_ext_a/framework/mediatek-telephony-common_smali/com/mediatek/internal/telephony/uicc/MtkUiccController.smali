.class public Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
.super Lcom/android/internal/telephony/uicc/UiccController;
.source "MtkUiccController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/uicc/MtkUiccController$ModemStateChangedReceiver;,
        Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;,
        Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;
    }
.end annotation


# static fields
.field protected static final blacklist DECRYPT_STATE:Ljava/lang/String; = "trigger_restart_framework"

.field protected static final blacklist EVENT_BASE_ID:I = 0x64

.field protected static final blacklist EVENT_CARD_DETECTED_IND:I = 0x73

.field protected static final blacklist EVENT_GET_ICC_STATUS_DONE_FOR_SIM_MISSING:I = 0x69

.field protected static final blacklist EVENT_GET_ICC_STATUS_DONE_FOR_SIM_RECOVERY:I = 0x6a

.field protected static final blacklist EVENT_GET_SIM_TYPE_DONE:I = 0x77

.field protected static final blacklist EVENT_ICCID_CHANGED_IND:I = 0x74

.field protected static final blacklist EVENT_INVALID_SIM_DETECTED:I = 0x6d

.field protected static final blacklist EVENT_REPOLL_SML_STATE:I = 0x6e

.field protected static final blacklist EVENT_RSU_SIM_LOCK_CHANGED:I = 0x75

.field protected static final blacklist EVENT_SIM_MISSING:I = 0x67

.field protected static final blacklist EVENT_SIM_PLUG_IN:I = 0x6c

.field protected static final blacklist EVENT_SIM_PLUG_OUT:I = 0x6b

.field protected static final blacklist EVENT_SIM_POWER_CHANGED:I = 0x72

.field protected static final blacklist EVENT_SIM_RECOVERY:I = 0x68

.field protected static final blacklist EVENT_SIM_TYPE_CHANGED_IND:I = 0x76

.field protected static final blacklist EVENT_SML_SLOT_LOCK_INFO_CHANGED:I = 0x70

.field protected static final blacklist EVENT_SUPPLY_DEVICE_LOCK_DONE:I = 0x71

.field protected static final blacklist EVENT_VIRTUAL_SIM_OFF:I = 0x66

.field protected static final blacklist EVENT_VIRTUAL_SIM_ON:I = 0x65

.field private static final blacklist LOG_TAG_EX:Ljava/lang/String; = "MtkUiccCtrl"

.field private static final blacklist MEP_MODE_STATUS:Ljava/lang/String; = "mep_mode_status"

.field private static final blacklist PROPERTY_SIM_CARD_ONOFF:Ljava/lang/String; = "ro.vendor.mtk_sim_card_onoff"

.field private static final blacklist PROPERTY_SIM_ONOFF_STATE:[Ljava/lang/String;

.field private static final blacklist PROPERTY_SIM_ONOFF_SUPPORT:Ljava/lang/String; = "vendor.ril.sim.onoff.support"

.field private static final blacklist RSU_EVENT_LOCK_STATE_CHANGE:I = 0x2

.field private static final blacklist SLOT_MAPPING_STATUS:Ljava/lang/String; = "slot_mapping_status"

.field private static final blacklist SML_FEATURE_NEED_BROADCAST_INTENT:I = 0x1

.field private static final blacklist SML_FEATURE_NO_NEED_BROADCAST_INTENT:I


# instance fields
.field private blacklist mCanChangeType:[I

.field private blacklist mIccid:[Ljava/lang/String;

.field private blacklist mMdStateReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mMtkRsuSml:Lcom/mediatek/internal/telephony/uicc/IMtkRsuSml;

.field private blacklist mSimPower:[I

.field private blacklist mSimPowerExecutingState:[I

.field private blacklist mSimType:[I

.field private blacklist mSimTypeExecutingState:[I

.field private blacklist mSimTypeQueryState:[I

.field private blacklist prevActiveModemCount:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$mgetSavedSlotMappingValue(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)I
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getSavedSlotMappingValue()I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mneedSaveSlotMappingValue(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->needSaveSlotMappingValue()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mrunSlotMapping(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;Landroid/os/Message;Ljava/util/List;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->runSlotMapping(Landroid/os/Message;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msaveCurrentMepMode(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->saveCurrentMepMode()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msaveSlotMappingValue(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->saveSlotMappingValue(I)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 163
    const-string v0, "vendor.ril.sim.onoff.state3"

    const-string v1, "vendor.ril.sim.onoff.state4"

    const-string v2, "vendor.ril.sim.onoff.state1"

    const-string v3, "vendor.ril.sim.onoff.state2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->PROPERTY_SIM_ONOFF_STATE:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 10
    .param p1, "c"    # Landroid/content/Context;

    .line 190
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/uicc/UiccController;-><init>(Landroid/content/Context;)V

    .line 157
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mMtkRsuSml:Lcom/mediatek/internal/telephony/uicc/IMtkRsuSml;

    .line 175
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->prevActiveModemCount:I

    .line 191
    const-string v2, "Creating MtkUiccController"

    const-string v3, "MtkUiccCtrl"

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v2, v2

    iput v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->prevActiveModemCount:I

    .line 195
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_16
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v4, v4

    if-ge v2, v4, :cond_e8

    .line 196
    new-instance v4, Ljava/lang/Integer;

    invoke-direct {v4, v2}, Ljava/lang/Integer;-><init>(I)V

    .line 198
    .local v4, "index":Ljava/lang/Integer;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    invoke-interface {v5, p0}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForAvailable(Landroid/os/Handler;)V

    .line 199
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    invoke-interface {v5, p0}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForOn(Landroid/os/Handler;)V

    .line 200
    const-string v5, "ro.crypto.state"

    invoke-static {v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "unencrypted"

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6e

    .line 201
    invoke-static {v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "unsupported"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6e

    .line 202
    const-string v5, "ro.crypto.type"

    invoke-static {v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "file"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6e

    .line 203
    const-string v5, "vold.decrypt"

    invoke-static {v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "trigger_restart_framework"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_65

    goto :goto_6e

    .line 206
    :cond_65
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    const/4 v6, 0x5

    invoke-interface {v5, p0, v6, v4}, Lcom/android/internal/telephony/CommandsInterface;->registerForOn(Landroid/os/Handler;ILjava/lang/Object;)V

    goto :goto_76

    .line 204
    :cond_6e
    :goto_6e
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    const/4 v6, 0x6

    invoke-interface {v5, p0, v6, v4}, Lcom/android/internal/telephony/CommandsInterface;->registerForAvailable(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 211
    :goto_76
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x67

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimMissing(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 212
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x68

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimRecovery(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 215
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x6b

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimPlugOut(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 216
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x6c

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimPlugIn(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 219
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x70

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSmlSlotLockInfoChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 224
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x75

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForRsuSimLockChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 229
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x72

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimPower(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 230
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x73

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForCardDetectedInd(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 232
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x74

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForIccidChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 235
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v2

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x76

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimTypeChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 195
    .end local v4    # "index":Ljava/lang/Integer;
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_16

    .line 239
    .end local v2    # "i":I
    :cond_e8
    const-string v2, "ro.vendor.mtk_external_sim_support"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_f6

    .line 240
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    invoke-static {p1, v1}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->make(Landroid/content/Context;[Lcom/android/internal/telephony/CommandsInterface;)Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;

    .line 244
    :cond_f6
    new-instance v1, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$ModemStateChangedReceiver;

    invoke-direct {v1, p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$ModemStateChangedReceiver;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;Lcom/mediatek/internal/telephony/uicc/MtkUiccController$ModemStateChangedReceiver-IA;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mMdStateReceiver:Landroid/content/BroadcastReceiver;

    .line 245
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 246
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.mediatek.intent.action.MODEM_POWER_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 247
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mMdStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 249
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    .line 250
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    .line 251
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    const/4 v2, -0x1

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    .line 252
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    .line 255
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v1, v1

    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    .line 256
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    const-string v4, ""

    invoke-static {v1, v4}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 260
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCanChangeType:[I

    .line 261
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    .line 262
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeExecutingState:[I

    .line 263
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeQueryState:[I

    .line 264
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCanChangeType:[I

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    .line 265
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    .line 266
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeExecutingState:[I

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    .line 267
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeQueryState:[I

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    .line 271
    :try_start_165
    new-instance v1, Lcom/mediatek/internal/telephony/rsu/RsuSml;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    invoke-direct {v1, v2, v4}, Lcom/mediatek/internal/telephony/rsu/RsuSml;-><init>(Landroid/content/Context;[Lcom/android/internal/telephony/CommandsInterface;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mMtkRsuSml:Lcom/mediatek/internal/telephony/uicc/IMtkRsuSml;

    .line 272
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[RSU-SIMLOCK] Create RsuSml, mCis="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_188
    .catch Ljava/lang/Exception; {:try_start_165 .. :try_end_188} :catch_189

    .line 275
    goto :goto_1a0

    .line 273
    :catch_189
    move-exception v1

    .line 274
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[RSU-SIMLOCK] e = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1a0
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)[Lcom/android/internal/telephony/CommandsInterface;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 108
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    return-object v0
.end method

.method static synthetic blacklist access$100(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)Lcom/android/internal/telephony/RadioConfig;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 108
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mRadioConfig:Lcom/android/internal/telephony/RadioConfig;

    return-object v0
.end method

.method static synthetic blacklist access$200(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)[Lcom/android/internal/telephony/CommandsInterface;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 108
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    return-object v0
.end method

.method static synthetic blacklist access$300(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;)[Lcom/android/internal/telephony/CommandsInterface;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 108
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    return-object v0
.end method

.method private blacklist findPhoneIdBySlotId(I)I
    .registers 4
    .param p1, "slotId"    # I

    .line 1032
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getPhoneIdFromSlotPortIndex(II)I

    move-result v0

    .line 1033
    .local v0, "phoneId":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_d

    .line 1034
    const/4 v1, 0x1

    invoke-virtual {p0, p1, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getPhoneIdFromSlotPortIndex(II)I

    move-result v0

    .line 1036
    :cond_d
    return v0
.end method

.method private blacklist getSavedMepModeValue(I)I
    .registers 5
    .param p1, "slotId"    # I

    .line 1091
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    .line 1092
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1093
    const-string v1, "mep_mode_status"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 1094
    .local v0, "value":I
    return v0
.end method

.method private blacklist getSavedSlotMappingValue()I
    .registers 4

    .line 1098
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    .line 1099
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1100
    const-string v1, "slot_mapping_status"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 1101
    .local v0, "value":I
    return v0
.end method

.method public static blacklist getVsimCardType(I)Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;
    .registers 8
    .param p0, "slotId"    # I

    .line 735
    const-string v0, "vendor.gsm.prefered.rsim.slot"

    const/4 v1, -0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 736
    .local v0, "rSim":I
    const-string v2, "vendor.gsm.prefered.aka.sim.slot"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 737
    .local v2, "akaSim":I
    const/4 v3, 0x0

    .line 739
    .local v3, "isVsim":Z
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    const-string v4, "vendor.gsm.external.sim.inserted"

    const-string v5, "0"

    invoke-static {p0, v4, v5}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 741
    .local v4, "inserted":Ljava/lang/String;
    if-eqz v4, :cond_28

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_28

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_28

    .line 742
    const/4 v3, 0x1

    .line 745
    :cond_28
    if-ne p0, v0, :cond_2f

    if-eqz v3, :cond_2f

    .line 746
    sget-object v1, Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;->REMOTE_SIM:Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;

    return-object v1

    .line 749
    :cond_2f
    if-ne p0, v2, :cond_3a

    .line 750
    const/4 v1, 0x1

    if-ne v3, v1, :cond_37

    .line 751
    sget-object v1, Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;->SOFT_AKA_SIM:Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;

    return-object v1

    .line 753
    :cond_37
    sget-object v1, Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;->PHYSICAL_AKA_SIM:Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;

    return-object v1

    .line 757
    :cond_3a
    if-ne v0, v1, :cond_43

    if-ne v2, v1, :cond_43

    if-eqz v3, :cond_43

    .line 758
    sget-object v1, Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;->LOCAL_SIM:Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;

    return-object v1

    .line 761
    :cond_43
    sget-object v1, Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;->PHYSICAL_SIM:Lcom/mediatek/internal/telephony/MtkIccCardConstants$VsimType;

    return-object v1
.end method

.method private blacklist needSaveSlotMappingValue()Z
    .registers 5

    .line 1040
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_d

    .line 1041
    return v1

    .line 1044
    :cond_d
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    array-length v0, v0

    const/4 v3, 0x2

    if-ge v0, v3, :cond_18

    goto :goto_20

    .line 1048
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    aget v0, v0, v2

    if-eq v0, v2, :cond_1f

    .line 1049
    return v1

    .line 1051
    :cond_1f
    return v2

    .line 1045
    :cond_20
    :goto_20
    return v1
.end method

.method private blacklist onMultiSimConfigChangedEx(I)V
    .registers 9
    .param p1, "newActiveModemCount"    # I

    .line 527
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    array-length v0, v0

    .line 528
    .local v0, "prevActualActiveModemCount":I
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getCommandsInterfaces()[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    .line 531
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    .line 532
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    .line 534
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCanChangeType:[I

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCanChangeType:[I

    .line 535
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    .line 536
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeExecutingState:[I

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeExecutingState:[I

    .line 537
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeQueryState:[I

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeQueryState:[I

    .line 540
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    .line 541
    move v1, v0

    .local v1, "i":I
    :goto_44
    const-string v2, ""

    const/4 v3, -0x1

    if-ge v1, p1, :cond_6c

    .line 542
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mPhoneIdToSlotId:[I

    aput v3, v4, v1

    .line 543
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    aput v3, v4, v1

    .line 544
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    aput v3, v4, v1

    .line 546
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    aput-object v2, v4, v1

    .line 548
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCanChangeType:[I

    aput v3, v2, v1

    .line 549
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    aput v3, v2, v1

    .line 550
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeExecutingState:[I

    aput v3, v2, v1

    .line 551
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeQueryState:[I

    aput v3, v2, v1

    .line 541
    add-int/lit8 v1, v1, 0x1

    goto :goto_44

    .line 557
    .end local v1    # "i":I
    :cond_6c
    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->prevActiveModemCount:I

    .restart local v1    # "i":I
    :goto_6e
    if-ge v1, p1, :cond_ec

    .line 558
    new-instance v4, Ljava/lang/Integer;

    invoke-direct {v4, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 559
    .local v4, "index":Ljava/lang/Integer;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    aput v3, v5, v1

    .line 560
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    aput v3, v5, v1

    .line 562
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    aput-object v2, v5, v1

    .line 564
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCanChangeType:[I

    aput v3, v5, v1

    .line 565
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    aput v3, v5, v1

    .line 566
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeExecutingState:[I

    aput v3, v5, v1

    .line 567
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeQueryState:[I

    aput v3, v5, v1

    .line 570
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v1

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x67

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimMissing(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 571
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v1

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x68

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimRecovery(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 574
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v1

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x6b

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimPlugOut(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 575
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v1

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x6c

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimPlugIn(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 578
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v1

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x70

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSmlSlotLockInfoChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 582
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v1

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x72

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForSimPower(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 583
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v1

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x73

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForCardDetectedInd(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 585
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v5, v5, v1

    check-cast v5, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v6, 0x74

    invoke-virtual {v5, p0, v6, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForIccidChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 557
    .end local v4    # "index":Ljava/lang/Integer;
    add-int/lit8 v1, v1, 0x1

    goto :goto_6e

    .line 587
    .end local v1    # "i":I
    :cond_ec
    return-void
.end method

.method private blacklist onSmlSlotLoclInfoChaned(Landroid/os/AsyncResult;Ljava/lang/Integer;)V
    .registers 11
    .param p1, "ar"    # Landroid/os/AsyncResult;
    .param p2, "index"    # Ljava/lang/Integer;

    .line 591
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const-string v1, "onSmlSlotLoclInfoChaned exception"

    const-string v2, "MtkUiccCtrl"

    if-nez v0, :cond_a7

    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v0, :cond_e

    goto/16 :goto_a7

    .line 596
    :cond_e
    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, [I

    .line 597
    .local v0, "info":[I
    array-length v3, v0

    const/4 v4, 0x4

    if-eq v3, v4, :cond_1a

    .line 598
    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 599
    return-void

    .line 602
    :cond_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSmlSlotLoclInfoChaned, infomation:,lock policy:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    aget v3, v0, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ",lock state:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x1

    aget v4, v0, v3

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ",service capability:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v4, 0x2

    aget v5, v0, v4

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ",sim valid:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v5, 0x3

    aget v6, v0, v5

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 608
    new-instance v1, Landroid/content/Intent;

    const-string v6, "com.mediatek.phone.ACTION_SIM_SLOT_LOCK_POLICY_INFORMATION"

    invoke-direct {v1, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 610
    .local v1, "smlLockInfoChanged":Landroid/content/Intent;
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 611
    .local v6, "slotId":I
    invoke-static {v1, v6}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 612
    const-string v7, "slot"

    invoke-virtual {v1, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 613
    const-string v7, "DEVICE_LOCK_POLICY"

    aget v2, v0, v2

    invoke-virtual {v1, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 615
    const-string v2, "DEVICE_LOCK_STATE"

    aget v3, v0, v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 617
    const-string v2, "SIM_SERVICE_CAPABILITY"

    aget v3, v0, v4

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 619
    const-string v2, "SIM_VALID"

    aget v3, v0, v5

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 621
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Broadcasting intent ACTION_SIM_SLOT_LOCK_POLICY_INFORMATION for mSlotId : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 623
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    sget-object v3, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v2, v1, v3}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 624
    return-void

    .line 592
    .end local v0    # "info":[I
    .end local v1    # "smlLockInfoChanged":Landroid/content/Intent;
    .end local v6    # "slotId":I
    :cond_a7
    :goto_a7
    invoke-static {v2, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 593
    return-void
.end method

.method private blacklist parsePersoType(Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;)Ljava/lang/String;
    .registers 4
    .param p1, "state"    # Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;

    .line 662
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "parsePersoType, state = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 663
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$1;->$SwitchMap$com$android$internal$telephony$uicc$IccCardApplicationStatus$PersoSubState:[I

    invoke-virtual {p1}, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_34

    .line 677
    const-string v0, "UNKNOWN"

    return-object v0

    .line 673
    :pswitch_24
    const-string v0, "SIM"

    return-object v0

    .line 671
    :pswitch_27
    const-string v0, "SERVICE_PROVIDER"

    return-object v0

    .line 669
    :pswitch_2a
    const-string v0, "CORPORATE"

    return-object v0

    .line 667
    :pswitch_2d
    const-string v0, "NETWORK_SUBSET"

    return-object v0

    .line 665
    :pswitch_30
    const-string v0, "NETWORK"

    return-object v0

    nop

    :pswitch_data_34
    .packed-switch 0x1
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
    .end packed-switch
.end method

.method private blacklist parseUnlockDeviceResult(Landroid/os/AsyncResult;)I
    .registers 7
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 637
    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, [I

    .line 638
    .local v0, "result":[I
    if-nez v0, :cond_8

    .line 639
    const/4 v1, -0x1

    return v1

    .line 641
    :cond_8
    array-length v1, v0

    .line 642
    .local v1, "length":I
    const/4 v2, -0x1

    .line 643
    .local v2, "attemptsRemaining":I
    if-lez v1, :cond_f

    .line 644
    const/4 v3, 0x0

    aget v2, v0, v3

    .line 646
    :cond_f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "parseUnlockDeviceResult: attemptsRemaining="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 647
    return v2
.end method

.method private blacklist runSlotMapping(Landroid/os/Message;Ljava/util/List;)V
    .registers 5
    .param p1, "onComplete"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Message;",
            "Ljava/util/List<",
            "Landroid/telephony/UiccSlotMapping;",
            ">;)V"
        }
    .end annotation

    .line 1105
    .local p2, "slotMapping":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/UiccSlotMapping;>;"
    if-eqz p2, :cond_25

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_25

    .line 1108
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "runSlotMapping: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1109
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mRadioConfig:Lcom/android/internal/telephony/RadioConfig;

    invoke-virtual {v0, p2, p1}, Lcom/android/internal/telephony/RadioConfig;->setSimSlotsMapping(Ljava/util/List;Landroid/os/Message;)V

    .line 1110
    return-void

    .line 1106
    :cond_25
    :goto_25
    return-void
.end method

.method private blacklist saveCurrentMepMode()V
    .registers 9

    .line 1067
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    .line 1068
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1069
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const/4 v1, 0x0

    .line 1070
    .local v1, "mepModeValue":I
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v2

    .line 1071
    .local v2, "count":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_14
    if-ge v3, v2, :cond_30

    .line 1072
    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getUiccSlot(I)Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object v4

    .line 1073
    .local v4, "slot":Lcom/android/internal/telephony/uicc/UiccSlot;
    if-nez v4, :cond_1d

    .line 1074
    goto :goto_2d

    .line 1076
    :cond_1d
    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccSlot;->getSupportedMepMode()Lcom/android/internal/telephony/uicc/IccSlotStatus$MultipleEnabledProfilesMode;

    move-result-object v5

    .line 1077
    .local v5, "mepMode":Lcom/android/internal/telephony/uicc/IccSlotStatus$MultipleEnabledProfilesMode;
    invoke-virtual {v5}, Lcom/android/internal/telephony/uicc/IccSlotStatus$MultipleEnabledProfilesMode;->isMepAMode()Z

    move-result v6

    if-eqz v6, :cond_2d

    .line 1078
    mul-int/lit8 v6, v3, 0x4

    const/4 v7, 0x1

    shl-int v6, v7, v6

    or-int/2addr v1, v6

    .line 1071
    .end local v4    # "slot":Lcom/android/internal/telephony/uicc/UiccSlot;
    .end local v5    # "mepMode":Lcom/android/internal/telephony/uicc/IccSlotStatus$MultipleEnabledProfilesMode;
    :cond_2d
    :goto_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 1081
    .end local v3    # "i":I
    :cond_30
    if-eqz v1, :cond_5a

    .line 1082
    const-string v3, "mep_mode_status"

    .line 1083
    .local v3, "mepModeKey":Ljava/lang/String;
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1084
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1085
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "saveCurrentMepMode, mepModeKey = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", mepModeValue = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1088
    .end local v3    # "mepModeKey":Ljava/lang/String;
    :cond_5a
    return-void
.end method

.method private blacklist saveSlotMappingValue(I)V
    .registers 6
    .param p1, "slotMappingValue"    # I

    .line 1055
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    .line 1056
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1057
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    if-eqz p1, :cond_34

    .line 1058
    const-string v1, "slot_mapping_status"

    .line 1059
    .local v1, "slotMappingKey":Ljava/lang/String;
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1060
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1061
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "saveSlotMappingValue, slotMappingKey = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", slotMappingValue = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1064
    .end local v1    # "slotMappingKey":Ljava/lang/String;
    :cond_34
    return-void
.end method

.method private blacklist triggerUpdateInternalSimMountState(I)V
    .registers 3
    .param p1, "phoneId"    # I

    .line 627
    const-string v0, "triggerUpdateInternalSimMountState."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 628
    invoke-static {}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getInstance()Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->triggerUpdateInternalSimMountState(I)V

    .line 629
    return-void
.end method

.method private blacklist updateAbsentFromIccid(Ljava/lang/String;I)V
    .registers 8
    .param p1, "iccid"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 965
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getSlotIdFromPhoneId(I)I

    move-result v0

    .line 966
    .local v0, "slotIndex":I
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getUiccSlot(I)Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object v1

    .line 968
    .local v1, "uiccSlot":Lcom/android/internal/telephony/uicc/UiccSlot;
    if-eqz v1, :cond_45

    .line 969
    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccSlot;->getCardState()Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    move-result-object v2

    sget-object v3, Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;->CARDSTATE_ABSENT:Lcom/android/internal/telephony/uicc/IccCardStatus$CardState;

    if-eq v2, v3, :cond_13

    goto :goto_45

    .line 973
    :cond_13
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    aget-object v2, v2, p2

    const-string v3, "N/A"

    if-eqz v2, :cond_32

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    aget-object v2, v2, p2

    .line 974
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    aget-object v2, v2, p2

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 975
    :cond_31
    return-void

    .line 978
    :cond_32
    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_39

    .line 979
    return-void

    .line 982
    :cond_39
    const-string v2, "updateAbsentFromIccid"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 983
    sget-object v2, Lcom/android/internal/telephony/IccCardConstants$State;->ABSENT:Lcom/android/internal/telephony/IccCardConstants$State;

    const/4 v3, 0x0

    invoke-virtual {p0, p2, v2, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->updateSimState(ILcom/android/internal/telephony/IccCardConstants$State;Ljava/lang/String;)V

    .line 984
    return-void

    .line 970
    :cond_45
    :goto_45
    return-void
.end method


# virtual methods
.method public blacklist canSwitchSimType(I)Z
    .registers 5
    .param p1, "slotId"    # I

    .line 868
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_12

    .line 869
    const-string v0, "canSwitchSimType: may not support in SS mode."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 870
    return v1

    .line 872
    :cond_12
    if-ltz p1, :cond_22

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCanChangeType:[I

    array-length v0, v0

    if-lt p1, v0, :cond_1a

    goto :goto_22

    .line 876
    :cond_1a
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCanChangeType:[I

    aget v0, v0, p1

    if-ne v0, v2, :cond_21

    move v1, v2

    :cond_21
    return v1

    .line 873
    :cond_22
    :goto_22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "canSwitchSimType: invalid slotId "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 874
    return v1
.end method

.method public blacklist fetchSimTypeInfo(I)V
    .registers 5
    .param p1, "phoneId"    # I

    .line 998
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeQueryState:[I

    array-length v0, v0

    if-lt p1, v0, :cond_6

    .line 999
    return-void

    .line 1001
    :cond_6
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeQueryState:[I

    aget v0, v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_41

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mPhoneIdToSlotId:[I

    aget v0, v0, p1

    if-ltz v0, :cond_41

    .line 1002
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fetchSimTypeInfo with phoneId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1003
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v0, v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 1004
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x77

    invoke-virtual {p0, v2, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1003
    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getSimTypeInfo(Landroid/os/Message;)V

    .line 1005
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeQueryState:[I

    const/4 v1, 0x0

    aput v1, v0, p1

    .line 1007
    :cond_41
    return-void
.end method

.method public blacklist getCurrentSavedMepMode(I)Lcom/android/internal/telephony/uicc/IccSlotStatus$MultipleEnabledProfilesMode;
    .registers 6
    .param p1, "slotId"    # I

    .line 1019
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    aget v0, v0, p1

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_9

    .line 1020
    return-object v2

    .line 1022
    :cond_9
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getSavedMepModeValue(I)I

    move-result v0

    .line 1023
    .local v0, "mepModeValue":I
    mul-int/lit8 v1, p1, 0x4

    shr-int/2addr v0, v1

    .line 1024
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getCurrentSavedMepMode, mepModeValue = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1025
    and-int/lit8 v1, v0, 0xf

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2e

    .line 1026
    sget-object v1, Lcom/android/internal/telephony/uicc/IccSlotStatus$MultipleEnabledProfilesMode;->MEP_A1:Lcom/android/internal/telephony/uicc/IccSlotStatus$MultipleEnabledProfilesMode;

    return-object v1

    .line 1028
    :cond_2e
    return-object v2
.end method

.method public blacklist getCurrentSimType(I)I
    .registers 4
    .param p1, "slotId"    # I

    .line 822
    if-ltz p1, :cond_d

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    array-length v0, v0

    if-lt p1, v0, :cond_8

    goto :goto_d

    .line 826
    :cond_8
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    aget v0, v0, p1

    return v0

    .line 823
    :cond_d
    :goto_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getCurrentIccCardType: invalid slotId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 824
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist getIccid(I)Ljava/lang/String;
    .registers 4
    .param p1, "slotId"    # I

    .line 954
    if-ltz p1, :cond_23

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    array-length v0, v0

    if-lt p1, v0, :cond_8

    goto :goto_23

    .line 958
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getIccid: slotId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 959
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0

    .line 955
    :cond_23
    :goto_23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getIccid: invalid slotId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 956
    const-string v0, ""

    return-object v0
.end method

.method public blacklist getRsuSml()Lcom/mediatek/internal/telephony/uicc/IMtkRsuSml;
    .registers 3

    .line 286
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mMtkRsuSml:Lcom/mediatek/internal/telephony/uicc/IMtkRsuSml;

    if-nez v0, :cond_b

    .line 287
    const-string v0, "MtkUiccCtrl"

    const-string v1, "getRsuSml : [RSU-SIMLOCK] Sml not supported"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    :cond_b
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mMtkRsuSml:Lcom/mediatek/internal/telephony/uicc/IMtkRsuSml;

    return-object v0
.end method

.method public blacklist getSimOnOffExecutingState(I)I
    .registers 4
    .param p1, "slotId"    # I

    .line 937
    if-ltz p1, :cond_31

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    array-length v0, v0

    if-lt p1, v0, :cond_8

    goto :goto_31

    .line 941
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSimOnOffExecutingState slotId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mSimPowerExecutingState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    aget v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 943
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    aget v0, v0, p1

    return v0

    .line 938
    :cond_31
    :goto_31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSimOnOffExecutingState: invalid slotId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 939
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist getSimOnOffState(I)I
    .registers 8
    .param p1, "slotId"    # I

    .line 896
    const/4 v0, -0x1

    if-ltz p1, :cond_7e

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    array-length v1, v1

    if-lt p1, v1, :cond_9

    goto :goto_7e

    .line 901
    :cond_9
    const-string v1, "ro.vendor.mtk_sim_card_onoff"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "2"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 902
    .local v1, "onoffAPSupport":Z
    const-string v2, "vendor.ril.sim.onoff.support"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 903
    .local v2, "onoffMDSupport":Z
    sget-object v3, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->PROPERTY_SIM_ONOFF_STATE:[Ljava/lang/String;

    aget-object v3, v3, p1

    invoke-static {v3, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 904
    .local v3, "onoffState":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getSimOnOffState slotId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " onoffAPSupport = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " onoffMDSupport = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mSimPower = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    aget v5, v5, p1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " onoffState = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 908
    if-eqz v1, :cond_7b

    if-eqz v2, :cond_7b

    .line 909
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    aget v4, v4, p1

    if-ne v4, v0, :cond_76

    .line 911
    return v3

    .line 913
    :cond_76
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    aget v0, v0, p1

    return v0

    .line 916
    :cond_7b
    const/16 v0, 0xb

    return v0

    .line 897
    .end local v1    # "onoffAPSupport":Z
    .end local v2    # "onoffMDSupport":Z
    .end local v3    # "onoffState":I
    :cond_7e
    :goto_7e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSimOnOffState: invalid slotId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 898
    return v0
.end method

.method public blacklist getSimTypeExecutingStatus(I)I
    .registers 4
    .param p1, "slotId"    # I

    .line 836
    if-ltz p1, :cond_d

    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeExecutingState:[I

    array-length v0, v0

    if-lt p1, v0, :cond_8

    goto :goto_d

    .line 840
    :cond_8
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeExecutingState:[I

    aget v0, v0, p1

    return v0

    .line 837
    :cond_d
    :goto_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSimTypeExecutingStatus, invalid slotId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 838
    const/4 v0, -0x1

    return v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 13
    .param p1, "msg"    # Landroid/os/Message;

    .line 295
    sget-object v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 296
    :try_start_3
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getCiIndex(Landroid/os/Message;)Ljava/lang/Integer;

    move-result-object v1

    .line 298
    .local v1, "index":Ljava/lang/Integer;
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ltz v2, :cond_3dc

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v3, v3

    if-lt v2, v3, :cond_18

    goto/16 :goto_3dc

    .line 304
    :cond_18
    const/4 v2, 0x0

    .line 305
    .local v2, "ar":Landroid/os/AsyncResult;
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v3, :cond_28

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v3, v3, Landroid/os/AsyncResult;

    if-eqz v3, :cond_28

    .line 306
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    move-object v2, v3

    .line 309
    :cond_28
    iget v3, p1, Landroid/os/Message;->what:I

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    sparse-switch v3, :sswitch_data_406

    .line 521
    invoke-super {p0, p1}, Lcom/android/internal/telephony/uicc/UiccController;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_3da

    .line 483
    :sswitch_35
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MtkUiccController.handleMessage, msgid is "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v7, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 484
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    move-object v2, v3

    .line 485
    iget-object v3, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_112

    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v3, :cond_5c

    goto/16 :goto_112

    .line 490
    :cond_5c
    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;

    .line 491
    .local v3, "simTypeInfoExt":Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;
    iget-object v7, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mPhoneIdToSlotId:[I

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aget v7, v7, v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move-object v1, v7

    .line 492
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-lez v7, :cond_109

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iget-object v8, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    array-length v8, v8

    if-lt v7, v8, :cond_7e

    goto/16 :goto_109

    .line 496
    :cond_7e
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->getSource()I

    move-result v7

    if-ne v7, v6, :cond_cf

    .line 497
    iget-object v7, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeExecutingState:[I

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aput v4, v7, v8

    .line 499
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    .line 500
    .local v4, "simTypeIntent":Landroid/content/Intent;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Broadcast ACTION_SIM_TYPE_CHANGED, currentType is: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 501
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->getCurrentType()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 500
    invoke-virtual {p0, v7}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 502
    const-string v7, "com.mediatek.intent.action.ACTION_SIM_TYPE_CHANGED"

    invoke-virtual {v4, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 503
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->getSupport()I

    move-result v7

    if-eq v7, v6, :cond_bc

    .line 504
    const-string v6, "SIM_TYPE_RESULT"

    invoke-virtual {v4, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_c1

    .line 507
    :cond_bc
    const-string v5, "SIM_TYPE_RESULT"

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 510
    :goto_c1
    const-string v5, "SIM_TYPE"

    .line 511
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->getCurrentType()I

    move-result v6

    .line 510
    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 512
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    invoke-virtual {v5, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 514
    .end local v4    # "simTypeIntent":Landroid/content/Intent;
    :cond_cf
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCanChangeType:[I

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->getSupport()I

    move-result v6

    aput v6, v4, v5

    .line 515
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimType:[I

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->getCurrentType()I

    move-result v6

    aput v6, v4, v5

    .line 516
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "simTypeInfoExt info is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", in slot "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 518
    goto/16 :goto_3da

    .line 493
    :cond_109
    :goto_109
    const-string v4, "MtkUiccCtrl"

    const-string v5, "SIM_TYPE info incorrect index"

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    monitor-exit v0

    return-void

    .line 486
    .end local v3    # "simTypeInfoExt":Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;
    :cond_112
    :goto_112
    const-string v3, "MtkUiccCtrl"

    const-string v4, "SIM_TYPE info got exception"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 487
    monitor-exit v0

    return-void

    .line 460
    :sswitch_11b
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    move-object v2, v3

    .line 461
    iget-object v3, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_185

    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v3, :cond_129

    goto :goto_185

    .line 465
    :cond_129
    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, [I

    .line 466
    .local v3, "event":[I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EVENT_RSU_SIM_LOCK_CHANGED eventId = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget v6, v3, v5

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 467
    aget v4, v3, v5

    and-int/lit16 v4, v4, 0xff

    .line 468
    .local v4, "eventId":I
    const/4 v6, 0x2

    if-ne v4, v6, :cond_3da

    .line 469
    aget v5, v3, v5

    shr-int/lit8 v5, v5, 0x8

    and-int/lit16 v5, v5, 0xff

    .line 470
    .local v5, "lockState":I
    new-instance v6, Landroid/content/Intent;

    const-string v7, "com.mediatek.intent.SIM_ME_LOCK_STATE_CHANGE"

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 472
    .local v6, "rsuInd":Landroid/content/Intent;
    const-string v7, "LOCK_STATE"

    invoke-virtual {v6, v7, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 473
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Broadcasting intent ACTION_SIM_ME_LOCK_STATE_CHANGED, index: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", lockState: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 475
    iget-object v7, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    invoke-virtual {v7, v6}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 476
    .end local v5    # "lockState":I
    .end local v6    # "rsuInd":Landroid/content/Intent;
    goto/16 :goto_3da

    .line 462
    .end local v3    # "event":[I
    .end local v4    # "eventId":I
    :cond_185
    :goto_185
    const-string v3, "MtkUiccCtrl"

    const-string v4, "EVENT_RSU_SIM_LOCK_CHANGED exception"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    monitor-exit v0

    return-void

    .line 441
    :sswitch_18e
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    move-object v2, v3

    .line 442
    iget-object v3, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_1e9

    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v3, :cond_19c

    goto :goto_1e9

    .line 446
    :cond_19c
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    array-length v4, v4

    if-lt v3, v4, :cond_1ae

    .line 447
    const-string v3, "MtkUiccCtrl"

    const-string v4, "EVENT_ICCID_CHANGED_IND index error"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    monitor-exit v0

    return-void

    .line 450
    :cond_1ae
    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->updateAbsentFromIccid(Ljava/lang/String;I)V

    .line 451
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    aput-object v5, v3, v4

    .line 453
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Received EVENT_ICCID_CHANGED_IND, index: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", iccid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccid:[Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 456
    goto/16 :goto_3da

    .line 443
    :cond_1e9
    :goto_1e9
    const-string v3, "MtkUiccCtrl"

    const-string v4, "EVENT_ICCID_CHANGED_IND exception"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    monitor-exit v0

    return-void

    .line 416
    :sswitch_1f2
    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.mediatek.phone.ACTION_CARD_DETECTED"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 417
    .local v3, "cardDetectedInd":Landroid/content/Intent;
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 418
    .local v4, "slotId":I
    invoke-static {v3, v4}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 421
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Broadcasting intent ACTION_CARD_DETECTED, mSlotId : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 423
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    invoke-virtual {v5, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 424
    goto/16 :goto_3da

    .line 390
    .end local v3    # "cardDetectedInd":Landroid/content/Intent;
    .end local v4    # "slotId":I
    :sswitch_21d
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    move-object v2, v3

    .line 391
    iget-object v3, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_29e

    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v3, :cond_22b

    goto :goto_29e

    .line 395
    :cond_22b
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v7, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    array-length v7, v7

    if-lt v3, v7, :cond_23d

    .line 396
    const-string v3, "MtkUiccCtrl"

    const-string v4, "EVENT_SIM_POWER_CHANGED index error"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    monitor-exit v0

    return-void

    .line 400
    :cond_23d
    iget-object v3, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, [I

    .line 401
    .local v3, "state":[I
    array-length v7, v3

    if-ne v7, v6, :cond_262

    .line 402
    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aget v8, v3, v5

    aput v8, v6, v7

    .line 403
    aget v6, v3, v5

    const/16 v7, 0xa

    if-eq v6, v7, :cond_25a

    aget v5, v3, v5

    const/16 v6, 0xb

    if-ne v5, v6, :cond_262

    .line 405
    :cond_25a
    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v4, v5, v6

    .line 410
    :cond_262
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Received EVENT_SIM_POWER_CHANGED, index: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " simPower: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPower:[I

    .line 411
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aget v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mSimPowerExecutingState = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    .line 412
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aget v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 410
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 414
    goto/16 :goto_3da

    .line 392
    .end local v3    # "state":[I
    :cond_29e
    :goto_29e
    const-string v3, "MtkUiccCtrl"

    const-string v4, "EVENT_SIM_POWER_CHANGED exception"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    monitor-exit v0

    return-void

    .line 377
    :sswitch_2a7
    const-string v3, "handleMessage (EVENT_SUPPLY_DEVICE_LOCK_DONE)"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 378
    const/4 v3, -0x1

    .line 379
    .local v3, "attemptsRemaining":I
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Landroid/os/AsyncResult;

    move-object v2, v4

    .line 380
    iget-object v4, v2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v4, :cond_2bb

    .line 381
    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->parseUnlockDeviceResult(Landroid/os/AsyncResult;)I

    move-result v4

    move v3, v4

    .line 383
    :cond_2bb
    iget-object v4, v2, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v4, Landroid/os/Message;

    .line 384
    .local v4, "response":Landroid/os/Message;
    invoke-static {v4}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;)Landroid/os/AsyncResult;

    move-result-object v5

    iget-object v6, v2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    iput-object v6, v5, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    .line 385
    iput v3, v4, Landroid/os/Message;->arg1:I

    .line 386
    invoke-virtual {v4}, Landroid/os/Message;->sendToTarget()V

    .line 387
    goto/16 :goto_3da

    .line 371
    .end local v3    # "attemptsRemaining":I
    .end local v4    # "response":Landroid/os/Message;
    :sswitch_2ce
    const-string v3, "handleMessage (EVENT_SML_SLOT_LOCK_INFO_CHANGED)"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 372
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    move-object v2, v3

    .line 373
    invoke-direct {p0, v2, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->onSmlSlotLoclInfoChaned(Landroid/os/AsyncResult;Ljava/lang/Integer;)V

    .line 374
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->triggerUpdateInternalSimMountState(I)V

    .line 375
    goto/16 :goto_3da

    .line 312
    :sswitch_2e4
    const-string v3, "Received EVENT_REPOLL_SML_STATE"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 313
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    move-object v2, v3

    .line 315
    iget v3, p1, Landroid/os/Message;->arg1:I

    if-ne v3, v6, :cond_2f3

    move v5, v6

    :cond_2f3
    move v3, v5

    .line 318
    .local v3, "needIntent":Z
    invoke-virtual {p0, v2, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->onGetIccCardStatusDone(Landroid/os/AsyncResult;Ljava/lang/Integer;)V

    .line 321
    if-ne v3, v6, :cond_3da

    .line 322
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {p0, v4, v6}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getUiccCardApplication(II)Lcom/android/internal/telephony/uicc/UiccCardApplication;

    move-result-object v4

    .line 323
    .local v4, "app":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    if-nez v4, :cond_30a

    .line 324
    const-string v5, "UiccCardApplication = null"

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 325
    goto/16 :goto_3da

    .line 327
    :cond_30a
    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getState()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    move-result-object v5

    sget-object v6, Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;->APPSTATE_SUBSCRIPTION_PERSO:Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$AppState;

    if-ne v5, v6, :cond_341

    .line 328
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    .line 329
    .local v5, "lockIntent":Landroid/content/Intent;
    const-string v6, "Broadcast ACTION_UNLOCK_SIM_LOCK"

    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 330
    const-string v6, "com.mediatek.phone.ACTION_UNLOCK_SIM_LOCK"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 331
    const-string v6, "ss"

    const-string v7, "LOCKED"

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 333
    const-string v6, "reason"

    .line 334
    invoke-virtual {v4}, Lcom/android/internal/telephony/uicc/UiccCardApplication;->getPersoSubState()Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->parsePersoType(Lcom/android/internal/telephony/uicc/IccCardApplicationStatus$PersoSubState;)Ljava/lang/String;

    move-result-object v7

    .line 333
    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 335
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v5, v6}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 336
    iget-object v6, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    invoke-virtual {v6, v5}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 338
    .end local v4    # "app":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    .end local v5    # "lockIntent":Landroid/content/Intent;
    :cond_341
    goto/16 :goto_3da

    .line 363
    .end local v3    # "needIntent":Z
    :sswitch_343
    const-string v3, "Received EVENT_GET_ICC_STATUS_DONE_FOR_SIM_RECOVERY"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 364
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    move-object v2, v3

    .line 365
    invoke-virtual {p0, v2, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->onGetIccCardStatusDone(Landroid/os/AsyncResult;Ljava/lang/Integer;)V

    .line 366
    goto/16 :goto_3da

    .line 358
    :sswitch_352
    const-string v3, "Received EVENT_GET_ICC_STATUS_DONE_FOR_SIM_MISSING"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 359
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    move-object v2, v3

    .line 360
    invoke-virtual {p0, v2, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->onGetIccCardStatusDone(Landroid/os/AsyncResult;Ljava/lang/Integer;)V

    .line 361
    goto/16 :goto_3da

    .line 343
    :sswitch_361
    const-string v3, "handleMessage (EVENT_SIM_RECOVERY)"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 344
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object v3, v3, v4

    .line 345
    const/16 v4, 0x6a

    invoke-virtual {p0, v4, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 344
    invoke-interface {v3, v4}, Lcom/android/internal/telephony/CommandsInterface;->getIccCardStatus(Landroid/os/Message;)V

    .line 347
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 348
    .local v3, "intent":Landroid/content/Intent;
    const-string v4, "com.mediatek.phone.ACTION_SIM_RECOVERY_DONE"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 349
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 350
    goto :goto_3da

    .line 352
    .end local v3    # "intent":Landroid/content/Intent;
    :sswitch_387
    const-string v3, "handleMessage (EVENT_SIM_MISSING)"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 354
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object v3, v3, v4

    .line 355
    const/16 v4, 0x69

    invoke-virtual {p0, v4, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 354
    invoke-interface {v3, v4}, Lcom/android/internal/telephony/CommandsInterface;->getIccCardStatus(Landroid/os/Message;)V

    .line 356
    goto :goto_3da

    .line 426
    :sswitch_39e
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    iget-object v3, v3, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 427
    .local v3, "activeModemCount":I
    iget-object v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v4, v4

    iput v4, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->prevActiveModemCount:I

    .line 428
    move v4, v3

    .local v4, "i":I
    :goto_3b0
    iget v5, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->prevActiveModemCount:I

    if-ge v4, v5, :cond_3d3

    .line 429
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getSlotIdFromPhoneId(I)I

    move-result v5

    .line 430
    .local v5, "slotIndex":I
    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getUiccSlot(I)Lcom/android/internal/telephony/uicc/UiccSlot;

    move-result-object v6

    .line 431
    .local v6, "uiccSlot":Lcom/android/internal/telephony/uicc/UiccSlot;
    if-eqz v6, :cond_3c1

    .line 432
    invoke-virtual {v6, v4}, Lcom/android/internal/telephony/uicc/UiccSlot;->onRadioStateUnavailable(I)V

    .line 434
    :cond_3c1
    iget-object v7, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mIccChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v8, Landroid/os/AsyncResult;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x0

    invoke-direct {v8, v10, v9, v10}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v7, v8}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 428
    .end local v5    # "slotIndex":I
    .end local v6    # "uiccSlot":Lcom/android/internal/telephony/uicc/UiccSlot;
    add-int/lit8 v4, v4, 0x1

    goto :goto_3b0

    .line 436
    .end local v4    # "i":I
    :cond_3d3
    invoke-super {p0, p1}, Lcom/android/internal/telephony/uicc/UiccController;->handleMessage(Landroid/os/Message;)V

    .line 437
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->onMultiSimConfigChangedEx(I)V

    .line 438
    nop

    .line 523
    .end local v1    # "index":Ljava/lang/Integer;
    .end local v2    # "ar":Landroid/os/AsyncResult;
    .end local v3    # "activeModemCount":I
    :cond_3da
    :goto_3da
    monitor-exit v0

    .line 524
    return-void

    .line 299
    .restart local v1    # "index":Ljava/lang/Integer;
    :cond_3dc
    :goto_3dc
    const-string v2, "MtkUiccCtrl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid index : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " received with event "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    monitor-exit v0

    return-void

    .line 523
    .end local v1    # "index":Ljava/lang/Integer;
    :catchall_402
    move-exception v1

    monitor-exit v0
    :try_end_404
    .catchall {:try_start_3 .. :try_end_404} :catchall_402

    throw v1

    nop

    :sswitch_data_406
    .sparse-switch
        0xa -> :sswitch_39e
        0x67 -> :sswitch_387
        0x68 -> :sswitch_361
        0x69 -> :sswitch_352
        0x6a -> :sswitch_343
        0x6e -> :sswitch_2e4
        0x70 -> :sswitch_2ce
        0x71 -> :sswitch_2a7
        0x72 -> :sswitch_21d
        0x73 -> :sswitch_1f2
        0x74 -> :sswitch_18e
        0x75 -> :sswitch_11b
        0x76 -> :sswitch_35
        0x77 -> :sswitch_35
    .end sparse-switch
.end method

.method public blacklist ignoreGetSimStatus()Z
    .registers 5

    .line 694
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "airplane_mode_on"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 697
    .local v0, "airplaneMode":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ignoreGetSimStatus(): airplaneMode - "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 698
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemEnabled()Z

    move-result v1

    if-eqz v1, :cond_32

    const/4 v1, 0x1

    if-ne v0, v1, :cond_32

    .line 699
    const-string v2, "ignoreGetSimStatus(): return true"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 700
    return v1

    .line 703
    :cond_32
    return v2
.end method

.method public blacklist isAllRadioAvailable()Z
    .registers 5

    .line 712
    const/4 v0, 0x1

    .line 713
    .local v0, "isRadioReady":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v2

    if-ge v1, v2, :cond_1b

    .line 714
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v2, v2, v1

    invoke-interface {v2}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v2

    const/4 v3, 0x2

    if-ne v3, v2, :cond_18

    .line 715
    const/4 v0, 0x0

    .line 713
    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 719
    .end local v1    # "i":I
    :cond_1b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isAllRadioAvailable = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 721
    return v0
.end method

.method protected blacklist mtkLog(Ljava/lang/String;)V
    .registers 3
    .param p1, "string"    # Ljava/lang/String;

    .line 707
    const-string v0, "MtkUiccCtrl"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 708
    return-void
.end method

.method public blacklist repollIccStateForModemSmlChangeFeatrue(IZ)V
    .registers 8
    .param p1, "slotId"    # I
    .param p2, "needIntent"    # Z

    .line 682
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "repollIccStateForModemSmlChangeFeatrue, needIntent = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 683
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1b

    .line 684
    goto :goto_1c

    :cond_1b
    move v1, v0

    .line 687
    .local v1, "arg1":I
    :goto_1c
    iget-object v2, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v2, v2, p1

    const/16 v3, 0x6e

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, v3, v1, v0, v4}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-interface {v2, v0}, Lcom/android/internal/telephony/CommandsInterface;->getIccCardStatus(Landroid/os/Message;)V

    .line 688
    return-void
.end method

.method public blacklist resetRadioForVsim()V
    .registers 4

    .line 725
    const-string v0, "resetRadioForVsim...resetRadio"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 726
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getMainCapabilityPhoneId()I

    move-result v0

    .line 727
    .local v0, "mainPhoneId":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v1, v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->restartRILD(Landroid/os/Message;)V

    .line 728
    return-void
.end method

.method public blacklist setSimOnOffExecutingState(II)V
    .registers 4
    .param p1, "slotId"    # I
    .param p2, "state"    # I

    .line 927
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimPowerExecutingState:[I

    aput p2, v0, p1

    .line 928
    return-void
.end method

.method public blacklist setSimPower(IILandroid/os/Message;)V
    .registers 5
    .param p1, "slotId"    # I
    .param p2, "state"    # I
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 887
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v0, v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p2, p3}, Lcom/mediatek/internal/telephony/MtkRIL;->setSimPower(ILandroid/os/Message;)V

    .line 888
    return-void
.end method

.method public blacklist setSimTypeQuereState(I)V
    .registers 4
    .param p1, "phoneId"    # I

    .line 990
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeQueryState:[I

    array-length v0, v0

    if-lt p1, v0, :cond_6

    .line 991
    return-void

    .line 993
    :cond_6
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeQueryState:[I

    const/4 v1, 0x1

    aput v1, v0, p1

    .line 994
    return-void
.end method

.method public blacklist supplyDeviceNetworkDepersonalization(Ljava/lang/String;Landroid/os/Message;)V
    .registers 5
    .param p1, "pwd"    # Ljava/lang/String;
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 632
    iget-object v0, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 633
    const/16 v1, 0x71

    invoke-virtual {p0, v1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 632
    invoke-virtual {v0, p1, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->supplyDeviceNetworkDepersonalization(Ljava/lang/String;Landroid/os/Message;)V

    .line 634
    return-void
.end method

.method public blacklist supportSimTypeSwitch()Z
    .registers 5

    .line 849
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_12

    .line 850
    const-string v0, "canSwitchSimType: may not support in SS mode."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 851
    return v1

    .line 853
    :cond_12
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_13
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v3, v3

    if-ge v0, v3, :cond_22

    .line 854
    iget-object v3, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCanChangeType:[I

    aget v3, v3, v0

    if-ne v3, v2, :cond_1f

    .line 855
    return v2

    .line 853
    :cond_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 858
    .end local v0    # "i":I
    :cond_22
    return v1
.end method

.method public blacklist switchSimType(IILandroid/os/Message;)V
    .registers 9
    .param p1, "slotId"    # I
    .param p2, "mode"    # I
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 793
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v0

    const/4 v1, 0x1

    const-string v2, "switchSimType isn\'t supported"

    const/4 v3, 0x0

    if-gt v0, v1, :cond_1f

    .line 794
    const-string v0, "switchSimType: may not support in SS mode."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 795
    new-instance v0, Lcom/android/internal/telephony/uicc/IccException;

    invoke-direct {v0, v2}, Lcom/android/internal/telephony/uicc/IccException;-><init>(Ljava/lang/String;)V

    invoke-static {p3, v3, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 797
    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    .line 798
    return-void

    .line 800
    :cond_1f
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->findPhoneIdBySlotId(I)I

    move-result v0

    .line 801
    .local v0, "phoneId":I
    if-ltz v0, :cond_38

    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mCis:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v1, v1

    if-lt v0, v1, :cond_2b

    goto :goto_38

    .line 808
    :cond_2b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mSimTypeExecutingState:[I

    aput p2, v1, p1

    .line 809
    new-instance v1, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;

    invoke-direct {v1, p0, p2, v0, p3}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;IILandroid/os/Message;)V

    .line 811
    .local v1, "switchSimTypeHandler":Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;->switchSlotsOrSimType()V

    .line 812
    return-void

    .line 802
    .end local v1    # "switchSimTypeHandler":Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSimTypeHandler;
    :cond_38
    :goto_38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "switchSimType: invalid phoneId: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 803
    new-instance v1, Lcom/android/internal/telephony/uicc/IccException;

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/uicc/IccException;-><init>(Ljava/lang/String;)V

    invoke-static {p3, v3, v1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 805
    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    .line 806
    return-void
.end method

.method public blacklist switchSlotsInternal(Ljava/util/List;Landroid/os/Message;)Z
    .registers 5
    .param p2, "response"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/UiccSlotMapping;",
            ">;",
            "Landroid/os/Message;",
            ")Z"
        }
    .end annotation

    .line 1011
    .local p1, "slotMapping":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/UiccSlotMapping;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "switchSlotsInternal: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->mtkLog(Ljava/lang/String;)V

    .line 1012
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;

    invoke-direct {v0, p0, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;-><init>(Lcom/mediatek/internal/telephony/uicc/MtkUiccController;Ljava/util/List;Landroid/os/Message;)V

    .line 1013
    .local v0, "switchSlotsHandler":Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController$SwitchSlotsHandler;->startToSwitchSlots()V

    .line 1014
    const/4 v1, 0x1

    return v1
.end method
