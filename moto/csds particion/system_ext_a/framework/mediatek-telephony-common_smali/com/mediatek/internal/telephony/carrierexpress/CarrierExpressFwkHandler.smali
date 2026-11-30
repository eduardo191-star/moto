.class public Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;
.super Landroid/os/Handler;
.source "CarrierExpressFwkHandler.java"


# static fields
.field private static final blacklist ACTION_CXP_RESET_MODEM:Ljava/lang/String; = "com.mediatek.common.carrierexpress.cxp_reset_modem"

.field private static final blacklist ACTION_CXP_SET_VENDOR_PROP:Ljava/lang/String; = "com.mediatek.common.carrierexpress.cxp_set_vendor_prop"

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "CarrierExpress"

.field private static blacklist sInstance:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;


# instance fields
.field private final blacklist mCarrierExpressReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mCi:Lcom/mediatek/internal/telephony/MtkRIL;

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mPhone:Lcom/android/internal/telephony/Phone;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCi(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Lcom/mediatek/internal/telephony/MtkRIL;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhone(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Lcom/android/internal/telephony/Phone;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCi(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mneedCxpSetSbp(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->needCxpSetSbp()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mstartResetModem(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->startResetModem()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 60
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->sInstance:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 5

    .line 69
    const-string v0, "CarrierExpress"

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 61
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 103
    new-instance v1, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler$1;-><init>(Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mCarrierExpressReceiver:Landroid/content/BroadcastReceiver;

    .line 71
    :try_start_f
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mPhone:Lcom/android/internal/telephony/Phone;
    :try_end_15
    .catch Ljava/lang/IllegalStateException; {:try_start_f .. :try_end_15} :catch_16

    .line 74
    goto :goto_31

    .line 72
    :catch_16
    move-exception v1

    .line 73
    .local v1, "e":Ljava/lang/IllegalStateException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "failed to get default phone from PhoneFactory: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .end local v1    # "e":Ljava/lang/IllegalStateException;
    :goto_31
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mPhone:Lcom/android/internal/telephony/Phone;

    if-nez v1, :cond_3b

    .line 76
    const-string v1, "default phone is null"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    return-void

    .line 79
    :cond_3b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mContext:Landroid/content/Context;

    .line 80
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mContext:Landroid/content/Context;

    if-nez v1, :cond_4d

    .line 81
    const-string v1, "missing Context"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    return-void

    .line 84
    :cond_4d
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 85
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.mediatek.common.carrierexpress.cxp_reset_modem"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 86
    const-string v1, "com.mediatek.common.carrierexpress.cxp_set_vendor_prop"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 87
    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mCarrierExpressReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 88
    return-void
.end method

.method public static blacklist init()V
    .registers 4

    .line 94
    const-class v0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    monitor-enter v0

    .line 95
    :try_start_3
    sget-object v1, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->sInstance:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    if-nez v1, :cond_f

    .line 96
    new-instance v1, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;-><init>()V

    sput-object v1, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->sInstance:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    goto :goto_29

    .line 98
    :cond_f
    const-string v1, "CarrierExpress"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "init() called multiple times!  sInstance = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->sInstance:Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    :goto_29
    monitor-exit v0

    .line 101
    return-void

    .line 100
    :catchall_2b
    move-exception v1

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_2b

    throw v1
.end method

.method private blacklist needCxpSetSbp()Z
    .registers 5

    .line 156
    const-string v0, "persist.vendor.mtk_usp_switch_mode"

    const-string v1, "1"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 157
    .local v0, "simSwitchMode":Ljava/lang/String;
    const-string v2, "ro.vendor.ril.set_sbp_place"

    const-string v3, "0"

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 158
    .local v2, "setSbpPlace":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    const-string v1, "2"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    const-string v1, "4"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 159
    :cond_26
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e

    .line 160
    const/4 v1, 0x0

    return v1

    .line 162
    :cond_2e
    const/4 v1, 0x1

    return v1
.end method

.method private blacklist startResetModem()V
    .registers 4

    .line 139
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->needCxpSetSbp()Z

    move-result v0

    const-string v1, "CarrierExpress"

    if-nez v0, :cond_e

    .line 140
    const-string v0, "No need reset modem for rild will set sbp"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    return-void

    .line 143
    :cond_e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    if-eqz v0, :cond_1e

    .line 144
    iget-object v0, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->restartRILD(Landroid/os/Message;)V

    .line 145
    const-string v0, "Reset modem"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23

    .line 147
    :cond_1e
    const-string v0, "MtkRIL is null, cannot reset modem"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    :goto_23
    return-void
.end method


# virtual methods
.method blacklist dispose()V
    .registers 3

    .line 152
    iget-object v0, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/carrierexpress/CarrierExpressFwkHandler;->mCarrierExpressReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 153
    return-void
.end method
