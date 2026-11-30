.class public final Landroid/net/http/internal/org/chromium/base/DeviceInfo;
.super Ljava/lang/Object;
.source "DeviceInfo.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android::device_info"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/DeviceInfo$Natives;
    }
.end annotation


# static fields
.field private static final blacklist CREATION_LOCK:Ljava/lang/Object;

.field public static final blacklist LARGE_DISPLAY_MIN_SCREEN_WIDTH_600_DP:I = 0x258

.field private static final blacklist TAG:Ljava/lang/String; = "DeviceInfo"

.field private static blacklist sGmsVersionCodeForTesting:Ljava/lang/String;

.field private static blacklist sInitialized:Z

.field private static blacklist sInstance:Landroid/net/http/internal/org/chromium/base/DeviceInfo;

.field private static blacklist sIsAutomotiveForTesting:Ljava/lang/Boolean;

.field private static blacklist sIsRetailDemoModeForTesting:Ljava/lang/Boolean;

.field private static blacklist sIsXrForTesting:Ljava/lang/Boolean;


# instance fields
.field private blacklist mGmsAppInfo:Landroid/content/pm/ApplicationInfo;

.field private final blacklist mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

.field private blacklist mIsRetailDemoMode:Ljava/lang/Boolean;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 60
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->CREATION_LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 16

    .line 231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 232
    new-instance v0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    .line 233
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sInitialized:Z

    .line 234
    const-string v1, "com.google.android.gms"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/base/PackageUtils;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 236
    .local v1, "gmsPackageInfo":Landroid/content/pm/PackageInfo;
    if-eqz v1, :cond_23

    .line 237
    iget-object v3, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iput-object v3, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mGmsAppInfo:Landroid/content/pm/ApplicationInfo;

    .line 238
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->packageVersionCode(Landroid/content/pm/PackageInfo;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    .local v3, "gmsVersionCode":Ljava/lang/String;
    goto :goto_25

    .line 240
    .end local v3    # "gmsVersionCode":Ljava/lang/String;
    :cond_23
    const-string v3, "gms versionCode not available."

    .line 242
    .restart local v3    # "gmsVersionCode":Ljava/lang/String;
    :goto_25
    sget-object v4, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sGmsVersionCodeForTesting:Ljava/lang/String;

    if-eqz v4, :cond_2b

    .line 243
    sget-object v3, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sGmsVersionCodeForTesting:Ljava/lang/String;

    .line 245
    :cond_2b
    iget-object v4, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iput-object v3, v4, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->gmsVersionCode:Ljava/lang/String;

    .line 247
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 248
    .local v4, "appContext":Landroid/content/Context;
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 250
    .local v5, "pm":Landroid/content/pm/PackageManager;
    const-string v6, "uimode"

    invoke-virtual {v4, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/UiModeManager;

    .line 251
    .local v6, "uiModeManager":Landroid/app/UiModeManager;
    iget-object v7, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    if-eqz v6, :cond_4c

    .line 253
    invoke-virtual {v6}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result v8

    const/4 v9, 0x4

    if-ne v8, v9, :cond_4c

    move v8, v0

    goto :goto_4d

    :cond_4c
    move v8, v2

    :goto_4d
    iput-boolean v8, v7, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isTv:Z

    .line 258
    :try_start_4f
    const-string v7, "android.hardware.type.automotive"

    invoke-virtual {v5, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v7
    :try_end_55
    .catch Ljava/lang/SecurityException; {:try_start_4f .. :try_end_55} :catch_56

    .line 266
    .local v7, "isAutomotive":Z
    goto :goto_60

    .line 259
    .end local v7    # "isAutomotive":Z
    :catch_56
    move-exception v7

    .line 260
    .local v7, "e":Ljava/lang/SecurityException;
    const-string v8, "DeviceInfo"

    const-string v9, "Unable to query for Automotive system feature"

    invoke-static {v8, v9, v7}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 265
    const/4 v8, 0x0

    move v7, v8

    .line 267
    .local v7, "isAutomotive":Z
    :goto_60
    iget-object v8, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iput-boolean v7, v8, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isAutomotive:Z

    .line 269
    sget-object v8, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsAutomotiveForTesting:Ljava/lang/Boolean;

    if-eqz v8, :cond_72

    .line 270
    iget-object v8, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    sget-object v9, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsAutomotiveForTesting:Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iput-boolean v9, v8, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isAutomotive:Z

    .line 273
    :cond_72
    iget-object v8, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    sget-boolean v9, Landroid/net/http/internal/org/chromium/build/BuildConfig;->IS_DESKTOP_ANDROID:Z

    if-eqz v9, :cond_80

    .line 274
    const-string v9, "android.hardware.type.pc"

    invoke-virtual {v5, v9}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_8c

    .line 275
    :cond_80
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLine;->getInstance()Landroid/net/http/internal/org/chromium/base/CommandLine;

    move-result-object v9

    const-string v10, "force-desktop-android"

    invoke-virtual {v9, v10}, Landroid/net/http/internal/org/chromium/base/CommandLine;->hasSwitch(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8e

    :cond_8c
    move v9, v0

    goto :goto_8f

    :cond_8e
    move v9, v2

    :goto_8f
    iput-boolean v9, v8, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isDesktop:Z

    .line 278
    iget-object v8, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iget-object v9, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iget-boolean v9, v9, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isDesktop:Z

    if-nez v9, :cond_a3

    .line 281
    const-string v9, "android.hardware.sensor.hinge_angle"

    invoke-virtual {v5, v9}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a3

    move v9, v0

    goto :goto_a4

    :cond_a3
    move v9, v2

    :goto_a4
    iput-boolean v9, v8, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isFoldable:Z

    .line 283
    const/4 v8, 0x0

    .line 284
    .local v8, "vulkanLevel":I
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x21

    if-lt v9, v10, :cond_c9

    .line 285
    invoke-virtual {v5}, Landroid/content/pm/PackageManager;->getSystemAvailableFeatures()[Landroid/content/pm/FeatureInfo;

    move-result-object v9

    .line 286
    .local v9, "features":[Landroid/content/pm/FeatureInfo;
    if-eqz v9, :cond_c9

    .line 287
    array-length v10, v9

    move v11, v2

    :goto_b5
    if-ge v11, v10, :cond_c9

    aget-object v12, v9, v11

    .line 288
    .local v12, "feature":Landroid/content/pm/FeatureInfo;
    const-string v13, "android.software.vulkan.deqp.level"

    iget-object v14, v12, Landroid/content/pm/FeatureInfo;->name:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_c6

    .line 289
    iget v8, v12, Landroid/content/pm/FeatureInfo;->version:I

    .line 290
    goto :goto_c9

    .line 287
    .end local v12    # "feature":Landroid/content/pm/FeatureInfo;
    :cond_c6
    add-int/lit8 v11, v11, 0x1

    goto :goto_b5

    .line 295
    .end local v9    # "features":[Landroid/content/pm/FeatureInfo;
    :cond_c9
    :goto_c9
    iget-object v9, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iput v8, v9, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->vulkanDeqpLevel:I

    .line 297
    iget-object v9, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    .line 298
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getDeviceWidthInDp()I

    move-result v10

    const/16 v11, 0x258

    if-lt v10, v11, :cond_d8

    goto :goto_d9

    :cond_d8
    move v0, v2

    :goto_d9
    iput-boolean v0, v9, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->wasLaunchedOnLargeDisplay:Z

    .line 300
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    const-string v2, "android.software.xr.api.openxr"

    invoke-virtual {v5, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, v0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isXr:Z

    .line 301
    return-void
.end method

.method public static blacklist getAidlInfo()Landroid/net/http/internal/org/chromium/base/IDeviceInfo;
    .registers 1

    .line 86
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    return-object v0
.end method

.method public static blacklist getArch()Ljava/lang/String;
    .registers 3

    .line 213
    invoke-static {}, Landroid/os/Process;->is64Bit()Z

    move-result v0

    .line 214
    .local v0, "is64Bit":Z
    sget v1, Landroid/net/http/internal/org/chromium/build/NativeLibraries;->sCpuFamily:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_11

    .line 215
    if-eqz v0, :cond_e

    const-string v1, "arm64"

    goto :goto_10

    :cond_e
    const-string v1, "arm"

    :goto_10
    return-object v1

    .line 216
    :cond_11
    sget v1, Landroid/net/http/internal/org/chromium/build/NativeLibraries;->sCpuFamily:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1e

    .line 217
    if-eqz v0, :cond_1b

    const-string v1, "x86_64"

    goto :goto_1d

    :cond_1b
    const-string v1, "x86"

    :goto_1d
    return-object v1

    .line 219
    :cond_1e
    const-string v1, ""

    return-object v1
.end method

.method public static blacklist getDeviceName()Ljava/lang/String;
    .registers 2

    .line 158
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 157
    const-string v1, "device_name"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getDeviceWidthInDp()I
    .registers 3

    .line 227
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 228
    .local v0, "displayMetrics":Landroid/util/DisplayMetrics;
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    iget v2, v0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v1, v2

    float-to-int v1, v1

    return v1
.end method

.method public static blacklist getGmsAppInfo()Landroid/content/pm/ApplicationInfo;
    .registers 1

    .line 94
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mGmsAppInfo:Landroid/content/pm/ApplicationInfo;

    return-object v0
.end method

.method public static blacklist getGmsVersionCode()Ljava/lang/String;
    .registers 1

    .line 90
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->gmsVersionCode:Ljava/lang/String;

    return-object v0
.end method

.method private static blacklist getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;
    .registers 2

    .line 184
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->IS_FOR_TEST:Z

    if-eqz v0, :cond_a

    .line 185
    new-instance v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;-><init>()V

    return-object v0

    .line 188
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->CREATION_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 189
    :try_start_d
    sget-object v1, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sInstance:Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    if-nez v1, :cond_18

    .line 190
    new-instance v1, Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;-><init>()V

    sput-object v1, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sInstance:Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    .line 192
    :cond_18
    sget-object v1, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sInstance:Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    monitor-exit v0

    return-object v1

    .line 193
    :catchall_1c
    move-exception v1

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_1c

    throw v1
.end method

.method public static blacklist getVulkanDeqpLevel()I
    .registers 1

    .line 127
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iget v0, v0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->vulkanDeqpLevel:I

    return v0
.end method

.method public static blacklist isAutomotive()Z
    .registers 1

    .line 115
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iget-boolean v0, v0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isAutomotive:Z

    return v0
.end method

.method public static blacklist isDesktop()Z
    .registers 1

    .line 123
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iget-boolean v0, v0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isDesktop:Z

    return v0
.end method

.method public static blacklist isFoldable()Z
    .registers 1

    .line 119
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iget-boolean v0, v0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isFoldable:Z

    return v0
.end method

.method public static blacklist isInitializedForTesting()Z
    .registers 1

    .line 162
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sInitialized:Z

    return v0
.end method

.method public static blacklist isRetailDemoMode()Z
    .registers 4

    .line 135
    sget-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsRetailDemoModeForTesting:Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    .line 136
    sget-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsRetailDemoModeForTesting:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 139
    :cond_b
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->IS_FOR_TEST:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 140
    return v1

    .line 142
    :cond_11
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    move-result-object v0

    .line 144
    .local v0, "instance":Landroid/net/http/internal/org/chromium/base/DeviceInfo;
    iget-object v2, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIsRetailDemoMode:Ljava/lang/Boolean;

    if-eqz v2, :cond_20

    .line 145
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIsRetailDemoMode:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .local v1, "ret":Z
    goto :goto_37

    .line 147
    .end local v1    # "ret":Z
    :cond_20
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 149
    .local v2, "resolver":Landroid/content/ContentResolver;
    const-string v3, "device_demo_mode"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    if-eqz v3, :cond_31

    const/4 v1, 0x1

    .line 150
    .restart local v1    # "ret":Z
    :cond_31
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iput-object v3, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIsRetailDemoMode:Ljava/lang/Boolean;

    .line 152
    .end local v2    # "resolver":Landroid/content/ContentResolver;
    :goto_37
    return v1
.end method

.method public static blacklist isTV()Z
    .registers 1

    .line 111
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iget-boolean v0, v0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isTv:Z

    return v0
.end method

.method public static blacklist isXr()Z
    .registers 1

    .line 131
    sget-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsXrForTesting:Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    sget-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsXrForTesting:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_13

    :cond_b
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    iget-boolean v0, v0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isXr:Z

    :goto_13
    return v0
.end method

.method static synthetic blacklist lambda$setGmsVersionCodeForTest$0()V
    .registers 1

    .line 102
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sGmsVersionCodeForTesting:Ljava/lang/String;

    return-void
.end method

.method static synthetic blacklist lambda$setIsAutomotiveForTesting$1()V
    .registers 1

    .line 107
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsAutomotiveForTesting:Ljava/lang/Boolean;

    return-void
.end method

.method static synthetic blacklist lambda$setIsRetailDemoModeForTesting$3()V
    .registers 1

    .line 178
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsRetailDemoModeForTesting:Ljava/lang/Boolean;

    return-void
.end method

.method static synthetic blacklist lambda$setIsXrForTesting$2()V
    .registers 1

    .line 168
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsXrForTesting:Ljava/lang/Boolean;

    return-void
.end method

.method private static blacklist nativeReadyForFields()V
    .registers 1

    .line 69
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->getInstance()Landroid/net/http/internal/org/chromium/base/DeviceInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->mIDeviceInfo:Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sendToNative(Landroid/net/http/internal/org/chromium/base/IDeviceInfo;)V

    .line 70
    return-void
.end method

.method public static blacklist packageVersionCode(Landroid/content/pm/PackageInfo;)J
    .registers 3
    .param p0, "pi"    # Landroid/content/pm/PackageInfo;

    .line 201
    nop

    .line 202
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist resetIsXrForTesting()V
    .registers 1

    .line 173
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsXrForTesting:Ljava/lang/Boolean;

    .line 174
    return-void
.end method

.method public static blacklist sendToNative(Landroid/net/http/internal/org/chromium/base/IDeviceInfo;)V
    .registers 10
    .param p0, "info"    # Landroid/net/http/internal/org/chromium/base/IDeviceInfo;

    .line 73
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/DeviceInfoJni;->get()Landroid/net/http/internal/org/chromium/base/DeviceInfo$Natives;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->gmsVersionCode:Ljava/lang/String;

    iget-boolean v2, p0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isTv:Z

    iget-boolean v3, p0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isAutomotive:Z

    iget-boolean v4, p0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isFoldable:Z

    iget-boolean v5, p0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isDesktop:Z

    iget v6, p0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->vulkanDeqpLevel:I

    .line 81
    sget-object v7, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsXrForTesting:Ljava/lang/Boolean;

    if-eqz v7, :cond_1b

    sget-object v7, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsXrForTesting:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    goto :goto_1d

    :cond_1b
    iget-boolean v7, p0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->isXr:Z

    :goto_1d
    iget-boolean v8, p0, Landroid/net/http/internal/org/chromium/base/IDeviceInfo;->wasLaunchedOnLargeDisplay:Z

    .line 74
    invoke-interface/range {v0 .. v8}, Landroid/net/http/internal/org/chromium/base/DeviceInfo$Natives;->fillFields(Ljava/lang/String;ZZZZIZZ)V

    .line 83
    return-void
.end method

.method public static blacklist setGmsVersionCodeForTest(Ljava/lang/String;)V
    .registers 2
    .param p0, "gmsVersionCode"    # Ljava/lang/String;

    .line 99
    sput-object p0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sGmsVersionCodeForTesting:Ljava/lang/String;

    .line 102
    new-instance v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/DeviceInfo$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 103
    return-void
.end method

.method public static blacklist setIsAutomotiveForTesting(Z)V
    .registers 2
    .param p0, "isAutomotive"    # Z

    .line 106
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsAutomotiveForTesting:Ljava/lang/Boolean;

    .line 107
    new-instance v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/DeviceInfo$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 108
    return-void
.end method

.method public static blacklist setIsRetailDemoModeForTesting(Z)V
    .registers 2
    .param p0, "value"    # Z

    .line 177
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsRetailDemoModeForTesting:Ljava/lang/Boolean;

    .line 178
    new-instance v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/DeviceInfo$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 179
    return-void
.end method

.method public static blacklist setIsXrForTesting(Z)V
    .registers 2
    .param p0, "value"    # Z

    .line 167
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo;->sIsXrForTesting:Ljava/lang/Boolean;

    .line 168
    new-instance v0, Landroid/net/http/internal/org/chromium/base/DeviceInfo$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/DeviceInfo$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 169
    return-void
.end method
