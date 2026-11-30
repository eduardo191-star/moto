.class public Lcom/mediatek/server/display/MtkWifiDisplayController;
.super Ljava/lang/Object;
.source "MtkWifiDisplayController.java"


# static fields
.field private static final CONNECTION_TIMEOUT_SECONDS:I = 0x1e

.field private static DEBUG:Z = false

.field private static final RECONNECT_RETRY_DELAY_MILLIS:I = 0x3e8

.field private static final TAG:Ljava/lang/String; = "MtkWifiDisplayController"

.field private static final WIFI_SCAN_TIMER:J = 0x186a0L

.field private static final goIntent:Ljava/lang/String;


# instance fields
.field private WFDCONTROLLER_DISPLAY_POWER_SAVING_DELAY:I

.field private WFDCONTROLLER_DISPLAY_POWER_SAVING_OPTION:I

.field private mAlarmManager:Landroid/app/AlarmManager;

.field private final mContext:Landroid/content/Context;

.field private mController:Lcom/android/server/display/WifiDisplayController;

.field private final mHandler:Landroid/os/Handler;

.field private mPowerHalManager:Lcom/mediatek/server/powerhal/PowerHalManager;

.field private final mReConnect:Ljava/lang/Runnable;

.field private mReConnectDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

.field private mReConnection_Timeout_Remain_Seconds:I

.field public mStopWifiScan:Z

.field private final mWifiReceiver:Landroid/content/BroadcastReceiver;

.field private final mWifiScanTimerListener:Landroid/app/AlarmManager$OnAlarmListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAlarmManager(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/app/AlarmManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mAlarmManager:Landroid/app/AlarmManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmController(Lcom/mediatek/server/display/MtkWifiDisplayController;)Lcom/android/server/display/WifiDisplayController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mController:Lcom/android/server/display/WifiDisplayController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReConnect(Lcom/mediatek/server/display/MtkWifiDisplayController;)Ljava/lang/Runnable;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mReConnect:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReConnectDevice(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/net/wifi/p2p/WifiP2pDevice;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mReConnectDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReConnection_Timeout_Remain_Seconds(Lcom/mediatek/server/display/MtkWifiDisplayController;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mReConnection_Timeout_Remain_Seconds:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiScanTimerListener(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/app/AlarmManager$OnAlarmListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mWifiScanTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmReConnectDevice(Lcom/mediatek/server/display/MtkWifiDisplayController;Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mReConnectDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmReConnection_Timeout_Remain_Seconds(Lcom/mediatek/server/display/MtkWifiDisplayController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mReConnection_Timeout_Remain_Seconds:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetMtkStringResourceId(Lcom/mediatek/server/display/MtkWifiDisplayController;Ljava/lang/String;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->getMtkStringResourceId(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetDEBUG()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/mediatek/server/display/MtkWifiDisplayController;->DEBUG:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$smdescribeWifiP2pDevice(Landroid/net/wifi/p2p/WifiP2pDevice;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/mediatek/server/display/MtkWifiDisplayController;->describeWifiP2pDevice(Landroid/net/wifi/p2p/WifiP2pDevice;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 51
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/server/display/MtkWifiDisplayController;->DEBUG:Z

    .line 54
    nop

    .line 56
    const/16 v0, 0xe

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 54
    const-string v1, "wfd.source.go_intent"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/display/MtkWifiDisplayController;->goIntent:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/display/WifiDisplayController;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "controller"    # Lcom/android/server/display/WifiDisplayController;

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    nop

    .line 60
    invoke-static {}, Lcom/mediatek/server/MtkSystemServiceFactory;->getInstance()Lcom/mediatek/server/MtkSystemServiceFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/server/MtkSystemServiceFactory;->makePowerHalManager()Lcom/mediatek/server/powerhal/PowerHalManager;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mPowerHalManager:Lcom/mediatek/server/powerhal/PowerHalManager;

    .line 123
    new-instance v0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;

    invoke-direct {v0, p0}, Lcom/mediatek/server/display/MtkWifiDisplayController$1;-><init>(Lcom/mediatek/server/display/MtkWifiDisplayController;)V

    iput-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mReConnect:Ljava/lang/Runnable;

    .line 234
    new-instance v0, Lcom/mediatek/server/display/MtkWifiDisplayController$2;

    invoke-direct {v0, p0}, Lcom/mediatek/server/display/MtkWifiDisplayController$2;-><init>(Lcom/mediatek/server/display/MtkWifiDisplayController;)V

    iput-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mWifiScanTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 242
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mStopWifiScan:Z

    .line 257
    new-instance v0, Lcom/mediatek/server/display/MtkWifiDisplayController$3;

    invoke-direct {v0, p0}, Lcom/mediatek/server/display/MtkWifiDisplayController$3;-><init>(Lcom/mediatek/server/display/MtkWifiDisplayController;)V

    iput-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mWifiReceiver:Landroid/content/BroadcastReceiver;

    .line 80
    iput-object p1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mContext:Landroid/content/Context;

    .line 81
    iput-object p2, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mHandler:Landroid/os/Handler;

    .line 82
    iput-object p3, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mController:Lcom/android/server/display/WifiDisplayController;

    .line 84
    invoke-direct {p0}, Lcom/mediatek/server/display/MtkWifiDisplayController;->registerEMObserver()V

    .line 86
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mContext:Landroid/content/Context;

    const-string v1, "alarm"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    iput-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mAlarmManager:Landroid/app/AlarmManager;

    .line 88
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 89
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 90
    iget-object v1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mWifiReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 91
    return-void
.end method

.method private static describeWifiP2pDevice(Landroid/net/wifi/p2p/WifiP2pDevice;)Ljava/lang/String;
    .registers 4
    .param p0, "device"    # Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 120
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    const/16 v2, 0x2c

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    :cond_f
    const-string v0, "null"

    :goto_11
    return-object v0
.end method

.method private getMtkIntegerResourceId(Ljava/lang/String;I)I
    .registers 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "defaultVal"    # I

    .line 221
    :try_start_0
    const-string v0, "com.mediatek.internal.R$integer"

    .line 222
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 221
    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 223
    .local v0, "rCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 224
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 225
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_18} :catch_19

    return v2

    .line 226
    .end local v0    # "rCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_19
    move-exception v0

    .line 227
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot get MTK resource - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkWifiDisplayController"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    return p2
.end method

.method private getMtkSettingsExtGlobalSetting(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "name"    # Ljava/lang/String;

    .line 208
    :try_start_0
    const-string v0, "com.mediatek.provider.MtkSettingsExt$Global"

    .line 209
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 208
    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 210
    .local v0, "rCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 211
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 212
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_19} :catch_1a

    return-object v2

    .line 213
    .end local v0    # "rCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_1a
    move-exception v0

    .line 214
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot get MTK settings - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkWifiDisplayController"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    const-string v1, ""

    return-object v1
.end method

.method private getMtkStringResourceId(Ljava/lang/String;)I
    .registers 6
    .param p1, "name"    # Ljava/lang/String;

    .line 195
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.mediatek.internal.R$string"

    .line 196
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 195
    invoke-static {v1, v0, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 197
    .local v1, "rCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 198
    .local v2, "field":Ljava/lang/reflect/Field;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 199
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_18} :catch_19

    return v0

    .line 200
    .end local v1    # "rCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "field":Ljava/lang/reflect/Field;
    :catch_19
    move-exception v1

    .line 201
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot get MTK resource - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MtkWifiDisplayController"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    return v0
.end method

.method private registerEMObserver()V
    .registers 4

    .line 173
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mContext:Landroid/content/Context;

    .line 174
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 175
    const-string v1, "wfd_display_power_saving_option"

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Lcom/mediatek/server/display/MtkWifiDisplayController;->getMtkIntegerResourceId(Ljava/lang/String;I)I

    move-result v1

    .line 174
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->WFDCONTROLLER_DISPLAY_POWER_SAVING_OPTION:I

    .line 176
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mContext:Landroid/content/Context;

    .line 177
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 178
    const-string v1, "wfd_display_power_saving_delay"

    const/16 v2, 0xa

    invoke-direct {p0, v1, v2}, Lcom/mediatek/server/display/MtkWifiDisplayController;->getMtkIntegerResourceId(Ljava/lang/String;I)I

    move-result v1

    .line 177
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->WFDCONTROLLER_DISPLAY_POWER_SAVING_DELAY:I

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registerObserver() ps:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->WFDCONTROLLER_DISPLAY_POWER_SAVING_OPTION:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",psd:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->WFDCONTROLLER_DISPLAY_POWER_SAVING_DELAY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkWifiDisplayController"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mContext:Landroid/content/Context;

    .line 184
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 185
    const-string v1, "WIFI_DISPLAY_POWER_SAVING_OPTION"

    invoke-direct {p0, v1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->getMtkSettingsExtGlobalSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->WFDCONTROLLER_DISPLAY_POWER_SAVING_OPTION:I

    .line 183
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 187
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mContext:Landroid/content/Context;

    .line 188
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 189
    const-string v1, "WIFI_DISPLAY_POWER_SAVING_DELAY"

    invoke-direct {p0, v1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->getMtkSettingsExtGlobalSetting(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->WFDCONTROLLER_DISPLAY_POWER_SAVING_DELAY:I

    .line 187
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 191
    return-void
.end method


# virtual methods
.method public checkReConnect()V
    .registers 5

    .line 160
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mReConnectDevice:Landroid/net/wifi/p2p/WifiP2pDevice;

    if-eqz v0, :cond_1d

    .line 161
    const-string v0, "MtkWifiDisplayController"

    const-string v1, "requestStartScan() for resolution change."

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mController:Lcom/android/server/display/WifiDisplayController;

    invoke-virtual {v0}, Lcom/android/server/display/WifiDisplayController;->requestStartScan()V

    .line 165
    const/16 v0, 0x1e

    iput v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mReConnection_Timeout_Remain_Seconds:I

    .line 166
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mReConnect:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 168
    :cond_1d
    return-void
.end method

.method public overWriteConfig(Landroid/net/wifi/p2p/WifiP2pConfig;)Landroid/net/wifi/p2p/WifiP2pConfig;
    .registers 6
    .param p1, "oldConfig"    # Landroid/net/wifi/p2p/WifiP2pConfig;

    .line 94
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {v0, p1}, Landroid/net/wifi/p2p/WifiP2pConfig;-><init>(Landroid/net/wifi/p2p/WifiP2pConfig;)V

    .line 96
    .local v0, "config":Landroid/net/wifi/p2p/WifiP2pConfig;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "oldConfig:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkWifiDisplayController"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    sget-object v1, Lcom/mediatek/server/display/MtkWifiDisplayController;->goIntent:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->groupOwnerIntent:I

    .line 102
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "config:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->stopWifiScan(Z)V

    .line 107
    return-object v0
.end method

.method public setWFD(Z)V
    .registers 4
    .param p1, "enable"    # Z

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setWFD(), enable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkWifiDisplayController"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mPowerHalManager:Lcom/mediatek/server/powerhal/PowerHalManager;

    invoke-virtual {v0, p1}, Lcom/mediatek/server/powerhal/PowerHalManager;->setWFD(Z)V

    .line 116
    invoke-virtual {p0, p1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->stopWifiScan(Z)V

    .line 117
    return-void
.end method

.method public stopWifiScan(Z)V
    .registers 4
    .param p1, "ifStop"    # Z

    .line 244
    if-nez p1, :cond_9

    .line 246
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mWifiScanTimerListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 248
    :cond_9
    iget-boolean v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mStopWifiScan:Z

    if-eq v0, p1, :cond_34

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "stopWifiScan(),"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkWifiDisplayController"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mContext:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 252
    .local v0, "wifiManager":Landroid/net/wifi/WifiManager;
    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->allowAutojoinGlobal(Z)V

    .line 253
    iput-boolean p1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController;->mStopWifiScan:Z

    .line 255
    .end local v0    # "wifiManager":Landroid/net/wifi/WifiManager;
    :cond_34
    return-void
.end method
