.class public Lcom/mediatek/powerhalwrapper/PowerHalWrapper;
.super Ljava/lang/Object;
.source "PowerHalWrapper.java"


# static fields
.field private static blacklist AMS_BOOST_ACT_SWITCH:Z = false

.field private static blacklist AMS_BOOST_HOT_LAUNCH:Z = false

.field private static blacklist AMS_BOOST_PACK_SWITCH:Z = false

.field private static blacklist AMS_BOOST_PROCESS_CREATE:Z = false

.field private static blacklist AMS_BOOST_PROCESS_CREATE_BOOST:Z = false

.field private static final blacklist AMS_BOOST_TIME:I = 0x2710

.field private static final blacklist BOOST_PROCESS_CREATE_START:I = 0x1

.field private static final blacklist BOOST_PROCESS_CREATE_STOP:I = 0x0

.field private static final blacklist ENG:Z = true

.field private static blacklist EXT_PEAK_PERF_MODE:Z = false

.field private static final blacklist GAME_LIBS:[Ljava/lang/String;

.field private static final blacklist GMS_GAMES_APP_ID:Ljava/lang/String; = "com.google.android.gms.games.APP_ID"

.field public static final blacklist MAX_NETD_IP_FILTER_COUNT:I = 0x3

.field public static final blacklist MTKPOWER_CMD_GET_POWER_SCN_TYPE:I = 0x69

.field public static final blacklist MTKPOWER_CMD_GET_RILD_CAP:I = 0x28

.field private static final blacklist MTKPOWER_HINT_ACT_SWITCH:I = 0x17

.field private static final blacklist MTKPOWER_HINT_ALWAYS_ENABLE:I = 0xfffffff

.field private static final blacklist MTKPOWER_HINT_APP_ROTATE:I = 0x18

.field private static final blacklist MTKPOWER_HINT_EXT_LAUNCH:I = 0x1e

.field private static final blacklist MTKPOWER_HINT_EXT_LAUNCH_ANIMATION_OFF:I = 0x3c

.field private static final blacklist MTKPOWER_HINT_EXT_LAUNCH_FOR_GAME:I = 0x37

.field private static final blacklist MTKPOWER_HINT_GALLERY_BOOST:I = 0x1a

.field private static final blacklist MTKPOWER_HINT_HOT_LAUNCH:I = 0x40

.field private static final blacklist MTKPOWER_HINT_PACK_SWITCH:I = 0x16

.field private static final blacklist MTKPOWER_HINT_PMS_INSTALL:I = 0x1d

.field private static final blacklist MTKPOWER_HINT_PROCESS_CREATE:I = 0x15

.field private static final blacklist MTKPOWER_HINT_PROCESS_CREATE_BALANCE_MODE_GAME:I = 0x3f

.field private static final blacklist MTKPOWER_HINT_PROCESS_CREATE_PERF_MODE:I = 0x39

.field private static final blacklist MTKPOWER_HINT_PROCESS_CREATE_PERF_MODE_GAME:I = 0x36

.field private static final blacklist MTKPOWER_HINT_WFD:I = 0x1c

.field private static final blacklist MTKPOWER_HINT_WIPHY_SPEED_DL:I = 0x20

.field private static final blacklist MTKPOWER_STATE_DEAD:I = 0x3

.field private static final blacklist MTKPOWER_STATE_DESTORYED:I = 0x2

.field private static final blacklist MTKPOWER_STATE_PAUSED:I = 0x0

.field private static final blacklist MTKPOWER_STATE_RESUMED:I = 0x1

.field private static final blacklist MTKPOWER_STATE_STOPPED:I = 0x4

.field public static final blacklist PERF_RES_NET_MD_CRASH_PID:I = 0x280c300

.field public static final blacklist PERF_RES_NET_WIFI_SMART_PREDICT:I = 0x2804100

.field public static final blacklist PERF_RES_POWERHAL_SCREEN_OFF_STATE:I = 0x3400000

.field public static final blacklist POWER_HIDL_SET_SYS_INFO:I = 0x0

.field public static final blacklist SCN_PERF_LOCK_HINT:I = 0x3

.field public static final blacklist SCN_USER_HINT:I = 0x2

.field public static final blacklist SCREEN_OFF_DISABLE:I = 0x0

.field public static final blacklist SCREEN_OFF_ENABLE:I = 0x1

.field public static final blacklist SCREEN_OFF_WAIT_RESTORE:I = 0x2

.field private static final blacklist SETSYS_CODE_NOTIFY_SMART_LAUNCH_BOOT_INFO:I = 0x1

.field private static final blacklist SETSYS_CODE_NOTIFY_SMART_LAUNCH_BOOT_START_END:I = 0x0

.field private static final blacklist SETSYS_CODE_NOTIFY_SMART_LAUNCH_UNINSTALL_APP:I = 0x2

.field public static final blacklist SETSYS_FOREGROUND_SPORTS:I = 0x3

.field public static final blacklist SETSYS_INTERNET_STATUS:I = 0x5

.field public static final blacklist SETSYS_MANAGEMENT_PERIODIC:I = 0x4

.field public static final blacklist SETSYS_MANAGEMENT_PREDICT:I = 0x1

.field public static final blacklist SETSYS_NETD_BOOSTER_CONFIG:I = 0x12

.field public static final blacklist SETSYS_NETD_CLEAR_FASTPATH_RULES:I = 0x11

.field public static final blacklist SETSYS_NETD_DUPLICATE_PACKET_LINK:I = 0x8

.field public static final blacklist SETSYS_NETD_SET_FASTPATH_BY_LINKINFO:I = 0x10

.field public static final blacklist SETSYS_NETD_SET_FASTPATH_BY_UID:I = 0xf

.field public static final blacklist SETSYS_NETD_STATUS:I = 0x6

.field private static final blacklist SETSYS_NOTIFY_SMART_LAUNCH_ENGINE:I = 0x1b

.field public static final blacklist SETSYS_PACKAGE_VERSION_NAME:I = 0x9

.field public static final blacklist SETSYS_PREDICT_INFO:I = 0x7

.field public static final blacklist SETSYS_SPORTS_APK:I = 0x2

.field private static blacklist SMART_BOOST_ENABLE:Z = false

.field private static final blacklist SMART_LAUNCH_DATA_BOOT_END:I = 0x0

.field private static final blacklist SMART_LAUNCH_DATA_BOOT_START:I = 0x1

.field private static final blacklist SMART_LAUNCH_TYPE_COLD_LAUNCH:I = 0x1

.field private static final blacklist SMART_LAUNCH_TYPE_HOT_LAUNCH:I = 0x3

.field private static final blacklist SMART_LAUNCH_TYPE_WARM_LAUNCH:I = 0x2

.field private static final blacklist TAG:Ljava/lang/String; = "PowerHalWrapper"

.field private static final blacklist USER_DURATION_MAX:I = 0x7530

.field private static blacklist lock:Ljava/lang/Object;

.field private static blacklist mIsColdLaunch:Z

.field private static blacklist mProcessCreatePack:Ljava/lang/String;

.field private static blacklist sAnimationOn:Z

.field private static blacklist sInstance:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

.field private static blacklist sSmartLaunchOn:Z


# instance fields
.field private blacklist AMS_BOOST_PROCESS_CREATE_FOR_GAME:Z

.field private blacklist EXT_LAUNCH_FOR_GAME:Z

.field private final blacklist LAUNCH_VERSION:I

.field private final blacklist LAUNCH_VERSION_1:I

.field private blacklist mLock:Ljava/util/concurrent/locks/Lock;

.field public blacklist scnlist:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/powerhalwrapper/ScnList;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 117
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE:Z

    .line 118
    sput-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE_BOOST:Z

    .line 121
    sput-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PACK_SWITCH:Z

    .line 122
    sput-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_ACT_SWITCH:Z

    .line 123
    sput-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_HOT_LAUNCH:Z

    .line 124
    sput-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->EXT_PEAK_PERF_MODE:Z

    .line 125
    const/4 v1, 0x1

    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sAnimationOn:Z

    .line 126
    sput-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mIsColdLaunch:Z

    .line 127
    sput-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sSmartLaunchOn:Z

    .line 128
    const/4 v1, 0x0

    sput-object v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sInstance:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 129
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->lock:Ljava/lang/Object;

    .line 131
    sput-object v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mProcessCreatePack:Ljava/lang/String;

    .line 136
    const-string v1, "vendor.boostfwk.smartboost.enable"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->SMART_BOOST_ENABLE:Z

    .line 138
    const-string v0, "libunity.so"

    const-string v1, "libhegame.so"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->GAME_LIBS:[Ljava/lang/String;

    .line 214
    const-string v0, "powerhalwrap_jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 215
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 3

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE_FOR_GAME:Z

    .line 120
    iput-boolean v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->EXT_LAUNCH_FOR_GAME:Z

    .line 130
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->scnlist:Ljava/util/List;

    .line 134
    const-string v1, "vendor.boostfwk.launch.version"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->LAUNCH_VERSION:I

    .line 135
    const/4 v0, 0x1

    iput v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->LAUNCH_VERSION_1:I

    .line 209
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mLock:Ljava/util/concurrent/locks/Lock;

    .line 229
    return-void
.end method

.method public static blacklist getInstance()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;
    .registers 2

    .line 218
    const-string v0, "PowerHalWrapper.getInstance"

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 219
    sget-object v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 220
    :try_start_8
    sget-object v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sInstance:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    if-nez v1, :cond_13

    .line 221
    new-instance v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    invoke-direct {v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;-><init>()V

    sput-object v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sInstance:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 223
    :cond_13
    sget-object v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sInstance:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    monitor-exit v0

    return-object v1

    .line 224
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_8 .. :try_end_19} :catchall_17

    throw v1
.end method

.method private blacklist isGameApp(Ljava/lang/String;)Z
    .registers 11
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 712
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    .line 713
    .local v0, "pm":Landroid/content/pm/IPackageManager;
    const/4 v1, 0x0

    .line 715
    .local v1, "isGame":Z
    nop

    .line 716
    :try_start_6
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v2

    .line 715
    const-wide/16 v3, 0x80

    invoke-interface {v0, p1, v3, v4, v2}, Landroid/content/pm/IPackageManager;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 717
    .local v2, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v2, :cond_45

    .line 719
    iget v3, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v4, 0x2000000

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_1b

    .line 721
    const/4 v1, 0x1

    goto :goto_45

    .line 722
    :cond_1b
    iget-object v3, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v3, :cond_2b

    iget-object v3, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v4, "com.google.android.gms.games.APP_ID"

    .line 723
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 724
    const/4 v1, 0x1

    goto :goto_45

    .line 726
    :cond_2b
    sget-object v3, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->GAME_LIBS:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_2f
    if-ge v5, v4, :cond_45

    aget-object v6, v3, v5

    .line 727
    .local v6, "gameLibName":Ljava/lang/String;
    new-instance v7, Ljava/io/File;

    iget-object v8, v2, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-direct {v7, v8, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 728
    .local v7, "file":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_3e} :catch_46

    if-eqz v8, :cond_42

    .line 729
    const/4 v1, 0x1

    .line 730
    goto :goto_45

    .line 726
    .end local v6    # "gameLibName":Ljava/lang/String;
    .end local v7    # "file":Ljava/io/File;
    :cond_42
    add-int/lit8 v5, v5, 0x1

    goto :goto_2f

    .line 737
    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    :cond_45
    :goto_45
    goto :goto_5f

    .line 735
    :catch_46
    move-exception v2

    .line 736
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "judge exception :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PowerHalWrapper"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 738
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_5f
    return v1
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p0, "info"    # Ljava/lang/String;

    .line 742
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PowerHalWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    return-void
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "info"    # Ljava/lang/String;

    .line 747
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PowerHalWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 748
    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "info"    # Ljava/lang/String;

    .line 751
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ERR: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PowerHalWrapper"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 752
    return-void
.end method

.method public static native blacklist nativeGameModeEnable(II)I
.end method

.method public static native blacklist nativeMtkCusPowerHint(II)I
.end method

.method public static native blacklist nativeMtkPowerHint(II)I
.end method

.method public static native blacklist nativeNotifyAppState(Ljava/lang/String;Ljava/lang/String;IIII)I
.end method

.method public static native blacklist nativeNotifyFrame(Ljava/lang/String;IIIIJI)I
.end method

.method public static native blacklist nativeNotifySbeRescue(IIIIJJ)I
.end method

.method public static native blacklist nativePerfCusLockHint(II)I
.end method

.method public static varargs native blacklist nativePerfLockAcq(II[I)I
.end method

.method public static native blacklist nativePerfLockRel(I)I
.end method

.method public static native blacklist nativeQuerySysInfo(II)I
.end method

.method public static native blacklist nativeScnConfig(IIIIII)I
.end method

.method public static native blacklist nativeScnDisable(I)I
.end method

.method public static native blacklist nativeScnEnable(II)I
.end method

.method public static native blacklist nativeScnReg()I
.end method

.method public static native blacklist nativeScnUltraCfg(IIIIII)I
.end method

.method public static native blacklist nativeScnUnreg(I)I
.end method

.method public static native blacklist nativeSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I
.end method

.method public static native blacklist nativeSetSysInfo(Ljava/lang/String;I)I
.end method

.method public static native blacklist nativeSetSysInfoAsync(Ljava/lang/String;I)I
.end method


# virtual methods
.method public blacklist NotifyAppCrash(IILjava/lang/String;)V
    .registers 15
    .param p1, "pid"    # I
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;

    .line 406
    const/4 v0, 0x0

    .local v0, "found":I
    const/4 v1, -0x1

    .line 408
    .local v1, "type":I
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    .line 411
    .local v2, "myPid":I
    if-ne v2, p1, :cond_33

    .line 412
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<NotifyAppCrash> pack:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ,pid:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " == myPid:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 413
    return-void

    .line 417
    :cond_33
    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {p1, p3, v3, v4}, Lcom/mediatek/scnmodule/ScnModule;->notifyAppisGame(ILjava/lang/String;Ljava/lang/String;I)Z

    .line 418
    const/4 v9, 0x3

    move-object v5, p3

    move-object v6, p3

    move v7, p1

    move v8, p1

    move v10, p2

    invoke-static/range {v5 .. v10}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeNotifyAppState(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 420
    iget-object v3, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 422
    iget-object v3, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->scnlist:Ljava/util/List;

    if-eqz v3, :cond_ad

    iget-object v3, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->scnlist:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_ad

    .line 423
    iget-object v3, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->scnlist:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 424
    .local v3, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/mediatek/powerhalwrapper/ScnList;>;"
    :goto_58
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ad

    .line 425
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mediatek/powerhalwrapper/ScnList;

    .line 426
    .local v4, "item":Lcom/mediatek/powerhalwrapper/ScnList;
    invoke-virtual {v4}, Lcom/mediatek/powerhalwrapper/ScnList;->getpid()I

    move-result v5

    if-ne v5, p1, :cond_ac

    .line 427
    invoke-virtual {v4}, Lcom/mediatek/powerhalwrapper/ScnList;->gethandle()I

    move-result v5

    invoke-static {v5}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativePerfLockRel(I)I

    .line 428
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "<NotifyAppCrash> pid:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Lcom/mediatek/powerhalwrapper/ScnList;->getpid()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " uid:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 429
    invoke-virtual {v4}, Lcom/mediatek/powerhalwrapper/ScnList;->getuid()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " handle:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Lcom/mediatek/powerhalwrapper/ScnList;->gethandle()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 428
    invoke-static {v5}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 430
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    .line 431
    add-int/lit8 v0, v0, 0x1

    .line 433
    .end local v4    # "item":Lcom/mediatek/powerhalwrapper/ScnList;
    :cond_ac
    goto :goto_58

    .line 435
    .end local v3    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/mediatek/powerhalwrapper/ScnList;>;"
    :cond_ad
    iget-object v3, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 436
    return-void
.end method

.method public blacklist UpdateManagementPkt(ILjava/lang/String;)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "packet"    # Ljava/lang/String;

    .line 339
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<UpdateManagementPkt> type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", packet:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->logd(Ljava/lang/String;)V

    .line 341
    sparse-switch p1, :sswitch_data_30

    goto :goto_2e

    .line 348
    :sswitch_24
    const/4 v0, 0x4

    invoke-static {p2, v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeSetSysInfo(Ljava/lang/String;I)I

    .line 349
    goto :goto_2e

    .line 344
    :sswitch_29
    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeSetSysInfo(Ljava/lang/String;I)I

    .line 345
    nop

    .line 354
    :goto_2e
    return-void

    nop

    :sswitch_data_30
    .sparse-switch
        0x1 -> :sswitch_29
        0x4 -> :sswitch_24
    .end sparse-switch
.end method

.method public blacklist amsBoostNotify(ILjava/lang/String;Ljava/lang/String;III)V
    .registers 13
    .param p1, "pid"    # I
    .param p2, "activityName"    # Ljava/lang/String;
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "activityId"    # I
    .param p5, "uid"    # I
    .param p6, "state"    # I

    .line 681
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "amsBoostNotify pid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",activity:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mProcessCreatePack"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mProcessCreatePack:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 683
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 685
    invoke-static {p1, p3, p2, p6}, Lcom/mediatek/scnmodule/ScnModule;->notifyAppisGame(ILjava/lang/String;Ljava/lang/String;I)Z

    .line 686
    move-object v0, p3

    move-object v1, p2

    move v2, p1

    move v3, p4

    move v4, p6

    move v5, p5

    invoke-static/range {v0 .. v5}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeNotifyAppState(Ljava/lang/String;Ljava/lang/String;IIII)I

    .line 689
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "amsBoostNotify AMS_BOOST_PROCESS_CREATE_BOOST:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE_BOOST:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 690
    sget-object v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mProcessCreatePack:Ljava/lang/String;

    if-eqz v0, :cond_88

    if-eqz p3, :cond_88

    .line 691
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE_BOOST:Z

    if-eqz v0, :cond_88

    sget-object v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mProcessCreatePack:Ljava/lang/String;

    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_88

    const/4 v0, 0x1

    if-ne p6, v0, :cond_88

    .line 694
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE_BOOST:Z

    .line 697
    :cond_88
    return-void
.end method

.method public blacklist amsBoostProcessCreate(Ljava/lang/String;Ljava/lang/String;)V
    .registers 13
    .param p1, "hostingType"    # Ljava/lang/String;
    .param p2, "packageName"    # Ljava/lang/String;

    .line 498
    if-eqz p1, :cond_83

    const-string v0, "activity"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_83

    .line 499
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "amsBoostProcessCreate package:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 501
    const-wide/16 v2, 0x40

    const-string v0, "amPerfBoost"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 502
    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE_BOOST:Z

    .line 503
    sput-object p2, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mProcessCreatePack:Ljava/lang/String;

    .line 506
    const/16 v0, 0x1e

    invoke-static {v0, v4}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 508
    iget v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->LAUNCH_VERSION:I

    const/16 v2, 0x15

    const/16 v3, 0x2710

    if-lt v0, v1, :cond_7e

    .line 509
    iget-boolean v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->EXT_LAUNCH_FOR_GAME:Z

    if-eqz v0, :cond_45

    .line 510
    iput-boolean v4, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->EXT_LAUNCH_FOR_GAME:Z

    .line 511
    const/16 v0, 0x37

    invoke-static {v0, v4}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 514
    :cond_45
    invoke-direct {p0, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->isGameApp(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 515
    iput-boolean v1, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE_FOR_GAME:Z

    .line 516
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sAnimationOn:Z

    if-eqz v0, :cond_57

    .line 517
    const/16 v0, 0x3f

    invoke-static {v0, v3}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    goto :goto_83

    .line 520
    :cond_57
    const/16 v0, 0x36

    invoke-static {v0, v3}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    goto :goto_83

    .line 524
    :cond_5d
    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE:Z

    .line 525
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sAnimationOn:Z

    if-eqz v0, :cond_78

    .line 526
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->SMART_BOOST_ENABLE:Z

    if-eqz v0, :cond_74

    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sSmartLaunchOn:Z

    if-eqz v0, :cond_74

    .line 527
    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v4, p0

    move-object v5, p2

    invoke-virtual/range {v4 .. v9}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->amsNotifyAppLaunchInfoWithStartOrEnd(Ljava/lang/String;IIII)V

    .line 531
    :cond_74
    invoke-static {v2, v3}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    goto :goto_83

    .line 533
    :cond_78
    const/16 v0, 0x39

    invoke-static {v0, v3}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    goto :goto_83

    .line 538
    :cond_7e
    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE:Z

    .line 539
    invoke-static {v2, v3}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 542
    :cond_83
    :goto_83
    return-void
.end method

.method public blacklist amsBoostResume(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V
    .registers 8
    .param p1, "lastResumedPackageName"    # Ljava/lang/String;
    .param p2, "nextResumedPackageName"    # Ljava/lang/String;
    .param p3, "hasAttachedToProcess"    # Ljava/lang/Boolean;

    .line 457
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<amsBoostResume> last:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", next:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "hasATProcess:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 461
    const-wide/16 v0, 0x40

    const-string v2, "amPerfBoost"

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 463
    const/16 v0, 0x1e

    invoke-static {v0, v3}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 464
    iget-boolean v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->EXT_LAUNCH_FOR_GAME:Z

    if-eqz v0, :cond_42

    .line 465
    iput-boolean v3, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->EXT_LAUNCH_FOR_GAME:Z

    .line 466
    const/16 v0, 0x37

    invoke-static {v0, v3}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 469
    :cond_42
    const/16 v0, 0x2710

    const/4 v1, 0x1

    if-eqz p1, :cond_72

    .line 470
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4e

    goto :goto_72

    .line 486
    :cond_4e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " mIsColdLaunch :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v3, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mIsColdLaunch:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 487
    sget-boolean v2, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mIsColdLaunch:Z

    if-nez v2, :cond_8d

    .line 488
    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_ACT_SWITCH:Z

    .line 491
    const/16 v1, 0x17

    .line 492
    .local v1, "hint":I
    invoke-static {v1, v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    goto :goto_8d

    .line 471
    .end local v1    # "hint":I
    :cond_72
    :goto_72
    iget v2, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->LAUNCH_VERSION:I

    if-lt v2, v1, :cond_86

    .line 472
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_81

    .line 473
    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_HOT_LAUNCH:Z

    .line 474
    const/16 v1, 0x40

    .restart local v1    # "hint":I
    goto :goto_8a

    .line 476
    .end local v1    # "hint":I
    :cond_81
    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PACK_SWITCH:Z

    .line 477
    const/16 v1, 0x16

    .restart local v1    # "hint":I
    goto :goto_8a

    .line 480
    .end local v1    # "hint":I
    :cond_86
    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PACK_SWITCH:Z

    .line 482
    const/16 v1, 0x16

    .line 484
    .restart local v1    # "hint":I
    :goto_8a
    invoke-static {v1, v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 495
    .end local v1    # "hint":I
    :cond_8d
    :goto_8d
    return-void
.end method

.method public blacklist amsBoostStop()V
    .registers 5

    .line 545
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "amsBoostStop AMS_BOOST_PACK_SWITCH:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PACK_SWITCH:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", AMS_BOOST_ACT_SWITCH:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_ACT_SWITCH:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", AMS_BOOST_PROCESS_CREATE:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", AMS_BOOST_PROCESS_CREATE_FOR_GAME:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE_FOR_GAME:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", AMS_BOOST_HOT_LAUNCH:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_HOT_LAUNCH:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 551
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PACK_SWITCH:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_54

    .line 552
    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PACK_SWITCH:Z

    .line 553
    const/16 v0, 0x16

    .line 554
    .local v0, "hint":I
    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 557
    .end local v0    # "hint":I
    :cond_54
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_ACT_SWITCH:Z

    if-eqz v0, :cond_5f

    .line 558
    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_ACT_SWITCH:Z

    .line 559
    const/16 v0, 0x17

    .line 560
    .restart local v0    # "hint":I
    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 563
    .end local v0    # "hint":I
    :cond_5f
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_HOT_LAUNCH:Z

    if-eqz v0, :cond_6a

    .line 564
    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_HOT_LAUNCH:Z

    .line 565
    const/16 v0, 0x40

    .line 566
    .restart local v0    # "hint":I
    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 569
    .end local v0    # "hint":I
    :cond_6a
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_83

    .line 570
    sput-boolean v1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE:Z

    .line 571
    const/16 v0, 0x15

    .line 572
    .restart local v0    # "hint":I
    iget v3, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->LAUNCH_VERSION:I

    if-lt v3, v2, :cond_80

    .line 573
    sget-boolean v3, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sAnimationOn:Z

    if-eqz v3, :cond_7e

    .line 574
    const/16 v0, 0x15

    goto :goto_80

    .line 576
    :cond_7e
    const/16 v0, 0x39

    .line 579
    :cond_80
    :goto_80
    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 582
    .end local v0    # "hint":I
    :cond_83
    iget-boolean v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE_FOR_GAME:Z

    if-eqz v0, :cond_9a

    .line 583
    iput-boolean v1, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE_FOR_GAME:Z

    .line 584
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sAnimationOn:Z

    if-eqz v0, :cond_93

    .line 585
    const/16 v0, 0x3f

    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    goto :goto_98

    .line 587
    :cond_93
    const/16 v0, 0x36

    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 589
    :goto_98
    iput-boolean v2, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->EXT_LAUNCH_FOR_GAME:Z

    .line 592
    :cond_9a
    const-wide/16 v2, 0x40

    const-string v0, "amPerfBoost"

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 593
    return-void
.end method

.method public blacklist amsNotifyAppLaunchInfoWithStartOrEnd(Ljava/lang/String;IIII)V
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "Origin"    # I
    .param p3, "launchType"    # I
    .param p4, "data"    # I
    .param p5, "animationTime"    # I

    .line 627
    iget v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->LAUNCH_VERSION:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_74

    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->SMART_BOOST_ENABLE:Z

    if-nez v0, :cond_a

    goto :goto_74

    .line 629
    :cond_a
    if-nez p1, :cond_d

    .line 630
    return-void

    .line 631
    :cond_d
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sAnimationOn:Z

    if-eqz v0, :cond_73

    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sSmartLaunchOn:Z

    if-nez v0, :cond_16

    goto :goto_73

    .line 634
    :cond_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Code:0,Package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",Origin:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",LaunchType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",Data:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",AnimTime:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 641
    .local v0, "packageinfo":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "amsNotifyAppLaunchInfoWithStartOrEnd info: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 643
    const/16 v1, 0x1b

    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeSetSysInfoAsync(Ljava/lang/String;I)I

    .line 644
    return-void

    .line 632
    .end local v0    # "packageinfo":Ljava/lang/String;
    :cond_73
    :goto_73
    return-void

    .line 628
    :cond_74
    :goto_74
    return-void
.end method

.method public blacklist amsNotifyPackageTTID(Ljava/lang/String;II)V
    .registers 12
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "time"    # I
    .param p3, "type"    # I

    .line 651
    iget v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->LAUNCH_VERSION:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_89

    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->SMART_BOOST_ENABLE:Z

    if-nez v0, :cond_b

    goto/16 :goto_89

    .line 653
    :cond_b
    if-nez p1, :cond_e

    .line 654
    return-void

    .line 655
    :cond_e
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sAnimationOn:Z

    if-eqz v0, :cond_88

    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sSmartLaunchOn:Z

    if-nez v0, :cond_17

    goto :goto_88

    .line 658
    :cond_17
    sget-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->AMS_BOOST_PROCESS_CREATE:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    .line 659
    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v3, "processCreatBoostStop"

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->amsNotifyAppLaunchInfoWithStartOrEnd(Ljava/lang/String;IIII)V

    .line 662
    const/16 v0, 0x15

    .line 663
    .local v0, "hint":I
    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 666
    .end local v0    # "hint":I
    :cond_2b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Code:1,Package:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",Origin:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",LaunchType:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",Data:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",AnimTime:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 673
    .local v0, "packageinfo":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "amsNotifyPackageTTID packageNameinfo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 675
    const/16 v1, 0x1b

    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeSetSysInfoAsync(Ljava/lang/String;I)I

    .line 676
    return-void

    .line 656
    .end local v0    # "packageinfo":Ljava/lang/String;
    :cond_88
    :goto_88
    return-void

    .line 652
    :cond_89
    :goto_89
    return-void
.end method

.method public blacklist galleryBoostEnable(I)V
    .registers 4
    .param p1, "timeoutMs"    # I

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<galleryBoostEnable> do boost with "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 378
    const/16 v0, 0x1a

    invoke-static {v0, p1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 379
    return-void
.end method

.method public blacklist getCpuCap()V
    .registers 2

    .line 323
    const-string v0, "getCpuCap"

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 324
    return-void
.end method

.method public blacklist getCpuRTInfo()V
    .registers 2

    .line 335
    const-string v0, "mCpuRTInfo"

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 336
    return-void
.end method

.method public blacklist getGpuCap()V
    .registers 2

    .line 327
    const-string v0, "mGpuCap"

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 328
    return-void
.end method

.method public blacklist getGpuRTInfo()V
    .registers 2

    .line 331
    const-string v0, "getGpuCap"

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 332
    return-void
.end method

.method public blacklist getRildCap(I)Z
    .registers 4
    .param p1, "uid"    # I

    .line 439
    const/16 v0, 0x28

    invoke-static {v0, p1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeQuerySysInfo(II)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    .line 440
    return v1

    .line 442
    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist mtkCusPowerHint(II)V
    .registers 3
    .param p1, "hint"    # I
    .param p2, "data"    # I

    .line 236
    invoke-static {p1, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkCusPowerHint(II)I

    .line 237
    return-void
.end method

.method public blacklist mtkGameModeEnable(II)V
    .registers 5
    .param p1, "enable"    # I
    .param p2, "pid"    # I

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<mtkGameModeEnable> enable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 373
    invoke-static {p1, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeGameModeEnable(II)I

    .line 374
    return-void
.end method

.method public blacklist mtkNotifyFrame(ILjava/lang/String;IIIJI)I
    .registers 17
    .param p1, "depMode"    # I
    .param p2, "depName"    # Ljava/lang/String;
    .param p3, "num"    # I
    .param p4, "tid"    # I
    .param p5, "begin"    # I
    .param p6, "frameId"    # J
    .param p8, "frameFlags"    # I

    .line 250
    move-object v0, p2

    move v1, p1

    move v2, p3

    move v3, p4

    move v4, p5

    move-wide v5, p6

    move/from16 v7, p8

    invoke-static/range {v0 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeNotifyFrame(Ljava/lang/String;IIIIJI)I

    move-result v0

    return v0
.end method

.method public blacklist mtkNotifySbeRescue(IIIIJJ)V
    .registers 9
    .param p1, "tid"    # I
    .param p2, "start"    # I
    .param p3, "enhance"    # I
    .param p4, "rescueType"    # I
    .param p5, "rescueTarget"    # J
    .param p7, "frameId"    # J

    .line 245
    invoke-static/range {p1 .. p8}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeNotifySbeRescue(IIIIJJ)I

    .line 246
    return-void
.end method

.method public blacklist mtkNotifySbeRescue(IIIJ)V
    .registers 14
    .param p1, "tid"    # I
    .param p2, "start"    # I
    .param p3, "enhance"    # I
    .param p4, "frameId"    # J

    .line 240
    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move v0, p1

    move v1, p2

    move v2, p3

    move-wide v6, p4

    invoke-static/range {v0 .. v7}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeNotifySbeRescue(IIIIJJ)I

    .line 241
    return-void
.end method

.method public blacklist mtkPowerHint(II)V
    .registers 3
    .param p1, "hint"    # I
    .param p2, "data"    # I

    .line 232
    invoke-static {p1, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 233
    return-void
.end method

.method public blacklist mtkSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I
    .registers 8
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "specificName"    # Ljava/lang/String;
    .param p3, "num"    # I
    .param p4, "pid"    # I
    .param p5, "mask"    # I
    .param p6, "start"    # I

    .line 255
    invoke-static/range {p1 .. p6}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeSetSbePolicy(Ljava/lang/String;Ljava/lang/String;IIII)I

    move-result v0

    return v0
.end method

.method public blacklist notifyAppUninstall(Ljava/lang/String;)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;

    .line 599
    iget v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->LAUNCH_VERSION:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_6

    .line 600
    return-void

    .line 602
    :cond_6
    if-nez p1, :cond_9

    .line 603
    return-void

    .line 605
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Code:2,Package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",Origin:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",LaunchType:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",Data:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",AnimTime:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 612
    .local v0, "packageinfo":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "amsNotifyPackageName packageNameinfo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 613
    const/16 v1, 0x1b

    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeSetSysInfoAsync(Ljava/lang/String;I)I

    .line 614
    return-void
.end method

.method public blacklist notifyColdLaunchState(Ljava/lang/Boolean;)V
    .registers 3
    .param p1, "isBeginColdLaunch"    # Ljava/lang/Boolean;

    .line 618
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mIsColdLaunch:Z

    .line 619
    return-void
.end method

.method public blacklist onNotifyAnimationStatus(Z)V
    .registers 2
    .param p1, "isOn"    # Z

    .line 701
    sput-boolean p1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sAnimationOn:Z

    .line 702
    return-void
.end method

.method public blacklist onNotifySmartLaunchBoostStatus(Z)V
    .registers 2
    .param p1, "isOn"    # Z

    .line 706
    sput-boolean p1, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->sSmartLaunchOn:Z

    .line 707
    return-void
.end method

.method public blacklist perfCusLockHint(II)I
    .registers 4
    .param p1, "hint"    # I
    .param p2, "duration"    # I

    .line 287
    invoke-static {p1, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativePerfCusLockHint(II)I

    move-result v0

    return v0
.end method

.method public varargs blacklist perfLockAcquire(II[I)I
    .registers 9
    .param p1, "handle"    # I
    .param p2, "duration"    # I
    .param p3, "list"    # [I

    .line 260
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    .line 261
    .local v0, "pid":I
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 262
    .local v1, "uid":I
    invoke-static {p1, p2, p3}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativePerfLockAcq(II[I)I

    move-result v2

    .line 263
    .local v2, "new_hdl":I
    if-lez v2, :cond_2a

    if-eq v2, p1, :cond_2a

    const/16 v3, 0x7530

    if-gt p2, v3, :cond_16

    if-nez p2, :cond_2a

    .line 264
    :cond_16
    iget-object v3, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 265
    new-instance v3, Lcom/mediatek/powerhalwrapper/ScnList;

    invoke-direct {v3, v2, v0, v1}, Lcom/mediatek/powerhalwrapper/ScnList;-><init>(III)V

    .line 266
    .local v3, "user":Lcom/mediatek/powerhalwrapper/ScnList;
    iget-object v4, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->scnlist:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 267
    iget-object v4, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 269
    .end local v3    # "user":Lcom/mediatek/powerhalwrapper/ScnList;
    :cond_2a
    return v2
.end method

.method public blacklist perfLockRelease(I)V
    .registers 5
    .param p1, "handle"    # I

    .line 273
    iget-object v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 274
    iget-object v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->scnlist:Ljava/util/List;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->scnlist:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2d

    .line 275
    iget-object v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->scnlist:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 276
    .local v0, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/mediatek/powerhalwrapper/ScnList;>;"
    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 277
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/powerhalwrapper/ScnList;

    .line 278
    .local v1, "item":Lcom/mediatek/powerhalwrapper/ScnList;
    invoke-virtual {v1}, Lcom/mediatek/powerhalwrapper/ScnList;->gethandle()I

    move-result v2

    if-ne v2, p1, :cond_2c

    .line 279
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 280
    .end local v1    # "item":Lcom/mediatek/powerhalwrapper/ScnList;
    :cond_2c
    goto :goto_17

    .line 282
    .end local v0    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/mediatek/powerhalwrapper/ScnList;>;"
    :cond_2d
    iget-object v0, p0, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->mLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 283
    invoke-static {p1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativePerfLockRel(I)I

    .line 284
    return-void
.end method

.method public blacklist querySysInfo(II)I
    .registers 5
    .param p1, "cmd"    # I
    .param p2, "param"    # I

    .line 367
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<querySysInfo> cmd:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " param:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->logd(Ljava/lang/String;)V

    .line 368
    invoke-static {p1, p2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeQuerySysInfo(II)I

    move-result v0

    return v0
.end method

.method public blacklist scnConfig(IIIIII)I
    .registers 8
    .param p1, "hdl"    # I
    .param p2, "cmd"    # I
    .param p3, "param_1"    # I
    .param p4, "param_2"    # I
    .param p5, "param_3"    # I
    .param p6, "param_4"    # I

    .line 297
    const-string v0, "scnConfig not support!!!"

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->loge(Ljava/lang/String;)V

    .line 298
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist scnDisable(I)I
    .registers 3
    .param p1, "hdl"    # I

    .line 312
    const-string v0, "scnDisable not support!!!"

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->loge(Ljava/lang/String;)V

    .line 313
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist scnEnable(II)I
    .registers 4
    .param p1, "hdl"    # I
    .param p2, "timeout"    # I

    .line 307
    const-string v0, "scnEnable not support!!!"

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->loge(Ljava/lang/String;)V

    .line 308
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist scnReg()I
    .registers 2

    .line 291
    const-string v0, "scnReg not support!!!"

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->loge(Ljava/lang/String;)V

    .line 292
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist scnUltraCfg(IIIIII)I
    .registers 8
    .param p1, "hdl"    # I
    .param p2, "ultracmd"    # I
    .param p3, "param_1"    # I
    .param p4, "param_2"    # I
    .param p5, "param_3"    # I
    .param p6, "param_4"    # I

    .line 318
    const-string v0, "scnUltraCfg not support!!!"

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->loge(Ljava/lang/String;)V

    .line 319
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist scnUnreg(I)I
    .registers 3
    .param p1, "hdl"    # I

    .line 302
    const-string v0, "scnUnreg not support!!!"

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->loge(Ljava/lang/String;)V

    .line 303
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist setInstallationBoost(Z)V
    .registers 4
    .param p1, "enable"    # Z

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<setInstallationBoost> enable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 447
    const/16 v0, 0x1d

    if-eqz p1, :cond_20

    .line 448
    const/16 v1, 0x3a98

    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    goto :goto_24

    .line 450
    :cond_20
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 451
    :goto_24
    return-void
.end method

.method public blacklist setRotationBoost(I)V
    .registers 4
    .param p1, "boostTime"    # I

    .line 382
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<setRotation> do boost with "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 383
    const/16 v0, 0x18

    invoke-static {v0, p1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 384
    return-void
.end method

.method public blacklist setSpeedDownload(I)V
    .registers 4
    .param p1, "timeoutMs"    # I

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<setSpeedDownload> do boost with "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 388
    const/16 v0, 0x20

    invoke-static {v0, p1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 389
    return-void
.end method

.method public blacklist setSportsApk(Ljava/lang/String;)V
    .registers 4
    .param p1, "pack"    # Ljava/lang/String;

    .line 401
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<setSportsApk> pack:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 402
    const/4 v0, 0x2

    invoke-static {p1, v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeSetSysInfo(Ljava/lang/String;I)I

    .line 403
    return-void
.end method

.method public blacklist setSysInfo(ILjava/lang/String;)I
    .registers 4
    .param p1, "type"    # I
    .param p2, "data"    # Ljava/lang/String;

    .line 358
    invoke-static {p2, p1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeSetSysInfo(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public blacklist setSysInfoAsync(ILjava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "data"    # Ljava/lang/String;

    .line 363
    invoke-static {p2, p1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeSetSysInfoAsync(Ljava/lang/String;I)I

    .line 364
    return-void
.end method

.method public blacklist setWFD(Z)V
    .registers 4
    .param p1, "enable"    # Z

    .line 392
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<setWFD> enable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->log(Ljava/lang/String;)V

    .line 393
    const/16 v0, 0x1c

    if-eqz p1, :cond_21

    .line 394
    const v1, 0xfffffff

    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    goto :goto_25

    .line 397
    :cond_21
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->nativeMtkPowerHint(II)I

    .line 398
    :goto_25
    return-void
.end method
