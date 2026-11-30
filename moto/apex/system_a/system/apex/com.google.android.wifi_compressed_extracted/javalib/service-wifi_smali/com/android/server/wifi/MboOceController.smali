.class public Lcom/android/server/wifi/MboOceController;
.super Ljava/lang/Object;
.source "MboOceController.java"


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private mDataConnectionStateListener:Landroid/telephony/PhoneStateListener;

.field private mEnabled:Z

.field private mIsMboSupported:Z

.field private mIsOceSupported:Z

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MboOceController;)Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/MboOceController;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEnabled(Lcom/android/server/wifi/MboOceController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/MboOceController;->mEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/MboOceController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/MboOceController;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/MboOceController;)Lcom/android/server/wifi/WifiThreadRunner;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/MboOceController;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method public constructor <init>(Landroid/telephony/TelephonyManager;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/WifiThreadRunner;)V
    .registers 5

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/android/server/wifi/MboOceController;->mEnabled:Z

    .line 38
    iput-boolean v0, p0, Lcom/android/server/wifi/MboOceController;->mIsMboSupported:Z

    .line 39
    iput-boolean v0, p0, Lcom/android/server/wifi/MboOceController;->mIsOceSupported:Z

    .line 40
    iput-boolean v0, p0, Lcom/android/server/wifi/MboOceController;->mVerboseLoggingEnabled:Z

    .line 106
    new-instance v0, Lcom/android/server/wifi/MboOceController$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/MboOceController$1;-><init>(Lcom/android/server/wifi/MboOceController;)V

    iput-object v0, p0, Lcom/android/server/wifi/MboOceController;->mDataConnectionStateListener:Landroid/telephony/PhoneStateListener;

    .line 51
    iput-object p1, p0, Lcom/android/server/wifi/MboOceController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 52
    iput-object p2, p0, Lcom/android/server/wifi/MboOceController;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 53
    iput-object p3, p0, Lcom/android/server/wifi/MboOceController;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-void
.end method


# virtual methods
.method public disable()V
    .registers 4

    .line 84
    iget-boolean v0, p0, Lcom/android/server/wifi/MboOceController;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 85
    const-string v0, "MboOceController"

    const-string v1, "Disable MBO-OCE"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    :cond_b
    iget-boolean v0, p0, Lcom/android/server/wifi/MboOceController;->mIsMboSupported:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    .line 89
    iget-object v0, p0, Lcom/android/server/wifi/MboOceController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lcom/android/server/wifi/MboOceController;->mDataConnectionStateListener:Landroid/telephony/PhoneStateListener;

    invoke-virtual {v0, v2, v1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 91
    :cond_17
    iput-boolean v1, p0, Lcom/android/server/wifi/MboOceController;->mEnabled:Z

    return-void
.end method

.method public enable()V
    .registers 3

    .line 60
    iget-object v0, p0, Lcom/android/server/wifi/MboOceController;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 61
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_50

    .line 65
    :cond_9
    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object v0

    const/16 v1, 0x23

    .line 66
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/MboOceController;->mIsMboSupported:Z

    const/16 v1, 0x24

    .line 67
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/MboOceController;->mIsOceSupported:Z

    const/4 v0, 0x1

    .line 68
    iput-boolean v0, p0, Lcom/android/server/wifi/MboOceController;->mEnabled:Z

    .line 69
    iget-boolean v0, p0, Lcom/android/server/wifi/MboOceController;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_43

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Enable MBO-OCE MBO support: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/MboOceController;->mIsMboSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " OCE support: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/MboOceController;->mIsOceSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MboOceController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    :cond_43
    iget-boolean v0, p0, Lcom/android/server/wifi/MboOceController;->mIsMboSupported:Z

    if-eqz v0, :cond_50

    .line 75
    iget-object v0, p0, Lcom/android/server/wifi/MboOceController;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object p0, p0, Lcom/android/server/wifi/MboOceController;->mDataConnectionStateListener:Landroid/telephony/PhoneStateListener;

    const/16 v1, 0x40

    invoke-virtual {v0, p0, v1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    :cond_50
    :goto_50
    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 100
    iput-boolean p1, p0, Lcom/android/server/wifi/MboOceController;->mVerboseLoggingEnabled:Z

    return-void
.end method
