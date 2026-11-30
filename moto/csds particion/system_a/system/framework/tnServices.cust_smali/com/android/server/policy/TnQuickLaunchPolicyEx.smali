.class public Lcom/android/server/policy/TnQuickLaunchPolicyEx;
.super Ljava/lang/Object;
.source "TnQuickLaunchPolicyEx.java"

# interfaces
.implements Lcom/android/server/policy/ITnQuickLaunchPolicyEx;


# static fields
.field private static final DEBUG_INPUT:Z = true

.field private static final PATH_TAP_TAP_MODE:Ljava/lang/String; = "/sys/class/sensor/m_situ_misc/taptap_set_cali"

.field public static final TAG:Ljava/lang/String; = "TnQuickLaunchImpl"


# instance fields
.field private chooseType:I

.field private volatile isTapTapEnabled:Z

.field mActivityTaskManagerInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mInner:Lcom/android/server/policy/ITnWindowManagerPolicyInner;

.field private mPowerManager:Landroid/os/PowerManager;

.field private mSensorManager:Landroid/hardware/SensorManager;

.field private mStrong:I

.field private mTapTapListener:Landroid/hardware/TriggerEventListener;

.field private mTapTapSensor:Landroid/hardware/Sensor;

.field private mTryPage:I

.field private runnable:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$zePdmJkujnhR1R2iMNdYmuwwBdU(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmPowerManager(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)Landroid/os/PowerManager;
    .registers 1

    iget-object p0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mPowerManager:Landroid/os/PowerManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTryPage(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)I
    .registers 1

    iget p0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mTryPage:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mregisterTapTapSensorLocked(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->registerTapTapSensorLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateStrength(Lcom/android/server/policy/TnQuickLaunchPolicyEx;Landroid/content/ContentResolver;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->updateStrength(Landroid/content/ContentResolver;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSwipe(Lcom/android/server/policy/TnQuickLaunchPolicyEx;Landroid/content/ContentResolver;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->updateSwipe(Landroid/content/ContentResolver;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateTry(Lcom/android/server/policy/TnQuickLaunchPolicyEx;Landroid/content/ContentResolver;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->updateTry(Landroid/content/ContentResolver;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)V
    .registers 3
    .param p1, "inner"    # Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->chooseType:I

    .line 111
    new-instance v0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)V

    iput-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->runnable:Ljava/lang/Runnable;

    .line 76
    iput-object p1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mInner:Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    .line 77
    return-void
.end method

.method private Record()V
    .registers 7

    .line 320
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 321
    .local v0, "packageManager":Landroid/content/pm/PackageManager;
    const-string v1, "com.ape.soundrecorder"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 324
    .local v2, "intent":Landroid/content/Intent;
    const-string v3, "TnQuickLaunchImpl"

    if-nez v2, :cond_16

    .line 325
    const-string v1, "Record: could not launch intent"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    return-void

    .line 330
    :cond_16
    const-string v4, "com.ape.soundrecorder.SoundRecorder"

    invoke-virtual {v2, v1, v4}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 331
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Record: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    :try_start_39
    iget-object v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_3e
    .catch Landroid/content/ActivityNotFoundException; {:try_start_39 .. :try_end_3e} :catch_3f

    .line 338
    goto :goto_56

    .line 336
    :catch_3f
    move-exception v1

    .line 337
    .local v1, "ex":Landroid/content/ActivityNotFoundException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Record app activity is not found, ex = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    .end local v1    # "ex":Landroid/content/ActivityNotFoundException;
    :goto_56
    return-void
.end method

.method private backHome()V
    .registers 5

    .line 292
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 293
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 294
    const-string v1, "android.intent.category.HOME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 297
    :try_start_11
    iget-object v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_16
    .catch Landroid/content/ActivityNotFoundException; {:try_start_11 .. :try_end_16} :catch_17

    .line 300
    goto :goto_30

    .line 298
    :catch_17
    move-exception v1

    .line 299
    .local v1, "ex":Landroid/content/ActivityNotFoundException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Home app activity is not found, ex = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TnQuickLaunchImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    .end local v1    # "ex":Landroid/content/ActivityNotFoundException;
    :goto_30
    return-void
.end method

.method private static echo(ILjava/lang/String;)V
    .registers 6
    .param p0, "msg"    # I
    .param p1, "fileName"    # Ljava/lang/String;

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "echo: msg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fileName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnQuickLaunchImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    :try_start_22
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_27} :catch_42

    .line 122
    .local v0, "fos":Ljava/io/FileOutputStream;
    :try_start_27
    const-string v2, "write to file"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    add-int/lit8 v2, p0, 0x30

    invoke-virtual {v0, v2}, Ljava/io/FileOutputStream;->write(I)V

    .line 124
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_34
    .catchall {:try_start_27 .. :try_end_34} :catchall_38

    .line 125
    :try_start_34
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_37} :catch_42

    .line 127
    .end local v0    # "fos":Ljava/io/FileOutputStream;
    goto :goto_48

    .line 121
    .restart local v0    # "fos":Ljava/io/FileOutputStream;
    :catchall_38
    move-exception v2

    :try_start_39
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_41

    :catchall_3d
    move-exception v3

    :try_start_3e
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "msg":I
    .end local p1    # "fileName":Ljava/lang/String;
    :goto_41
    throw v2
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_42} :catch_42

    .line 125
    .end local v0    # "fos":Ljava/io/FileOutputStream;
    .restart local p0    # "msg":I
    .restart local p1    # "fileName":Ljava/lang/String;
    :catch_42
    move-exception v0

    .line 126
    .local v0, "ex":Ljava/io/IOException;
    const-string v2, "Can\'t write to file"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 128
    .end local v0    # "ex":Ljava/io/IOException;
    :goto_48
    return-void
.end method

.method private initSettingsObserver()V
    .registers 6

    .line 160
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 161
    .local v0, "resolver":Landroid/content/ContentResolver;
    new-instance v1, Lcom/android/server/policy/TnQuickLaunchPolicyEx$2;

    iget-object v2, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, v2, v0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx$2;-><init>(Lcom/android/server/policy/TnQuickLaunchPolicyEx;Landroid/os/Handler;Landroid/content/ContentResolver;)V

    .line 173
    .local v1, "observer":Landroid/database/ContentObserver;
    invoke-direct {p0, v0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->updateSwipe(Landroid/content/ContentResolver;)V

    .line 174
    invoke-direct {p0, v0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->updateStrength(Landroid/content/ContentResolver;)V

    .line 175
    invoke-direct {p0, v0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->updateTry(Landroid/content/ContentResolver;)V

    .line 176
    const-string v2, "key_disabled_quick_swipe"

    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, -0x1

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 177
    const-string v2, "quick_tap_choose_to_launch"

    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 178
    const-string v2, "quick_tap_choose_to_try"

    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 179
    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 1

    .line 111
    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->initSettingsObserver()V

    return-void
.end method

.method private launchRecentApp()V
    .registers 6

    .line 263
    const-class v0, Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/ActivityTaskManagerInternal;

    iput-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mActivityTaskManagerInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    .line 264
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mActivityTaskManagerInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerInternal;->getMostRecentTaskFromBackground()Landroid/app/ActivityManager$RecentTaskInfo;

    move-result-object v0

    .line 265
    .local v0, "targetTask":Landroid/app/ActivityManager$RecentTaskInfo;
    const-string v1, "TnQuickLaunchImpl"

    if-nez v0, :cond_1a

    .line 267
    const-string v2, "No recent task available! skip!"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    return-void

    .line 273
    :cond_1a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Starting task from recents. id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Landroid/app/ActivityManager$RecentTaskInfo;->id:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", persistentId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", topActivity="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/app/ActivityManager$RecentTaskInfo;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", baseIntent="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Landroid/app/ActivityManager$RecentTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    :try_start_56
    invoke-static {}, Landroid/app/ActivityTaskManager;->getService()Landroid/app/IActivityTaskManager;

    move-result-object v2

    iget v3, v0, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/app/IActivityTaskManager;->startActivityFromRecents(ILandroid/os/Bundle;)I
    :try_end_60
    .catch Landroid/os/RemoteException; {:try_start_56 .. :try_end_60} :catch_61
    .catch Ljava/lang/IllegalArgumentException; {:try_start_56 .. :try_end_60} :catch_61

    .line 288
    goto :goto_80

    .line 286
    :catch_61
    move-exception v2

    .line 287
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to start task "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v0, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " from recents"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 289
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_80
    return-void
.end method

.method private openApp()V
    .registers 9

    .line 237
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "quick_tap_choose_packagename"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 238
    .local v0, "packageName":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "quick_tap_choose_classname"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 239
    .local v1, "className":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 240
    .local v2, "packageManager":Landroid/content/pm/PackageManager;
    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 242
    .local v3, "intent":Landroid/content/Intent;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, "TnQuickLaunchImpl"

    if-nez v4, :cond_78

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_31

    goto :goto_78

    .line 247
    :cond_31
    if-nez v3, :cond_39

    .line 248
    const-string v4, "openApp: could not launch intent"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    return-void

    .line 252
    :cond_39
    invoke-virtual {v3, v0, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 253
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "openApp: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    :try_start_5a
    iget-object v4, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_5f
    .catch Landroid/content/ActivityNotFoundException; {:try_start_5a .. :try_end_5f} :catch_60

    .line 259
    goto :goto_77

    .line 257
    :catch_60
    move-exception v4

    .line 258
    .local v4, "ex":Landroid/content/ActivityNotFoundException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "openApp, app activity is not found, ex = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    .end local v4    # "ex":Landroid/content/ActivityNotFoundException;
    :goto_77
    return-void

    .line 243
    :cond_78
    :goto_78
    const-string v4, "openApp: packageName or classname is null,skip"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    return-void
.end method

.method private playMusic()V
    .registers 5

    .line 313
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 315
    .local v0, "mAudioManager":Landroid/media/AudioManager;
    new-instance v1, Landroid/view/KeyEvent;

    const/4 v2, 0x0

    const/16 v3, 0x55

    invoke-direct {v1, v2, v3}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 316
    new-instance v1, Landroid/view/KeyEvent;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v3}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 317
    return-void
.end method

.method private registerTapTapSensorLocked()V
    .registers 6

    .line 130
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    const-string v1, "TnQuickLaunchImpl"

    if-nez v0, :cond_c

    .line 131
    const-string v0, "SensorManager has not been initialized"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    return-void

    .line 134
    :cond_c
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 136
    .local v2, "origId":J
    :try_start_10
    const-string v0, "Tap tap sensor registered"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mTapTapListener:Landroid/hardware/TriggerEventListener;

    iget-object v4, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mTapTapSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, v1, v4}, Landroid/hardware/SensorManager;->requestTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z
    :try_end_1e
    .catchall {:try_start_10 .. :try_end_1e} :catchall_23

    .line 139
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 140
    nop

    .line 141
    return-void

    .line 139
    :catchall_23
    move-exception v0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 140
    throw v0
.end method

.method private saveStrongTapSetting()V
    .registers 3

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saveStrongTapSetting  mStrong =  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mStrong:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnQuickLaunchImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    iget v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mStrong:I

    const-string v1, "/sys/class/sensor/m_situ_misc/taptap_set_cali"

    invoke-static {v0, v1}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->echo(ILjava/lang/String;)V

    .line 116
    return-void
.end method

.method private screenRecorder()V
    .registers 4

    .line 304
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.screenrecord.action.show"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 305
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 306
    return-void
.end method

.method private takeScreenshot()V
    .registers 2

    .line 309
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mInner:Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    invoke-interface {v0}, Lcom/android/server/policy/ITnWindowManagerPolicyInner;->takeScreenshot()V

    .line 310
    return-void
.end method

.method private unregisterTapTapSensorLocked()V
    .registers 7

    .line 145
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    const-string v1, "TnQuickLaunchImpl"

    if-nez v0, :cond_c

    .line 146
    const-string v0, "SensorManager has not been initialized"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    return-void

    .line 149
    :cond_c
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 151
    .local v2, "origId":J
    :try_start_10
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v4, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mTapTapListener:Landroid/hardware/TriggerEventListener;

    iget-object v5, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mTapTapSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, v4, v5}, Landroid/hardware/SensorManager;->cancelTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 152
    const-string v0, "Unregister tap tap sensor"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catchall {:try_start_10 .. :try_end_21} :catchall_26

    .line 155
    :cond_21
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 156
    nop

    .line 157
    return-void

    .line 155
    :catchall_26
    move-exception v0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 156
    throw v0
.end method

.method private updateStrength(Landroid/content/ContentResolver;)V
    .registers 6
    .param p1, "resolver"    # Landroid/content/ContentResolver;

    .line 192
    iget v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mStrong:I

    .line 193
    .local v0, "tmp":I
    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "quick_tap_choose_to_launch"

    invoke-static {p1, v3, v1, v2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v1

    iput v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mStrong:I

    .line 195
    iget v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mStrong:I

    if-eq v1, v0, :cond_13

    .line 196
    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->saveStrongTapSetting()V

    .line 198
    :cond_13
    return-void
.end method

.method private updateSwipe(Landroid/content/ContentResolver;)V
    .registers 5
    .param p1, "resolver"    # Landroid/content/ContentResolver;

    .line 182
    const/4 v0, -0x2

    const-string v1, "key_disabled_quick_swipe"

    const/4 v2, 0x0

    invoke-static {p1, v1, v2, v0}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    if-eqz v0, :cond_b

    const/4 v2, 0x1

    :cond_b
    iput-boolean v2, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->isTapTapEnabled:Z

    .line 184
    iget-boolean v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->isTapTapEnabled:Z

    if-nez v0, :cond_15

    .line 185
    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->unregisterTapTapSensorLocked()V

    goto :goto_18

    .line 187
    :cond_15
    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->registerTapTapSensorLocked()V

    .line 189
    :goto_18
    return-void
.end method

.method private updateTry(Landroid/content/ContentResolver;)V
    .registers 4
    .param p1, "resolver"    # Landroid/content/ContentResolver;

    .line 201
    const-string v0, "quick_tap_choose_to_try"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v1}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    iput v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mTryPage:I

    .line 203
    return-void
.end method


# virtual methods
.method public handleQuickLaunch()V
    .registers 4

    .line 207
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "quick_choose_to_launch"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->chooseType:I

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleType chooseType : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->chooseType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnQuickLaunchImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    iget v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->chooseType:I

    packed-switch v0, :pswitch_data_4c

    goto :goto_4b

    .line 229
    :pswitch_2f
    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->openApp()V

    .line 230
    goto :goto_4b

    .line 226
    :pswitch_33
    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->launchRecentApp()V

    .line 227
    goto :goto_4b

    .line 223
    :pswitch_37
    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->backHome()V

    .line 224
    goto :goto_4b

    .line 220
    :pswitch_3b
    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->screenRecorder()V

    .line 221
    goto :goto_4b

    .line 217
    :pswitch_3f
    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->takeScreenshot()V

    .line 218
    goto :goto_4b

    .line 214
    :pswitch_43
    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->playMusic()V

    .line 215
    goto :goto_4b

    .line 211
    :pswitch_47
    invoke-direct {p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->Record()V

    .line 212
    nop

    .line 234
    :goto_4b
    return-void

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_47
        :pswitch_43
        :pswitch_3f
        :pswitch_3b
        :pswitch_37
        :pswitch_33
        :pswitch_2f
    .end packed-switch
.end method

.method public init(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 81
    iput-object p1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mContext:Landroid/content/Context;

    .line 82
    iput-object p2, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mHandler:Landroid/os/Handler;

    .line 83
    const-class v0, Landroid/hardware/SensorManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    .line 84
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    const v1, 0x1004f

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(IZ)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mTapTapSensor:Landroid/hardware/Sensor;

    .line 85
    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    iput-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mPowerManager:Landroid/os/PowerManager;

    .line 86
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mTapTapSensor:Landroid/hardware/Sensor;

    const-string v1, "TnQuickLaunchImpl"

    if-nez v0, :cond_30

    .line 87
    const-string v0, "Failed to get tap tap sensor"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    return-void

    .line 90
    :cond_30
    new-instance v0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$1;

    invoke-direct {v0, p0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx$1;-><init>(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)V

    iput-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mTapTapListener:Landroid/hardware/TriggerEventListener;

    .line 107
    const-string v0, "init"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->runnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 109
    return-void
.end method
