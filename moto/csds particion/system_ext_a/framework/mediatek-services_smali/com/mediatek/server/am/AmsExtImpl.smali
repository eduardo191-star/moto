.class public Lcom/mediatek/server/am/AmsExtImpl;
.super Lcom/mediatek/server/am/AmsExt;
.source "AmsExtImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/server/am/AmsExtImpl$SettingsOberver;
    }
.end annotation


# static fields
.field public static final MTKPOWER_STATE_DEAD:I = 0x3

.field public static final MTKPOWER_STATE_PAUSED:I = 0x0

.field public static final MTKPOWER_STATE_RESUMED:I = 0x1

.field private static SMART_BOOST_ENABLE:Z = false

.field private static final TAG:Ljava/lang/String; = "AmsExtImpl"

.field public static sClassLoader:Ldalvik/system/PathClassLoader;


# instance fields
.field private final LAUNCHER_MAINACTIVITYNAME:Ljava/lang/String;

.field private final LAUNCH_VERSION:I

.field private final LAUNCH_VERSION_1:I

.field private final amsLogProp:Ljava/lang/String;

.field exceptionLog:Lcom/mediatek/aee/ExceptionLog;

.field private isDebug:Z

.field private isDuraSpeedSupport:Z

.field private mAalUtils:Lcom/mediatek/amsAal/AalUtils;

.field private mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

.field private mAnimationOn:Z

.field private mContext:Landroid/content/Context;

.field private mDexOptExt:Lcom/mediatek/dx/DexOptExt;

.field private mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

.field private mLastdActivity:Lcom/android/server/wm/ActivityRecord;

.field private mMBrainNotifyWrapper:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

.field private mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

.field private mPm:Landroid/content/pm/PackageManager;

.field public mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

.field private mProcessNamesField:Ljava/lang/reflect/Field;

.field private mResumedActivity:Lcom/android/server/wm/ActivityRecord;

.field private mSettingsOberver:Lcom/mediatek/server/am/AmsExtImpl$SettingsOberver;

.field private mStartProcessMethod:Ljava/lang/reflect/Method;

.field private mSuppressAction:Lcom/mediatek/duraspeed/suppress/ISuppressAction;

.field private misFloatWindow:Z

.field private misMultiWindow:Z


# direct methods
.method static bridge synthetic -$$Nest$monNotifyAnimationStatus(Lcom/mediatek/server/am/AmsExtImpl;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/server/am/AmsExtImpl;->onNotifyAnimationStatus()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 185
    const-string v0, "vendor.boostfwk.smartboost.enable"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/server/am/AmsExtImpl;->SMART_BOOST_ENABLE:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 8

    .line 232
    invoke-direct {p0}, Lcom/mediatek/server/am/AmsExt;-><init>()V

    .line 177
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    .line 178
    iput-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAnimationOn:Z

    .line 180
    nop

    .line 181
    const-string v1, "persist.vendor.duraspeed.support"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDuraSpeedSupport:Z

    .line 183
    const-string v1, "vendor.boostfwk.launch.version"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->LAUNCH_VERSION:I

    .line 184
    const/4 v1, 0x1

    iput v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->LAUNCH_VERSION_1:I

    .line 187
    new-instance v1, Lcom/mediatek/server/am/AmsExtImpl$SettingsOberver;

    invoke-direct {v1, p0}, Lcom/mediatek/server/am/AmsExtImpl$SettingsOberver;-><init>(Lcom/mediatek/server/am/AmsExtImpl;)V

    iput-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mSettingsOberver:Lcom/mediatek/server/am/AmsExtImpl$SettingsOberver;

    .line 190
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    .line 196
    iput-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    .line 212
    iput-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->misMultiWindow:Z

    .line 213
    iput-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->misFloatWindow:Z

    .line 215
    const-string v3, "com.android.launcher3.uioverrides.QuickstepLauncher"

    iput-object v3, p0, Lcom/mediatek/server/am/AmsExtImpl;->LAUNCHER_MAINACTIVITYNAME:Ljava/lang/String;

    .line 218
    const-string v3, "persist.vendor.sys.activitylog"

    iput-object v3, p0, Lcom/mediatek/server/am/AmsExtImpl;->amsLogProp:Ljava/lang/String;

    .line 220
    iput-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->exceptionLog:Lcom/mediatek/aee/ExceptionLog;

    .line 225
    iput-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mMBrainNotifyWrapper:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    .line 234
    const-string v1, "ro.vendor.have_aee_feature"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 235
    invoke-static {}, Lcom/mediatek/aee/ExceptionLog;->getInstance()Lcom/mediatek/aee/ExceptionLog;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->exceptionLog:Lcom/mediatek/aee/ExceptionLog;

    .line 239
    :cond_50
    new-instance v1, Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    invoke-direct {v1}, Lcom/mediatek/server/powerhal/PowerHalManagerImpl;-><init>()V

    iput-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    .line 240
    invoke-static {}, Lcom/mediatek/dx/DexOptExtFactory;->getInstance()Lcom/mediatek/dx/DexOptExtFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/dx/DexOptExtFactory;->makeDexOpExt()Lcom/mediatek/dx/DexOptExt;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDexOptExt:Lcom/mediatek/dx/DexOptExt;

    .line 242
    iget-boolean v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDuraSpeedSupport:Z

    if-eqz v1, :cond_b2

    .line 243
    const-string v1, "com.mediatek.duraspeed.manager.DuraSpeedService"

    .line 244
    .local v1, "className1":Ljava/lang/String;
    const-string v2, "com.mediatek.duraspeed.suppress.SuppressAction"

    .line 245
    .local v2, "className2":Ljava/lang/String;
    const-string v3, "/system_ext/framework/duraspeed.jar"

    .line 246
    .local v3, "classPackage":Ljava/lang/String;
    const/4 v4, 0x0

    .line 248
    .local v4, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_6c
    new-instance v5, Ldalvik/system/PathClassLoader;

    const-class v6, Lcom/mediatek/server/am/AmsExtImpl;

    invoke-virtual {v6}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    invoke-direct {v5, v3, v6}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    sput-object v5, Lcom/mediatek/server/am/AmsExtImpl;->sClassLoader:Ldalvik/system/PathClassLoader;

    .line 249
    sget-object v5, Lcom/mediatek/server/am/AmsExtImpl;->sClassLoader:Ldalvik/system/PathClassLoader;

    invoke-static {v1, v0, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    move-object v4, v5

    .line 250
    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    new-array v6, v0, [Ljava/lang/Object;

    invoke-virtual {v5, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    iput-object v5, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    .line 252
    sget-object v5, Lcom/mediatek/server/am/AmsExtImpl;->sClassLoader:Ldalvik/system/PathClassLoader;

    invoke-static {v2, v0, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    move-object v4, v5

    .line 253
    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v5

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v5, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediatek/duraspeed/suppress/ISuppressAction;

    iput-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mSuppressAction:Lcom/mediatek/duraspeed/suppress/ISuppressAction;
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_a7} :catch_a8

    .line 256
    goto :goto_b2

    .line 254
    :catch_a8
    move-exception v0

    .line 255
    .local v0, "e":Ljava/lang/Exception;
    const-string v5, "AmsExtImpl"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "className1":Ljava/lang/String;
    .end local v2    # "className2":Ljava/lang/String;
    .end local v3    # "classPackage":Ljava/lang/String;
    .end local v4    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_b2
    :goto_b2
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    if-nez v0, :cond_c2

    invoke-static {}, Lcom/mediatek/amsAal/AalUtils;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_c2

    .line 261
    invoke-static {}, Lcom/mediatek/amsAal/AalUtils;->getInstance()Lcom/mediatek/amsAal/AalUtils;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    .line 265
    :cond_c2
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mMBrainNotifyWrapper:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    if-nez v0, :cond_cc

    .line 266
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->getInstance()Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mMBrainNotifyWrapper:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    .line 268
    :cond_cc
    return-void
.end method

.method private enableAmsLog(ZLjava/util/ArrayList;)V
    .registers 8
    .param p1, "isEnable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;)V"
        }
    .end annotation

    .line 751
    .local p2, "lruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    iput-boolean p1, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    .line 753
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    .line 754
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    .line 755
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ANR:Z

    .line 756
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BACKGROUND_CHECK:Z

    .line 757
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BACKUP:Z

    .line 758
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST:Z

    .line 759
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST_LIGHT:Z

    .line 760
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_LRU:Z

    .line 761
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_MU:Z

    .line 762
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_NETWORK:Z

    .line 763
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_POWER:Z

    .line 764
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_POWER_QUICK:Z

    .line 765
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROCESS_OBSERVERS:Z

    .line 766
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROCESSES:Z

    .line 767
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROVIDER:Z

    .line 768
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    .line 769
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_SERVICE:Z

    .line 770
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_FOREGROUND_SERVICE:Z

    .line 771
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_SERVICE_EXECUTING:Z

    .line 772
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    .line 773
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_USAGE_STATS:Z

    .line 774
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PERMISSIONS_REVIEW:Z

    .line 775
    sput-boolean p1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALLOWLISTS:Z

    .line 778
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    .line 779
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    .line 780
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_RECENTS:Z

    .line 781
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_RECENTS_TRIM_TASKS:Z

    .line 782
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ROOT_TASK:Z

    .line 783
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_SWITCH:Z

    .line 784
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_TRANSITION:Z

    .line 785
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_VISIBILITY:Z

    .line 786
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_APP:Z

    .line 787
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_IDLE:Z

    .line 788
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_RELEASE:Z

    .line 789
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_USER_LEAVING:Z

    .line 790
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_PERMISSIONS_REVIEW:Z

    .line 791
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_RESULTS:Z

    .line 792
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ACTIVITY_STARTS:Z

    .line 793
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_CLEANUP:Z

    .line 794
    sput-boolean p1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_METRICS:Z

    .line 796
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_53
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_76

    .line 797
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/ProcessRecord;

    .line 798
    .local v1, "app":Lcom/android/server/am/ProcessRecord;
    if-eqz v1, :cond_73

    iget-object v2, v1, Lcom/android/server/am/ProcessRecord;->mThread:Landroid/app/IApplicationThread;

    if-eqz v2, :cond_73

    .line 800
    :try_start_65
    iget-object v2, v1, Lcom/android/server/am/ProcessRecord;->mThread:Landroid/app/IApplicationThread;

    invoke-interface {v2, p1}, Landroid/app/IApplicationThread;->enableActivityThreadLog(Z)V
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_6a} :catch_6b

    .line 803
    goto :goto_73

    .line 801
    :catch_6b
    move-exception v2

    .line 802
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "AmsExtImpl"

    const-string v4, "Error happens when enableActivityThreadLog"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 796
    .end local v1    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_73
    :goto_73
    add-int/lit8 v0, v0, 0x1

    goto :goto_53

    .line 806
    .end local v0    # "i":I
    :cond_76
    return-void
.end method

.method private getAnimationScaleSetting(Ljava/lang/String;)F
    .registers 5
    .param p1, "animationName"    # Ljava/lang/String;

    .line 370
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mContext:Landroid/content/Context;

    .line 371
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x10500c3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v1

    .line 370
    invoke-static {v0, p1, v1}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v0

    .line 373
    .local v0, "animationScale":F
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    return v1
.end method

.method private getIsAnimationOn()Z
    .registers 6

    .line 348
    const-string v0, "transition_animation_scale"

    invoke-direct {p0, v0}, Lcom/mediatek/server/am/AmsExtImpl;->getAnimationScaleSetting(Ljava/lang/String;)F

    move-result v0

    .line 349
    .local v0, "tranAnimation":F
    const-string v1, "window_animation_scale"

    invoke-direct {p0, v1}, Lcom/mediatek/server/am/AmsExtImpl;->getAnimationScaleSetting(Ljava/lang/String;)F

    move-result v1

    .line 350
    .local v1, "animation":F
    const-string v2, "animator_duration_scale"

    invoke-direct {p0, v2}, Lcom/mediatek/server/am/AmsExtImpl;->getAnimationScaleSetting(Ljava/lang/String;)F

    move-result v2

    .line 352
    .local v2, "winAnimation":F
    const/4 v3, 0x0

    cmpl-float v4, v0, v3

    if-nez v4, :cond_21

    cmpl-float v4, v1, v3

    if-nez v4, :cond_21

    cmpl-float v3, v2, v3

    if-nez v3, :cond_21

    .line 353
    const/4 v3, 0x0

    return v3

    .line 356
    :cond_21
    const/4 v3, 0x1

    return v3
.end method

.method private isLauncher()Z
    .registers 3

    .line 598
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mLastdActivity:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mLastdActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    const-string v1, "com.android.launcher3.uioverrides.QuickstepLauncher"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 599
    const/4 v0, 0x1

    return v0

    .line 601
    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method private isMultiWindow()Z
    .registers 3

    .line 325
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->misMultiWindow:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->misFloatWindow:Z

    if-eqz v0, :cond_9

    goto :goto_b

    .line 331
    :cond_9
    const/4 v0, 0x0

    return v0

    .line 326
    :cond_b
    :goto_b
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v0, :cond_16

    .line 327
    const-string v0, "AmsExtImpl"

    const-string v1, "is multi window state"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    :cond_16
    const/4 v0, 0x1

    return v0
.end method

.method private isPackageMainActivity(Ljava/lang/String;)Z
    .registers 10
    .param p1, "createProcessName"    # Ljava/lang/String;

    .line 562
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mResumedActivity:Lcom/android/server/wm/ActivityRecord;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 563
    return v1

    .line 565
    :cond_6
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mResumedActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    .line 566
    .local v0, "packageName":Ljava/lang/String;
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_71

    iget-object v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPm:Landroid/content/pm/PackageManager;

    if-nez v2, :cond_15

    goto :goto_71

    .line 569
    :cond_15
    iget-object v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPm:Landroid/content/pm/PackageManager;

    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 570
    .local v2, "launchIntent":Landroid/content/Intent;
    const-string v3, "AmsExtImpl"

    if-eqz v2, :cond_67

    .line 571
    const/4 v4, 0x0

    .line 573
    .local v4, "activityInfo":Landroid/content/pm/ActivityInfo;
    :try_start_20
    iget-object v5, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPm:Landroid/content/pm/PackageManager;

    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    const/16 v7, 0x80

    invoke-virtual {v5, v6, v7}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v5

    move-object v4, v5

    .line 575
    if-eqz v4, :cond_62

    .line 576
    iget-object v5, v4, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 577
    .local v5, "entryActivityName":Ljava/lang/String;
    iget-boolean v6, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v6, :cond_4b

    .line 578
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "entryActivityName:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    :cond_4b
    iget-object v6, p0, Lcom/mediatek/server/am/AmsExtImpl;->mResumedActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v6, v6, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_62

    .line 581
    iget-boolean v6, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v6, :cond_60

    .line 582
    const-string v6, "isPackageMainActivity true"

    invoke-static {v3, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_60
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_20 .. :try_end_60} :catch_63

    .line 584
    :cond_60
    const/4 v1, 0x1

    return v1

    .line 589
    .end local v5    # "entryActivityName":Ljava/lang/String;
    :cond_62
    goto :goto_67

    .line 587
    :catch_63
    move-exception v5

    .line 588
    .local v5, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {v5}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 591
    .end local v4    # "activityInfo":Landroid/content/pm/ActivityInfo;
    .end local v5    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_67
    :goto_67
    iget-boolean v4, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v4, :cond_70

    .line 592
    const-string v4, "isPackageMainActivity false"

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    :cond_70
    return v1

    .line 567
    .end local v2    # "launchIntent":Landroid/content/Intent;
    :cond_71
    :goto_71
    return v1
.end method

.method private isSystemApp(Ljava/lang/String;)Z
    .registers 7
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 606
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPm:Landroid/content/pm/PackageManager;

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 607
    .local v1, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v1, :cond_21

    iget v2, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v3, 0x1

    and-int/2addr v2, v3

    if-nez v2, :cond_15

    iget v2, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v2, v2, 0x80

    if-eqz v2, :cond_21

    .line 609
    :cond_15
    iget-boolean v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v2, :cond_20

    .line 610
    const-string v2, "AmsExtImpl"

    const-string v4, "isSystemApp true"

    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_20} :catch_22

    .line 612
    :cond_20
    return v3

    .line 616
    .end local v1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    :cond_21
    goto :goto_26

    .line 614
    :catch_22
    move-exception v1

    .line 615
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {v1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 617
    .end local v1    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :goto_26
    return v0
.end method

.method private onNotifyAnimationStatus()V
    .registers 3

    .line 360
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    if-nez v0, :cond_c

    .line 361
    const-string v0, "AmsExtImpl"

    const-string v1, "mPowerHalManagerImpl is null"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    return-void

    .line 365
    :cond_c
    invoke-direct {p0}, Lcom/mediatek/server/am/AmsExtImpl;->getIsAnimationOn()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAnimationOn:Z

    .line 366
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    iget-boolean v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAnimationOn:Z

    invoke-virtual {v0, v1}, Lcom/mediatek/server/powerhal/PowerHalManagerImpl;->onNotifyAnimationStatus(Z)V

    .line 367
    return-void
.end method

.method private registerAnimationContentObserver()V
    .registers 5

    .line 300
    invoke-direct {p0}, Lcom/mediatek/server/am/AmsExtImpl;->onNotifyAnimationStatus()V

    .line 301
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 302
    .local v0, "resolver":Landroid/content/ContentResolver;
    const-string v1, "transition_animation_scale"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mSettingsOberver:Lcom/mediatek/server/am/AmsExtImpl$SettingsOberver;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 305
    const-string v1, "window_animation_scale"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mSettingsOberver:Lcom/mediatek/server/am/AmsExtImpl$SettingsOberver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 308
    const-string v1, "animator_duration_scale"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mSettingsOberver:Lcom/mediatek/server/am/AmsExtImpl$SettingsOberver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 311
    return-void
.end method

.method private setSetupWizardStartProperties(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "activityName"    # Ljava/lang/String;

    .line 496
    const-string v0, "user"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 497
    .local v0, "userBuild":Z
    if-eqz v0, :cond_25

    const-string v1, "com.ape.setupwizard"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    if-eqz p2, :cond_25

    .line 498
    const-string v1, "MotoFinishActivity"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 499
    const-string v1, "persist.sys.setupwizard.startNormal"

    .line 501
    .local v1, "SETUPWIZARD_START_NORMAL_PROPERTY":Ljava/lang/String;
    const-string v2, "persist.sys.setupwizard.startNormal"

    const-string v3, "true"

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 503
    .end local v1    # "SETUPWIZARD_START_NORMAL_PROPERTY":Ljava/lang/String;
    :cond_25
    iget-boolean v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v1, :cond_30

    const-string v1, "AmsExtImpl"

    const-string v2, "start SetupWizard Normal, exiting SetupWizard."

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    :cond_30
    return-void
.end method


# virtual methods
.method public addDuraSpeedService()V
    .registers 4

    .line 870
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDuraSpeedSupport:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    if-eqz v0, :cond_12

    .line 871
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    check-cast v0, Landroid/os/IBinder;

    const/4 v1, 0x1

    const-string v2, "duraspeed"

    invoke-static {v2, v0, v1}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;Z)V

    .line 873
    :cond_12
    return-void
.end method

.method public addToSuppressRestartList(Ljava/lang/String;)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 902
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    invoke-interface {v0}, Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;->isDuraSpeedEnabled()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_2f

    .line 905
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Set to suppress restart: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DuraSpeed"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 907
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mSuppressAction:Lcom/mediatek/duraspeed/suppress/ISuppressAction;

    iget-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mContext:Landroid/content/Context;

    invoke-interface {v0, v1, p1}, Lcom/mediatek/duraspeed/suppress/ISuppressAction;->addToSuppressRestartList(Landroid/content/Context;Ljava/lang/String;)V

    .line 909
    :cond_2f
    return-void
.end method

.method public amsAalDump(Ljava/io/PrintWriter;[Ljava/lang/String;I)I
    .registers 5
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;
    .param p3, "opti"    # I

    .line 553
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    if-eqz v0, :cond_b

    .line 554
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/amsAal/AalUtils;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;I)I

    move-result v0

    return v0

    .line 556
    :cond_b
    return p3
.end method

.method public amsBoostNotify(ILjava/lang/String;Ljava/lang/String;III)V
    .registers 15
    .param p1, "pid"    # I
    .param p2, "activityName"    # Ljava/lang/String;
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "activityID"    # I
    .param p5, "uid"    # I
    .param p6, "state"    # I

    .line 508
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    if-eqz v0, :cond_10

    .line 509
    iget-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/server/powerhal/PowerHalManagerImpl;->amsBoostNotify(ILjava/lang/String;Ljava/lang/String;III)V

    goto :goto_17

    .line 512
    :cond_10
    const-string v0, "AmsExtImpl"

    const-string v1, "amsBoostNotify mPowerHalManagerImpl is null."

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    :goto_17
    return-void
.end method

.method public enableAmsLog(Ljava/io/PrintWriter;[Ljava/lang/String;ILjava/util/ArrayList;)V
    .registers 13
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;
    .param p3, "opti"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "[",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;)V"
        }
    .end annotation

    .line 725
    .local p4, "lruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    const/4 v0, 0x0

    .line 726
    .local v0, "option":Ljava/lang/String;
    const/4 v1, 0x0

    .line 727
    .local v1, "isEnable":Z
    add-int/lit8 v2, p3, 0x1

    .line 729
    .local v2, "indexLast":I
    array-length v3, p2

    const-string v4, "  Invalid argument!"

    const-string v5, ""

    const-string v6, "persist.vendor.sys.activitylog"

    if-lt v2, v3, :cond_16

    .line 730
    if-eqz p1, :cond_12

    .line 731
    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 733
    :cond_12
    invoke-static {v6, v5}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_53

    .line 735
    :cond_16
    aget-object v0, p2, p3

    .line 736
    const-string v3, "on"

    aget-object v7, p2, v2

    invoke-virtual {v3, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    move v1, v3

    .line 737
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v7, p2, p3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v7, p2, v2

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 739
    const-string v3, "x"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4b

    .line 740
    invoke-direct {p0, v1, p4}, Lcom/mediatek/server/am/AmsExtImpl;->enableAmsLog(ZLjava/util/ArrayList;)V

    goto :goto_53

    .line 742
    :cond_4b
    if-eqz p1, :cond_50

    .line 743
    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 745
    :cond_50
    invoke-static {v6, v5}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 748
    :goto_53
    return-void
.end method

.method public enableAmsLog(Ljava/util/ArrayList;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;)V"
        }
    .end annotation

    .line 708
    .local p1, "lruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    const-string v0, "persist.vendor.sys.activitylog"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 709
    .local v2, "activitylog":Ljava/lang/String;
    if-eqz v2, :cond_4a

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4a

    .line 710
    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_47

    .line 711
    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x1

    add-int/2addr v5, v6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-gt v5, v7, :cond_47

    .line 712
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 713
    .local v0, "args":[Ljava/lang/String;
    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v5

    .line 714
    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v3, v6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v6

    .line 715
    invoke-virtual {p0, v1, v0, v5, p1}, Lcom/mediatek/server/am/AmsExtImpl;->enableAmsLog(Ljava/io/PrintWriter;[Ljava/lang/String;ILjava/util/ArrayList;)V

    .line 716
    .end local v0    # "args":[Ljava/lang/String;
    goto :goto_4a

    .line 717
    :cond_47
    invoke-static {v0, v3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    :cond_4a
    :goto_4a
    return-void
.end method

.method public enableProcessMainThreadLooperLog(Ljava/io/PrintWriter;[Ljava/lang/String;ILjava/util/ArrayList;)V
    .registers 12
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;
    .param p3, "opti"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "[",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;)V"
        }
    .end annotation

    .line 811
    .local p4, "lruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    const/4 v0, 0x0

    .line 812
    .local v0, "processName":Ljava/lang/String;
    const/4 v1, 0x0

    .line 814
    .local v1, "isSucess":Z
    array-length v2, p2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_e

    .line 815
    if-eqz p1, :cond_5f

    .line 816
    const-string v2, "Invalid argument!"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_5f

    .line 819
    :cond_e
    aget-object v0, p2, p3

    .line 820
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_11
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5f

    .line 821
    invoke-virtual {p4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/am/ProcessRecord;

    .line 822
    .local v3, "app":Lcom/android/server/am/ProcessRecord;
    if-eqz v3, :cond_5c

    iget-object v4, v3, Lcom/android/server/am/ProcessRecord;->mThread:Landroid/app/IApplicationThread;

    if-eqz v4, :cond_5c

    iget-object v4, v3, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    if-eqz v4, :cond_5c

    iget-object v4, v3, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 823
    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5c

    .line 825
    :try_start_2f
    iget-object v4, v3, Lcom/android/server/am/ProcessRecord;->mThread:Landroid/app/IApplicationThread;

    invoke-interface {v4}, Landroid/app/IApplicationThread;->enableProcessMainThreadLooperLog()V

    .line 826
    const/4 v1, 0x1

    .line 827
    if-eqz p1, :cond_53

    .line 828
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Sucess enalbe "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " main thread looper log."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_53} :catch_54

    .line 832
    :cond_53
    goto :goto_5c

    .line 830
    :catch_54
    move-exception v4

    .line 831
    .local v4, "e":Ljava/lang/Exception;
    const-string v5, "AmsExtImpl"

    const-string v6, "Error happens when enableProcessMainThreadLooperLog"

    invoke-static {v5, v6, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 820
    .end local v3    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v4    # "e":Ljava/lang/Exception;
    :cond_5c
    :goto_5c
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 838
    .end local v2    # "i":I
    :cond_5f
    :goto_5f
    if-nez v1, :cond_79

    .line 839
    if-eqz p1, :cond_79

    .line 840
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Canntot find prcess: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 843
    :cond_79
    return-void
.end method

.method public notRemoveAlarm(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 913
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    invoke-interface {v0}, Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;->isDuraSpeedEnabled()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 914
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mSuppressAction:Lcom/mediatek/duraspeed/suppress/ISuppressAction;

    invoke-interface {v0, p1}, Lcom/mediatek/duraspeed/suppress/ISuppressAction;->notRemoveAlarm(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 916
    :cond_13
    const/4 v0, 0x0

    return v0
.end method

.method public notifyFloatWindow(Z)V
    .registers 2
    .param p1, "isFloatWindow"    # Z

    .line 321
    iput-boolean p1, p0, Lcom/mediatek/server/am/AmsExtImpl;->misFloatWindow:Z

    .line 322
    return-void
.end method

.method public notifyMultiWindow(Z)V
    .registers 2
    .param p1, "isMultiWindow"    # Z

    .line 317
    iput-boolean p1, p0, Lcom/mediatek/server/am/AmsExtImpl;->misMultiWindow:Z

    .line 318
    return-void
.end method

.method public onActivityStateChanged(Lcom/android/server/wm/ActivityRecord;Z)V
    .registers 16
    .param p1, "activity"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "onTop"    # Z

    .line 459
    iget-object v0, p1, Lcom/android/server/wm/ActivityRecord;->app:Lcom/android/server/wm/WindowProcessController;

    if-nez v0, :cond_5

    .line 460
    return-void

    .line 463
    :cond_5
    iget-object v0, p1, Lcom/android/server/wm/ActivityRecord;->app:Lcom/android/server/wm/WindowProcessController;

    iget v0, v0, Lcom/android/server/wm/WindowProcessController;->mPid:I

    .line 464
    .local v0, "pid":I
    iget-object v1, p1, Lcom/android/server/wm/ActivityRecord;->app:Lcom/android/server/wm/WindowProcessController;

    iget v8, v1, Lcom/android/server/wm/WindowProcessController;->mUid:I

    .line 465
    .local v8, "uid":I
    iget-object v1, p1, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v9, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 466
    .local v9, "activityName":Ljava/lang/String;
    iget-object v1, p1, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v10, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 467
    .local v10, "packageName":Ljava/lang/String;
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v11

    .line 468
    .local v11, "activityID":I
    iget-boolean v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    const-string v2, "AmsExtImpl"

    if-eqz v1, :cond_5d

    .line 469
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onActivityStateChanged(onTop="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "), pid="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", uid="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", activityName="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", packageName="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    :cond_5d
    invoke-direct {p0, v10, v9}, Lcom/mediatek/server/am/AmsExtImpl;->setSetupWizardStartProperties(Ljava/lang/String;Ljava/lang/String;)V

    .line 476
    invoke-static {}, Lcom/mediatek/networkpolicyservice/NetworkPolicyService;->getNPSServiceImpl()Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;

    move-result-object v12

    .line 477
    .local v12, "nps":Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;
    if-eqz v12, :cond_70

    .line 478
    move-object v1, v12

    move v2, p2

    move v3, v0

    move v4, v8

    move-object v5, v9

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->onActivityStateChanged(ZIILjava/lang/String;Ljava/lang/String;)V

    goto :goto_75

    .line 480
    :cond_70
    const-string v1, "JXNPS: onActivityStateChanged nps == null"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    :goto_75
    if-eqz p2, :cond_82

    .line 485
    const/4 v7, 0x1

    move-object v1, p0

    move v2, v0

    move-object v3, v9

    move-object v4, v10

    move v5, v11

    move v6, v8

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/server/am/AmsExtImpl;->amsBoostNotify(ILjava/lang/String;Ljava/lang/String;III)V

    goto :goto_8c

    .line 487
    :cond_82
    const/4 v7, 0x0

    move-object v1, p0

    move v2, v0

    move-object v3, v9

    move-object v4, v10

    move v5, v11

    move v6, v8

    invoke-virtual/range {v1 .. v7}, Lcom/mediatek/server/am/AmsExtImpl;->amsBoostNotify(ILjava/lang/String;Ljava/lang/String;III)V

    .line 490
    :goto_8c
    iget-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mMBrainNotifyWrapper:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    if-eqz v1, :cond_95

    .line 491
    iget-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mMBrainNotifyWrapper:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    invoke-virtual {v1, p2, v8, v10, v0}, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->activityChange(ZILjava/lang/String;I)V

    .line 493
    :cond_95
    return-void
.end method

.method public onAddErrorToDropBox(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6
    .param p1, "dropboxTag"    # Ljava/lang/String;
    .param p2, "info"    # Ljava/lang/String;
    .param p3, "pid"    # I

    .line 272
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v0, :cond_30

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAddErrorToDropBox, dropboxTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", info="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AmsExtImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    :cond_30
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->exceptionLog:Lcom/mediatek/aee/ExceptionLog;

    if-eqz v0, :cond_3d

    .line 279
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->exceptionLog:Lcom/mediatek/aee/ExceptionLog;

    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/mediatek/aee/ExceptionLog;->handle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    :cond_3d
    return-void
.end method

.method public onAfterActivityResumed(Lcom/android/server/wm/ActivityRecord;)V
    .registers 15
    .param p1, "resumedActivity"    # Lcom/android/server/wm/ActivityRecord;

    .line 423
    iget-object v0, p1, Lcom/android/server/wm/ActivityRecord;->app:Lcom/android/server/wm/WindowProcessController;

    if-nez v0, :cond_5

    .line 424
    return-void

    .line 427
    :cond_5
    iget-object v0, p1, Lcom/android/server/wm/ActivityRecord;->app:Lcom/android/server/wm/WindowProcessController;

    iget v0, v0, Lcom/android/server/wm/WindowProcessController;->mPid:I

    .line 428
    .local v0, "pid":I
    iget-object v1, p1, Lcom/android/server/wm/ActivityRecord;->app:Lcom/android/server/wm/WindowProcessController;

    iget v1, v1, Lcom/android/server/wm/WindowProcessController;->mUid:I

    .line 429
    .local v1, "uid":I
    iget-object v2, p1, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 430
    .local v2, "activityName":Ljava/lang/String;
    iget-object v3, p1, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v10, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 431
    .local v10, "packageName":Ljava/lang/String;
    iget-boolean v3, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v3, :cond_45

    .line 432
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onAfterActivityResumed, pid="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", activityName="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", packageName="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "AmsExtImpl"

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    :cond_45
    iget-object v3, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    if-eqz v3, :cond_4e

    .line 442
    iget-object v3, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    invoke-virtual {v3, v10, v2}, Lcom/mediatek/amsAal/AalUtils;->onAfterActivityResumed(Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    :cond_4e
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v11

    new-instance v12, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;

    const/4 v6, 0x1

    const/4 v9, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x1

    move-object v3, v12

    move-object v7, v10

    move-object v8, v2

    invoke-direct/range {v3 .. v9}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;-><init>(IIILjava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v11, v12}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 453
    return-void
.end method

.method public onAppProcessDied(Landroid/content/Context;Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ApplicationInfo;ILjava/util/ArrayList;Ljava/lang/String;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p3, "appInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p4, "userId"    # I
    .param p6, "reason"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/server/am/ProcessRecord;",
            "Landroid/content/pm/ApplicationInfo;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ProcessRecord;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 922
    .local p5, "lruProcesses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/am/ProcessRecord;>;"
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDuraSpeedSupport:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    if-eqz v0, :cond_f

    .line 923
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    iget-object v1, p3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v0, p2, v1, p6}, Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;->onAppProcessDied(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;)V

    .line 925
    :cond_f
    return-void
.end method

.method public onBeforeActivitySwitch(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;ZIZZZ)V
    .registers 12
    .param p1, "lastResumedActivity"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "nextResumedActivity"    # Lcom/android/server/wm/ActivityRecord;
    .param p3, "pausing"    # Z
    .param p4, "nextResumedActivityType"    # I
    .param p5, "isKeyguardShowing"    # Z
    .param p6, "hasLaunched"    # Z
    .param p7, "hasAttachedToProcess"    # Z

    .line 384
    if-eqz p2, :cond_72

    iget-object v0, p2, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    if-eqz v0, :cond_72

    if-nez p1, :cond_f

    if-nez p5, :cond_f

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mResumedActivity:Lcom/android/server/wm/ActivityRecord;

    if-ne v0, p2, :cond_f

    goto :goto_72

    .line 388
    :cond_f
    if-eqz p1, :cond_22

    iget-object v0, p2, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    iget-object v1, p1, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    if-ne v0, v1, :cond_22

    iget-object v0, p2, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    iget-object v1, p1, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    if-ne v0, v1, :cond_22

    .line 392
    return-void

    .line 395
    :cond_22
    iput-object p2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mResumedActivity:Lcom/android/server/wm/ActivityRecord;

    .line 396
    iput-object p1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mLastdActivity:Lcom/android/server/wm/ActivityRecord;

    .line 397
    const/4 v0, 0x0

    .line 398
    .local v0, "lastResumedPackageName":Ljava/lang/String;
    if-eqz p1, :cond_2b

    .line 399
    iget-object v0, p1, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    .line 401
    :cond_2b
    iget-object v1, p2, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    .line 402
    .local v1, "nextResumedPackageName":Ljava/lang/String;
    iget-boolean v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v2, :cond_53

    .line 403
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onBeforeActivitySwitch, lastResumedPackageName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", nextResumedPackageName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AmsExtImpl"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    :cond_53
    if-eqz p6, :cond_62

    iget-object v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    if-eqz v2, :cond_62

    .line 409
    iget-object v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    .line 410
    invoke-static {p7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 409
    invoke-virtual {v2, v0, v1, v3}, Lcom/mediatek/server/powerhal/PowerHalManagerImpl;->amsBoostResume(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 414
    :cond_62
    iget-boolean v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDuraSpeedSupport:Z

    if-eqz v2, :cond_71

    iget-object v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    if-eqz v2, :cond_71

    if-eqz p1, :cond_71

    .line 415
    iget-object v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    invoke-interface {v2, p1, p2, p3, p4}, Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;->onBeforeActivitySwitch(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;ZI)V

    .line 419
    :cond_71
    return-void

    .line 387
    .end local v0    # "lastResumedPackageName":Ljava/lang/String;
    .end local v1    # "nextResumedPackageName":Ljava/lang/String;
    :cond_72
    :goto_72
    return-void
.end method

.method public onBeforeStartProcessForStaticReceiver(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 894
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    invoke-interface {v0}, Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;->isDuraSpeedEnabled()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 895
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mSuppressAction:Lcom/mediatek/duraspeed/suppress/ISuppressAction;

    invoke-interface {v0, p1}, Lcom/mediatek/duraspeed/suppress/ISuppressAction;->onBeforeStartProcessForStaticReceiver(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 897
    :cond_13
    const/4 v0, 0x0

    return v0
.end method

.method public onEndOfActivityIdle(Landroid/content/Context;Lcom/android/server/wm/ActivityRecord;)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "activityRecord"    # Lcom/android/server/wm/ActivityRecord;

    .line 679
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v0, :cond_1c

    .line 680
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onEndOfActivityIdle, activityRecord="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AmsExtImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 683
    :cond_1c
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    if-eqz v0, :cond_25

    .line 684
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    invoke-virtual {v0}, Lcom/mediatek/server/powerhal/PowerHalManagerImpl;->amsBoostStop()V

    .line 687
    :cond_25
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDuraSpeedSupport:Z

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    if-eqz v0, :cond_34

    .line 688
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    iget-object v1, p2, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    invoke-interface {v0, p1, v1}, Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;->onActivityIdle(Landroid/content/Context;Landroid/content/Intent;)V

    .line 693
    :cond_34
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcom/android/server/wm/ActivityRecord;->findMainWindow(Z)Lcom/android/server/wm/WindowState;

    move-result-object v0

    .line 694
    .local v0, "win":Lcom/android/server/wm/WindowState;
    if-eqz v0, :cond_56

    .line 695
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v1

    new-instance v9, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;

    iget-object v6, p2, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    .line 700
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->getAttrs()Landroid/view/WindowManager$LayoutParams;

    move-result-object v7

    const/4 v8, 0x1

    const/4 v3, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;-><init>(IIILjava/lang/String;Landroid/view/WindowManager$LayoutParams;Z)V

    .line 695
    invoke-virtual {v1, v9}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 704
    :cond_56
    return-void
.end method

.method public onNotifyAppCrash(IILjava/lang/String;)V
    .registers 7
    .param p1, "pid"    # I
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;

    .line 658
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    const-string v1, "AmsExtImpl"

    if-eqz v0, :cond_26

    .line 659
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNotifyAppCrash, packageName="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", pid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 663
    :cond_26
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    if-eqz v0, :cond_2f

    .line 664
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/server/powerhal/PowerHalManagerImpl;->NotifyAppCrash(IILjava/lang/String;)V

    .line 668
    :cond_2f
    invoke-static {}, Lcom/mediatek/networkpolicyservice/NetworkPolicyService;->getNPSServiceImpl()Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;

    move-result-object v0

    .line 669
    .local v0, "nps":Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;
    if-eqz v0, :cond_39

    .line 670
    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/networkpolicyservice/NetworkPolicyServiceImpl;->onAppProcessCrash(IILjava/lang/String;)V

    goto :goto_3e

    .line 672
    :cond_39
    const-string v2, "JXNPS: onNotifyAppCrash nps == null"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    :goto_3e
    return-void
.end method

.method public onNotifyAppTTId(Ljava/lang/String;II)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "TTidtime"    # I
    .param p3, "launchState"    # I

    .line 518
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    if-eqz v0, :cond_9

    .line 519
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediatek/server/powerhal/PowerHalManagerImpl;->amsNotifyPackageTTID(Ljava/lang/String;II)V

    .line 521
    :cond_9
    return-void
.end method

.method public onReadyToStartComponent(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 12
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "suppressReason"    # Ljava/lang/String;
    .param p4, "className"    # Ljava/lang/String;

    .line 885
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    invoke-interface {v0}, Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;->isDuraSpeedEnabled()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 886
    iget-object v1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mSuppressAction:Lcom/mediatek/duraspeed/suppress/ISuppressAction;

    iget-object v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mContext:Landroid/content/Context;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-interface/range {v1 .. v6}, Lcom/mediatek/duraspeed/suppress/ISuppressAction;->onReadyToStartComponent(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 889
    :cond_19
    const/4 v0, 0x0

    return-object v0
.end method

.method public onStartProcess(Ljava/lang/String;Ljava/lang/String;)V
    .registers 11
    .param p1, "hostingType"    # Ljava/lang/String;
    .param p2, "packageName"    # Ljava/lang/String;

    .line 622
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v0, :cond_26

    .line 623
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onStartProcess, hostingType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", packageName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AmsExtImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 627
    :cond_26
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    if-eqz v0, :cond_63

    .line 628
    sget-boolean v0, Lcom/mediatek/server/am/AmsExtImpl;->SMART_BOOST_ENABLE:Z

    if-eqz v0, :cond_5e

    .line 629
    if-eqz p1, :cond_5e

    const-string v0, "activity"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5e

    .line 630
    invoke-direct {p0}, Lcom/mediatek/server/am/AmsExtImpl;->isMultiWindow()Z

    move-result v0

    if-nez v0, :cond_58

    invoke-direct {p0, p2}, Lcom/mediatek/server/am/AmsExtImpl;->isPackageMainActivity(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 631
    invoke-direct {p0, p2}, Lcom/mediatek/server/am/AmsExtImpl;->isSystemApp(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_58

    invoke-direct {p0}, Lcom/mediatek/server/am/AmsExtImpl;->isLauncher()Z

    move-result v0

    if-nez v0, :cond_52

    goto :goto_58

    .line 634
    :cond_52
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    invoke-virtual {v0, v1}, Lcom/mediatek/server/powerhal/PowerHalManagerImpl;->onNotifySmartLaunchBoostStatus(Z)V

    goto :goto_5e

    .line 632
    :cond_58
    :goto_58
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mediatek/server/powerhal/PowerHalManagerImpl;->onNotifySmartLaunchBoostStatus(Z)V

    .line 638
    :cond_5e
    :goto_5e
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPowerHalManagerImpl:Lcom/mediatek/server/powerhal/PowerHalManagerImpl;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/server/powerhal/PowerHalManagerImpl;->amsBoostProcessCreate(Ljava/lang/String;Ljava/lang/String;)V

    .line 641
    :cond_63
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDexOptExt:Lcom/mediatek/dx/DexOptExt;

    if-eqz v0, :cond_6c

    .line 642
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDexOptExt:Lcom/mediatek/dx/DexOptExt;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/dx/DexOptExt;->onStartProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 646
    :cond_6c
    invoke-static {}, Lcom/mediatek/boostfwk/BoostFwkFactory;->getInstance()Lcom/mediatek/boostfwk/BoostFwkFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/boostfwk/BoostFwkFactory;->makeBoostFwkManager()Lcom/mediatek/boostfwk/BoostFwkManager;

    move-result-object v0

    new-instance v7, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;

    const/4 v3, 0x1

    const/4 v5, 0x0

    const/4 v2, 0x3

    move-object v1, v7

    move-object v4, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/boostfwk/scenario/launch/LaunchScenario;-><init>(IILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v7}, Lcom/mediatek/boostfwk/BoostFwkManager;->perfHint(Lcom/mediatek/boostfwk/scenario/BasicScenario;)V

    .line 654
    return-void
.end method

.method public onSystemReady(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 286
    const-string v0, "AmsExtImpl"

    const-string v1, "onSystemReady"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDuraSpeedSupport:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    if-eqz v0, :cond_14

    .line 290
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    invoke-interface {v0}, Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;->onSystemReady()V

    .line 292
    :cond_14
    iput-object p1, p0, Lcom/mediatek/server/am/AmsExtImpl;->mContext:Landroid/content/Context;

    .line 294
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mPm:Landroid/content/pm/PackageManager;

    .line 295
    invoke-direct {p0}, Lcom/mediatek/server/am/AmsExtImpl;->getIsAnimationOn()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAnimationOn:Z

    .line 296
    invoke-direct {p0}, Lcom/mediatek/server/am/AmsExtImpl;->registerAnimationContentObserver()V

    .line 297
    return-void
.end method

.method public onUpdateSleep(ZZ)V
    .registers 5
    .param p1, "wasSleeping"    # Z
    .param p2, "isSleepingAfterUpdate"    # Z

    .line 525
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDebug:Z

    if-eqz v0, :cond_26

    .line 526
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onUpdateSleep, wasSleeping="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isSleepingAfterUpdate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AmsExtImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    :cond_26
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    if-eqz v0, :cond_2f

    .line 531
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/amsAal/AalUtils;->onUpdateSleep(ZZ)V

    .line 534
    :cond_2f
    return-void
.end method

.method public onWakefulnessChanged(I)V
    .registers 7
    .param p1, "wakefulness"    # I

    .line 849
    invoke-static {}, Lcom/journey/system/JourneyCustomFeature;->isDuraSpeedCpuTriggerEnable()Z

    move-result v0

    .line 850
    .local v0, "cpuEnable":Z
    invoke-static {}, Lcom/journey/system/JourneyCustomFeature;->isDuraSpeedScreenOffTriggerEnable()Z

    move-result v1

    .line 851
    .local v1, "screenoffEnable":Z
    const-string v2, "DuraSpeed"

    if-nez v0, :cond_14

    if-nez v1, :cond_14

    .line 852
    const-string v3, "Screenoff clean trigger disabled!"

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 853
    return-void

    .line 857
    :cond_14
    iget-boolean v3, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDuraSpeedSupport:Z

    if-eqz v3, :cond_3f

    iget-object v3, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    if-eqz v3, :cond_3f

    .line 859
    const/4 v3, 0x1

    if-eq p1, v3, :cond_20

    .line 860
    const/4 p1, 0x0

    .line 862
    :cond_20
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "wakefulness change: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p1}, Landroid/os/PowerManagerInternal;->wakefulnessToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 864
    iget-object v2, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    invoke-interface {v2, p1}, Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;->onWakefulnessChanged(I)V

    .line 866
    :cond_3f
    return-void
.end method

.method public setAalEnabled(Z)V
    .registers 3
    .param p1, "enabled"    # Z

    .line 546
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    if-eqz v0, :cond_9

    .line 547
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    invoke-virtual {v0, p1}, Lcom/mediatek/amsAal/AalUtils;->setEnabled(Z)V

    .line 549
    :cond_9
    return-void
.end method

.method public setAalMode(I)V
    .registers 3
    .param p1, "mode"    # I

    .line 539
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    if-eqz v0, :cond_9

    .line 540
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mAalUtils:Lcom/mediatek/amsAal/AalUtils;

    invoke-virtual {v0, p1}, Lcom/mediatek/amsAal/AalUtils;->setAalMode(I)V

    .line 542
    :cond_9
    return-void
.end method

.method public startDuraSpeedService(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 877
    iget-boolean v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->isDuraSpeedSupport:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    if-eqz v0, :cond_d

    .line 878
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl;->mDuraSpeedService:Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;

    invoke-interface {v0, p1}, Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;->startDuraSpeedService(Landroid/content/Context;)V

    .line 880
    :cond_d
    return-void
.end method
