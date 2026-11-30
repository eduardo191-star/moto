.class public final Lcom/android/server/policy/TnWindowManagerPolicyEx;
.super Ljava/lang/Object;
.source "TnWindowManagerPolicyEx.java"

# interfaces
.implements Lcom/android/server/policy/ITnWindowManagerPolicyEx;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/policy/TnWindowManagerPolicyEx$SingleTapRule;,
        Lcom/android/server/policy/TnWindowManagerPolicyEx$DoubleTapRule;,
        Lcom/android/server/policy/TnWindowManagerPolicyEx$KeyRule;
    }
.end annotation


# static fields
.field private static final BOTH_BUTTONS_PRESS_DELAY_MS:I = 0x64

.field private static final DEV_PATH_TAP_MODE:Ljava/lang/String; = "/proc/touch_info/tp_gesture_mode"

.field private static final INTERNAL_SYSTEM_WINDOW_PERMISSION:Ljava/lang/String; = "android.permission.INTERNAL_SYSTEM_WINDOW"

.field private static final KEEP_AOD_ON_TIME:I = 0x1388

.field private static final KEYDOWN_REPEAT_COUNT_DEFAULT_VALUE:I = 0x0

.field private static final KEYDOWN_REPEAT_COUNT_LIMIT_VALUE:I = 0x1

.field private static final PRESS_INTERVAL_MS:I = 0x12c

.field private static final PULSE_ACTION:Ljava/lang/String; = "com.android.systemui.doze.pulse"

.field private static final TAG:Ljava/lang/String; = "TnWindowManagerPolicyEx"

.field private static final VIBRATION_DURATION_MS:I = 0x64


# instance fields
.field private mAudioManager:Landroid/media/AudioManager;

.field private mContext:Landroid/content/Context;

.field private mDreamManager:Landroid/service/dreams/DreamManagerInternal;

.field private mHandler:Landroid/os/Handler;

.field private final mInner:Lcom/android/server/policy/ITnWindowManagerPolicyInner;

.field private volatile mIsDoubleTapEnabled:Z

.field private volatile mIsDozeEnabled:Z

.field private volatile mIsInPocket:Z

.field private volatile mIsInteractive:Z

.field private volatile mIsPickUpEnabled:Z

.field private volatile mIsSignificantMoveRegistered:Z

.field private volatile mIsSingleTapEnabled:Z

.field mKeyDownRepeatCount:I

.field private final mPowerLock:Ljava/lang/Object;

.field private mPowerManager:Landroid/os/PowerManager;

.field private mRunnableNext:Ljava/lang/Runnable;

.field private mRunnablePrevious:Ljava/lang/Runnable;

.field private mRunnableVolumeDown:Ljava/lang/Runnable;

.field private mRunnableVolumeUp:Ljava/lang/Runnable;

.field private mSensorManager:Landroid/hardware/SensorManager;

.field private mSignificantMoveListener:Landroid/hardware/TriggerEventListener;

.field private mSignificantMoveSensor:Landroid/hardware/Sensor;

.field private mVibrator:Landroid/os/Vibrator;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsDoubleTapEnabled(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsDoubleTapEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsPickUpEnabled(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsPickUpEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsSignificantMoveRegistered(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsSignificantMoveRegistered:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsSingleTapEnabled(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsSingleTapEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPowerLock(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mPowerLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRunnableNext(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnableNext:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRunnablePrevious(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnablePrevious:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsSignificantMoveRegistered(Lcom/android/server/policy/TnWindowManagerPolicyEx;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsSignificantMoveRegistered:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mdecreaseVolume(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->decreaseVolume()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mincreaseVolume(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->increaseVolume()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misMusicActive(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->isMusicActive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnext(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->next()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprevious(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->previous()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mregisterSignificantMoveSensorLocked(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->registerSignificantMoveSensorLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowAod(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->showAod()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateSettings(Lcom/android/server/policy/TnWindowManagerPolicyEx;Landroid/content/ContentResolver;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->updateSettings(Landroid/content/ContentResolver;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mvibrate(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->vibrate()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwakeUpScreen(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->wakeUpScreen()V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)V
    .registers 3
    .param p1, "inner"    # Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mPowerLock:Ljava/lang/Object;

    .line 92
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mKeyDownRepeatCount:I

    .line 94
    new-instance v0, Lcom/android/server/policy/TnWindowManagerPolicyEx$1;

    invoke-direct {v0, p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx$1;-><init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    iput-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnableNext:Ljava/lang/Runnable;

    .line 105
    new-instance v0, Lcom/android/server/policy/TnWindowManagerPolicyEx$2;

    invoke-direct {v0, p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx$2;-><init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    iput-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnablePrevious:Ljava/lang/Runnable;

    .line 116
    new-instance v0, Lcom/android/server/policy/TnWindowManagerPolicyEx$3;

    invoke-direct {v0, p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx$3;-><init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    iput-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnableVolumeUp:Ljava/lang/Runnable;

    .line 125
    new-instance v0, Lcom/android/server/policy/TnWindowManagerPolicyEx$4;

    invoke-direct {v0, p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx$4;-><init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    iput-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnableVolumeDown:Ljava/lang/Runnable;

    .line 144
    iput-object p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mInner:Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    .line 145
    return-void
.end method

.method private decreaseVolume()V
    .registers 2

    .line 616
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->setVolume(I)V

    .line 617
    return-void
.end method

.method private static echo(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p0, "msg"    # Ljava/lang/String;
    .param p1, "fileName"    # Ljava/lang/String;

    .line 559
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "echo: msg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fileName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnWindowManagerPolicyEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    :try_start_22
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_27} :catch_3e

    .line 562
    .local v0, "fos":Ljava/io/FileOutputStream;
    :try_start_27
    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_30
    .catchall {:try_start_27 .. :try_end_30} :catchall_34

    .line 563
    :try_start_30
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_33} :catch_3e

    .line 565
    .end local v0    # "fos":Ljava/io/FileOutputStream;
    goto :goto_44

    .line 561
    .restart local v0    # "fos":Ljava/io/FileOutputStream;
    :catchall_34
    move-exception v2

    :try_start_35
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_39

    goto :goto_3d

    :catchall_39
    move-exception v3

    :try_start_3a
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "msg":Ljava/lang/String;
    .end local p1    # "fileName":Ljava/lang/String;
    :goto_3d
    throw v2
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_3e} :catch_3e

    .line 563
    .end local v0    # "fos":Ljava/io/FileOutputStream;
    .restart local p0    # "msg":Ljava/lang/String;
    .restart local p1    # "fileName":Ljava/lang/String;
    :catch_3e
    move-exception v0

    .line 564
    .local v0, "ex":Ljava/io/IOException;
    const-string v2, "Can\'t write to file"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 566
    .end local v0    # "ex":Ljava/io/IOException;
    :goto_44
    return-void
.end method

.method private handleKeyDownRepeatCount(Landroid/view/KeyEvent;)V
    .registers 4
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 597
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_d

    .line 598
    iget v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mKeyDownRepeatCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mKeyDownRepeatCount:I

    goto :goto_10

    .line 600
    :cond_d
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mKeyDownRepeatCount:I

    .line 602
    :goto_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Repeat count = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mKeyDownRepeatCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnWindowManagerPolicyEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 603
    return-void
.end method

.method private increaseVolume()V
    .registers 2

    .line 609
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->setVolume(I)V

    .line 610
    return-void
.end method

.method private initSettingsObserver()V
    .registers 6

    .line 389
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 390
    .local v0, "resolver":Landroid/content/ContentResolver;
    new-instance v1, Lcom/android/server/policy/TnWindowManagerPolicyEx$6;

    iget-object v2, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, v2, v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx$6;-><init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;Landroid/os/Handler;Landroid/content/ContentResolver;)V

    .line 397
    .local v1, "observer":Landroid/database/ContentObserver;
    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->updateSettings(Landroid/content/ContentResolver;Z)V

    .line 399
    nop

    .line 400
    const-string v2, "doze_enabled"

    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 399
    const/4 v3, 0x0

    const/4 v4, -0x1

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 402
    nop

    .line 403
    const-string v2, "doze_pulse_on_significant_move"

    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 402
    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 405
    nop

    .line 406
    const-string v2, "doze_tap_gesture"

    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 405
    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 408
    nop

    .line 409
    const-string v2, "gestures_display_to_bright"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 408
    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 411
    return-void
.end method

.method private initSingleKeyGestureRules()V
    .registers 4

    .line 414
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mInner:Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    .line 415
    invoke-interface {v0}, Lcom/android/server/policy/ITnWindowManagerPolicyInner;->getSingleKeyGestureDetector()Lcom/android/server/policy/SingleKeyGestureDetector;

    move-result-object v0

    .line 416
    .local v0, "singleKeyGestureDetector":Lcom/android/server/policy/SingleKeyGestureDetector;
    if-nez v0, :cond_10

    .line 417
    const-string v1, "TnWindowManagerPolicyEx"

    const-string v2, "Failed to get SingleKeyGestureDetector"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    return-void

    .line 421
    :cond_10
    new-instance v1, Lcom/android/server/policy/TnWindowManagerPolicyEx$SingleTapRule;

    invoke-direct {v1, p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx$SingleTapRule;-><init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    invoke-virtual {v0, v1}, Lcom/android/server/policy/SingleKeyGestureDetector;->addRule(Lcom/android/server/policy/SingleKeyGestureDetector$SingleKeyRule;)V

    .line 422
    new-instance v1, Lcom/android/server/policy/TnWindowManagerPolicyEx$DoubleTapRule;

    invoke-direct {v1, p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx$DoubleTapRule;-><init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    invoke-virtual {v0, v1}, Lcom/android/server/policy/SingleKeyGestureDetector;->addRule(Lcom/android/server/policy/SingleKeyGestureDetector$SingleKeyRule;)V

    .line 423
    return-void
.end method

.method private isMusicActive()Z
    .registers 2

    .line 653
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v0, :cond_b

    .line 654
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v0

    return v0

    .line 656
    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method private isValidInterval(Landroid/view/KeyEvent;)Z
    .registers 6
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 639
    if-eqz p1, :cond_13

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDownTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x12c

    cmp-long v0, v0, v2

    if-lez v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    return v0
.end method

.method private next()V
    .registers 2

    .line 663
    const/16 v0, 0x57

    invoke-direct {p0, v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->sendMediaIntent(I)V

    .line 664
    return-void
.end method

.method private previous()V
    .registers 2

    .line 670
    const/16 v0, 0x58

    invoke-direct {p0, v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->sendMediaIntent(I)V

    .line 671
    return-void
.end method

.method private registerSignificantMoveSensorLocked()V
    .registers 7

    .line 279
    iget-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsInteractive:Z

    const-string v1, "TnWindowManagerPolicyEx"

    if-eqz v0, :cond_c

    .line 280
    const-string v0, "Device is interactive, skip to register significant move sensor"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    return-void

    .line 284
    :cond_c
    iget-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsSignificantMoveRegistered:Z

    if-eqz v0, :cond_16

    .line 285
    const-string v0, "Significant move sensor has been registered"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    return-void

    .line 290
    :cond_16
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    if-nez v0, :cond_20

    .line 291
    const-string v0, "SensorManager has not been initialized"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    return-void

    .line 295
    :cond_20
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 297
    .local v2, "origId":J
    :try_start_24
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v4, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSignificantMoveListener:Landroid/hardware/TriggerEventListener;

    iget-object v5, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSignificantMoveSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, v4, v5}, Landroid/hardware/SensorManager;->requestTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsSignificantMoveRegistered:Z

    .line 299
    iget-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsSignificantMoveRegistered:Z

    if-nez v0, :cond_39

    .line 300
    const-string v0, "Failed to register significant move sensor"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_39
    .catchall {:try_start_24 .. :try_end_39} :catchall_3e

    .line 303
    :cond_39
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 304
    nop

    .line 305
    return-void

    .line 303
    :catchall_3e
    move-exception v0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 304
    throw v0
.end method

.method private saveDoubleTapSetting(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    .line 354
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saveDoubleTapSetting: enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnWindowManagerPolicyEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    iput-boolean p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsDoubleTapEnabled:Z

    .line 356
    if-eqz p1, :cond_1e

    const/4 v0, 0x2

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    iget-boolean v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsSingleTapEnabled:Z

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/proc/touch_info/tp_gesture_mode"

    invoke-static {v0, v1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->echo(Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    return-void
.end method

.method private saveDozeStateSetting(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    .line 333
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Doze state changed: isDozeEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnWindowManagerPolicyEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    iput-boolean p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsDozeEnabled:Z

    .line 335
    return-void
.end method

.method private savePickUpSetting(Z)V
    .registers 5
    .param p1, "enabled"    # Z

    .line 338
    const-string v0, "TnWindowManagerPolicyEx"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "savePickUpSetting: enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    iput-boolean p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsPickUpEnabled:Z

    .line 340
    if-nez p1, :cond_27

    .line 341
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mPowerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 342
    :try_start_1f
    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->unregisterSignificantMoveSensorLocked()V

    .line 343
    monitor-exit v0

    goto :goto_27

    :catchall_24
    move-exception v1

    monitor-exit v0
    :try_end_26
    .catchall {:try_start_1f .. :try_end_26} :catchall_24

    throw v1

    .line 345
    :cond_27
    :goto_27
    return-void
.end method

.method private saveSingleTapSetting(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    .line 348
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saveSingleTapSetting: enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnWindowManagerPolicyEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    iput-boolean p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsSingleTapEnabled:Z

    .line 350
    iget-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsDoubleTapEnabled:Z

    if-eqz v0, :cond_20

    const/4 v0, 0x2

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    add-int/2addr v0, p1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/proc/touch_info/tp_gesture_mode"

    invoke-static {v0, v1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->echo(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    return-void
.end method

.method private sendMediaIntent(I)V
    .registers 5
    .param p1, "keyCode"    # I

    .line 677
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mAudioManager:Landroid/media/AudioManager;

    const-string v1, "TnWindowManagerPolicyEx"

    if-nez v0, :cond_b

    .line 678
    const-string v0, "MediaKeyEvent fail - Couldn\'t dispatch media key eventdue to null AudioManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MediaKeyEvent - Dispatched - Dispatching media key event for key code:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 683
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Landroid/view/KeyEvent;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p1}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 684
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mAudioManager:Landroid/media/AudioManager;

    new-instance v1, Landroid/view/KeyEvent;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 685
    return-void
.end method

.method private setVolume(I)V
    .registers 7
    .param p1, "step"    # I

    .line 625
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v0, :cond_37

    .line 626
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    .line 627
    .local v0, "volume":I
    iget-object v2, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mAudioManager:Landroid/media/AudioManager;

    add-int v3, v0, p1

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v3, v4}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 628
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setVolume from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int v2, v0, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnWindowManagerPolicyEx"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    .end local v0    # "volume":I
    :cond_37
    return-void
.end method

.method private showAod()Z
    .registers 7

    .line 526
    const-string v0, "Show AOD"

    const-string v1, "TnWindowManagerPolicyEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    iget-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsDozeEnabled:Z

    const/4 v2, 0x0

    if-nez v0, :cond_12

    .line 528
    const-string v0, "Doze is not enabled"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 529
    return v2

    .line 532
    :cond_12
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mDreamManager:Landroid/service/dreams/DreamManagerInternal;

    if-nez v0, :cond_1c

    .line 533
    const-string v0, "DreamManager has not been initialized"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    return v2

    .line 537
    :cond_1c
    iget-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsInPocket:Z

    if-eqz v0, :cond_26

    .line 538
    const-string v0, "Device is in pocket, skip to show AOD"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    return v2

    .line 542
    :cond_26
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 544
    .local v2, "origId":J
    :try_start_2a
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mDreamManager:Landroid/service/dreams/DreamManagerInternal;

    invoke-virtual {v0}, Landroid/service/dreams/DreamManagerInternal;->isDreaming()Z

    move-result v0

    const/4 v4, 0x1

    if-nez v0, :cond_38

    .line 545
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mDreamManager:Landroid/service/dreams/DreamManagerInternal;

    invoke-virtual {v0, v4, v1}, Landroid/service/dreams/DreamManagerInternal;->startDream(ZLjava/lang/String;)V

    .line 547
    :cond_38
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.systemui.doze.pulse"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 548
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 549
    const-string v1, "com.android.systemui"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 550
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mContext:Landroid/content/Context;

    sget-object v5, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v5}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V
    :try_end_50
    .catchall {:try_start_2a .. :try_end_50} :catchall_55

    .line 552
    .end local v0    # "intent":Landroid/content/Intent;
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 553
    nop

    .line 555
    return v4

    .line 552
    :catchall_55
    move-exception v0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 553
    throw v0
.end method

.method private unregisterSignificantMoveSensorLocked()V
    .registers 7

    .line 308
    iget-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsSignificantMoveRegistered:Z

    const-string v1, "TnWindowManagerPolicyEx"

    if-nez v0, :cond_c

    .line 309
    const-string v0, "Significant move sensor has been unregistered"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    return-void

    .line 314
    :cond_c
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    if-nez v0, :cond_16

    .line 315
    const-string v0, "SensorManager has not been initialized"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    return-void

    .line 319
    :cond_16
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 321
    .local v2, "origId":J
    :try_start_1a
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v4, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSignificantMoveListener:Landroid/hardware/TriggerEventListener;

    iget-object v5, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSignificantMoveSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, v4, v5}, Landroid/hardware/SensorManager;->cancelTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 323
    const-string v0, "Failed to unregister significant move sensor"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    :cond_2b
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsSignificantMoveRegistered:Z
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_33

    .line 328
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 329
    nop

    .line 330
    return-void

    .line 328
    :catchall_33
    move-exception v0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 329
    throw v0
.end method

.method private updateSettings(Landroid/content/ContentResolver;Z)V
    .registers 9
    .param p1, "resolver"    # Landroid/content/ContentResolver;
    .param p2, "isFirstTime"    # Z

    .line 361
    const-string v0, "doze_enabled"

    const/4 v1, 0x0

    const/4 v2, -0x2

    invoke-static {p1, v0, v1, v2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_d

    move v0, v3

    goto :goto_e

    :cond_d
    move v0, v1

    .line 364
    .local v0, "isDozeEnabled":Z
    :goto_e
    if-eqz v0, :cond_1a

    const-string v4, "doze_pulse_on_significant_move"

    invoke-static {p1, v4, v1, v2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v4

    if-eqz v4, :cond_1a

    move v4, v3

    goto :goto_1b

    :cond_1a
    move v4, v1

    .line 366
    .local v4, "isPickUpEnabled":Z
    :goto_1b
    if-eqz v0, :cond_27

    const-string v5, "doze_tap_gesture"

    invoke-static {p1, v5, v1, v2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v2

    if-eqz v2, :cond_27

    move v2, v3

    goto :goto_28

    :cond_27
    move v2, v1

    .line 368
    .local v2, "isSingleTapEnabled":Z
    :goto_28
    const-string v5, "gestures_display_to_bright"

    invoke-static {p1, v5, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v5

    if-eqz v5, :cond_31

    move v1, v3

    .line 371
    .local v1, "isDoubleTapEnabled":Z
    :cond_31
    if-nez p2, :cond_37

    iget-boolean v3, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsDozeEnabled:Z

    if-eq v3, v0, :cond_3a

    .line 372
    :cond_37
    invoke-direct {p0, v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->saveDozeStateSetting(Z)V

    .line 375
    :cond_3a
    if-nez p2, :cond_40

    iget-boolean v3, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsPickUpEnabled:Z

    if-eq v3, v4, :cond_43

    .line 376
    :cond_40
    invoke-direct {p0, v4}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->savePickUpSetting(Z)V

    .line 379
    :cond_43
    if-nez p2, :cond_49

    iget-boolean v3, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsSingleTapEnabled:Z

    if-eq v3, v2, :cond_4c

    .line 380
    :cond_49
    invoke-direct {p0, v2}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->saveSingleTapSetting(Z)V

    .line 383
    :cond_4c
    if-nez p2, :cond_52

    iget-boolean v3, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsDoubleTapEnabled:Z

    if-eq v3, v1, :cond_55

    .line 384
    :cond_52
    invoke-direct {p0, v1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->saveDoubleTapSetting(Z)V

    .line 386
    :cond_55
    return-void
.end method

.method private vibrate()V
    .registers 5

    .line 646
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mVibrator:Landroid/os/Vibrator;

    if-eqz v0, :cond_17

    .line 647
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mVibrator:Landroid/os/Vibrator;

    const-wide/16 v1, 0x64

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    .line 648
    const-string v0, "TnWindowManagerPolicyEx"

    const-string v1, "Device vibrate for feedback"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    :cond_17
    return-void
.end method

.method private wakeUpScreen()V
    .registers 8

    .line 504
    const-string v0, "Wake up screen"

    const-string v1, "TnWindowManagerPolicyEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mPowerManager:Landroid/os/PowerManager;

    if-nez v0, :cond_11

    .line 507
    const-string v0, "PowerManager has not been initialized"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    return-void

    .line 511
    :cond_11
    iget-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsInPocket:Z

    if-eqz v0, :cond_1b

    .line 512
    const-string v0, "Device is in pocket, skip to wake up screen"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    return-void

    .line 516
    :cond_1b
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 518
    .local v2, "origId":J
    :try_start_1f
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mPowerManager:Landroid/os/PowerManager;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/16 v6, 0xf

    invoke-virtual {v0, v4, v5, v6, v1}, Landroid/os/PowerManager;->wakeUp(JILjava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_1f .. :try_end_2a} :catchall_2f

    .line 520
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 521
    nop

    .line 522
    return-void

    .line 520
    :catchall_2f
    move-exception v0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 521
    throw v0
.end method


# virtual methods
.method public finishedGoingToSleepGlobal(I)V
    .registers 4
    .param p1, "reason"    # I

    .line 254
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mPowerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 255
    const/4 v1, 0x0

    :try_start_4
    iput-boolean v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsInteractive:Z

    .line 256
    iget-boolean v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsPickUpEnabled:Z

    if-eqz v1, :cond_d

    .line 257
    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->registerSignificantMoveSensorLocked()V

    .line 259
    :cond_d
    monitor-exit v0

    .line 260
    return-void

    .line 259
    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public finishedWakingUpGlobal(I)V
    .registers 2
    .param p1, "reason"    # I

    .line 245
    return-void
.end method

.method public init(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 149
    iput-object p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mContext:Landroid/content/Context;

    .line 150
    iput-object p2, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mHandler:Landroid/os/Handler;

    .line 152
    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    iput-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mPowerManager:Landroid/os/PowerManager;

    .line 154
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mAudioManager:Landroid/media/AudioManager;

    .line 155
    const-string v0, "vibrator"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mVibrator:Landroid/os/Vibrator;

    .line 157
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mPowerManager:Landroid/os/PowerManager;

    if-nez v0, :cond_2e

    .line 158
    const-string v0, "TnWindowManagerPolicyEx"

    const-string v1, "Failed to get PowerManager service"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    return-void

    .line 162
    :cond_2e
    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->initSingleKeyGestureRules()V

    .line 163
    return-void
.end method

.method public isInPocket()Z
    .registers 2

    .line 275
    iget-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsInPocket:Z

    return v0
.end method

.method public resolveMediaControl(Landroid/view/KeyEvent;)V
    .registers 10
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 570
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "resolveMediaControl event = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnWindowManagerPolicyEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 571
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_21

    move v0, v2

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    .line 572
    .local v0, "isDown":Z
    :goto_22
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    .line 573
    .local v3, "keycode":I
    invoke-direct {p0, p1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->handleKeyDownRepeatCount(Landroid/view/KeyEvent;)V

    .line 574
    const-wide/16 v4, 0x12c

    const-wide/16 v6, 0x64

    packed-switch v3, :pswitch_data_7c

    .line 592
    const-string v2, "Ignore event"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7b

    .line 576
    :pswitch_36
    if-eqz v0, :cond_44

    iget v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mKeyDownRepeatCount:I

    if-ne v1, v2, :cond_44

    .line 577
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnablePrevious:Ljava/lang/Runnable;

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_7b

    .line 578
    :cond_44
    invoke-direct {p0, p1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->isValidInterval(Landroid/view/KeyEvent;)Z

    move-result v1

    if-nez v1, :cond_7b

    .line 579
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnablePrevious:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 580
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnableVolumeDown:Ljava/lang/Runnable;

    invoke-virtual {v1, v2, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_7b

    .line 584
    :pswitch_59
    if-eqz v0, :cond_67

    iget v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mKeyDownRepeatCount:I

    if-ne v1, v2, :cond_67

    .line 585
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnableNext:Ljava/lang/Runnable;

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_7b

    .line 586
    :cond_67
    invoke-direct {p0, p1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->isValidInterval(Landroid/view/KeyEvent;)Z

    move-result v1

    if-nez v1, :cond_7b

    .line 587
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnableNext:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 588
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mRunnableVolumeUp:Ljava/lang/Runnable;

    invoke-virtual {v1, v2, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 594
    :cond_7b
    :goto_7b
    return-void

    :pswitch_data_7c
    .packed-switch 0x18
        :pswitch_59
        :pswitch_36
    .end packed-switch
.end method

.method public setInPocket(Z)V
    .registers 5
    .param p1, "isInPocket"    # Z

    .line 264
    iget-boolean v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsInPocket:Z

    if-ne v0, p1, :cond_5

    .line 265
    return-void

    .line 268
    :cond_5
    iput-boolean p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsInPocket:Z

    .line 270
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mInner:Lcom/android/server/policy/ITnWindowManagerPolicyInner;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/policy/TnWindowManagerPolicyEx$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/android/server/policy/TnWindowManagerPolicyEx$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/policy/ITnWindowManagerPolicyInner;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 271
    return-void
.end method

.method public startedGoingToSleepGlobal(I)V
    .registers 2
    .param p1, "reason"    # I

    .line 250
    return-void
.end method

.method public startedWakingUpGlobal(I)V
    .registers 4
    .param p1, "reason"    # I

    .line 235
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mPowerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 236
    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mIsInteractive:Z

    .line 238
    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->unregisterSignificantMoveSensorLocked()V

    .line 239
    monitor-exit v0

    .line 240
    return-void

    .line 239
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public systemReady()V
    .registers 6

    .line 169
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mContext:Landroid/content/Context;

    const-class v1, Landroid/hardware/SensorManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    .line 170
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    const-string v1, "TnWindowManagerPolicyEx"

    if-nez v0, :cond_18

    .line 171
    const-string v0, "Failed to get SensorManager service"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    return-void

    .line 175
    :cond_18
    const-class v0, Landroid/service/dreams/DreamManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/service/dreams/DreamManagerInternal;

    iput-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mDreamManager:Landroid/service/dreams/DreamManagerInternal;

    .line 176
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mDreamManager:Landroid/service/dreams/DreamManagerInternal;

    if-nez v0, :cond_2c

    .line 177
    const-string v0, "Failed to get DreamManager service"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    return-void

    .line 181
    :cond_2c
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 182
    .local v0, "res":Landroid/content/res/Resources;
    if-nez v0, :cond_3a

    .line 183
    const-string v2, "Failed to get Resources"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    return-void

    .line 187
    :cond_3a
    const v2, 0x10e0125

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 189
    .local v2, "significantMoveSensorType":I
    if-gez v2, :cond_5a

    .line 190
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpected significant move sensor type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    return-void

    .line 194
    :cond_5a
    iget-object v3, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSensorManager:Landroid/hardware/SensorManager;

    const/4 v4, 0x1

    invoke-virtual {v3, v2, v4}, Landroid/hardware/SensorManager;->getDefaultSensor(IZ)Landroid/hardware/Sensor;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSignificantMoveSensor:Landroid/hardware/Sensor;

    .line 195
    iget-object v3, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSignificantMoveSensor:Landroid/hardware/Sensor;

    if-nez v3, :cond_6d

    .line 196
    const-string v3, "Failed to get significant move sensor"

    invoke-static {v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    return-void

    .line 200
    :cond_6d
    new-instance v1, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;

    invoke-direct {v1, p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;-><init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    iput-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx;->mSignificantMoveListener:Landroid/hardware/TriggerEventListener;

    .line 230
    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->initSettingsObserver()V

    .line 231
    return-void
.end method
