.class public Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;
.super Ljava/lang/Object;
.source "TnAutomaticBrightnessControllerExImpl.java"

# interfaces
.implements Lcom/android/server/display/ITnAutomaticBrightnessControllerEx;


# static fields
.field public static final TAG:Ljava/lang/String; = "TnAutomaticBrightnessControllerExImpl"


# instance fields
.field HBM_DEBUG:Z

.field private mAppliedDimming:Z

.field private mContentResolver:Landroid/content/ContentResolver;

.field private mContext:Landroid/content/Context;

.field private mCurLux:F

.field private mCurReceiverLuxTime:J

.field private mDisplayDevice:Lcom/android/server/display/DisplayDevice;

.field private mDisplayStatus:I

.field private mDreLastValue:Ljava/lang/String;

.field private mDreValue:Ljava/lang/String;

.field private mExtraBrightnessObserver:Landroid/database/ContentObserver;

.field private mExtraBrightnessStatus:I

.field private mHandler:Landroid/os/Handler;

.field private mHbmLastValue:Ljava/lang/String;

.field private mHbmValue:Ljava/lang/String;

.field private mKeyguardManager:Landroid/app/KeyguardManager;

.field private mLastExtraBriStatus:Ljava/lang/String;

.field private mPowerManager:Landroid/os/PowerManager;

.field private mRestrictBrightnessObserver:Landroid/database/ContentObserver;

.field private mRestrictBrightnessStatus:I

.field private mSwitcExtraBriRunnable:Ljava/lang/Runnable;

.field private mSwitchHBMRunnable:Ljava/lang/Runnable;

.field private mTriggerTime:J


# direct methods
.method public static synthetic $r8$lambda$4Imjz3Ss2w_NwfLbjZc8L5pOPv8(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->lambda$new$0(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmHbmValue(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmValue:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpreUpdateExtraBriStatus(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->preUpdateExtraBriStatus()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mswitchExtraBrightness(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->switchExtraBrightness()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "userdebug"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->HBM_DEBUG:Z

    .line 49
    const-string v0, "0"

    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmValue:Ljava/lang/String;

    .line 50
    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    .line 51
    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mDreValue:Ljava/lang/String;

    .line 52
    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mDreLastValue:Ljava/lang/String;

    .line 53
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mTriggerTime:J

    .line 54
    iput-wide v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mCurReceiverLuxTime:J

    .line 57
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mAppliedDimming:Z

    .line 70
    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mLastExtraBriStatus:Ljava/lang/String;

    .line 72
    new-instance v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$1;

    invoke-direct {v0, p0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$1;-><init>(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;)V

    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    .line 79
    new-instance v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$2;

    invoke-direct {v0, p0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$2;-><init>(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;)V

    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitcExtraBriRunnable:Ljava/lang/Runnable;

    .line 87
    iput-object p1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mContext:Landroid/content/Context;

    .line 88
    iput-object p2, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    .line 89
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mContext:Landroid/content/Context;

    const-string v2, "power"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mPowerManager:Landroid/os/PowerManager;

    .line 90
    iput-boolean v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mAppliedDimming:Z

    .line 91
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mContext:Landroid/content/Context;

    const-class v2, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mKeyguardManager:Landroid/app/KeyguardManager;

    .line 92
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mKeyguardManager:Landroid/app/KeyguardManager;

    if-eqz v0, :cond_63

    .line 93
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mKeyguardManager:Landroid/app/KeyguardManager;

    new-instance v2, Landroid/os/HandlerExecutor;

    iget-object v3, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    invoke-direct {v2, v3}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    new-instance v3, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/KeyguardManager;->addKeyguardLockedStateListener(Ljava/util/concurrent/Executor;Landroid/app/KeyguardManager$KeyguardLockedStateListener;)V

    .line 106
    :cond_63
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mContentResolver:Landroid/content/ContentResolver;

    .line 108
    invoke-direct {p0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->preUpdateExtraBriStatus()V

    .line 110
    new-instance v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$3;

    iget-object v2, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v2}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$3;-><init>(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mExtraBrightnessObserver:Landroid/database/ContentObserver;

    .line 117
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mContentResolver:Landroid/content/ContentResolver;

    .line 118
    const-string v2, "extra_brightness_enabled"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mExtraBrightnessObserver:Landroid/database/ContentObserver;

    .line 117
    invoke-virtual {v0, v2, v1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 122
    new-instance v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$4;

    iget-object v2, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v2}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$4;-><init>(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mRestrictBrightnessObserver:Landroid/database/ContentObserver;

    .line 129
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mContentResolver:Landroid/content/ContentResolver;

    .line 130
    const-string v2, "screen_brightness_mode"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mRestrictBrightnessObserver:Landroid/database/ContentObserver;

    .line 129
    invoke-virtual {v0, v2, v1, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 134
    return-void
.end method

.method private isInteractive()Z
    .registers 2

    .line 310
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mPowerManager:Landroid/os/PowerManager;

    if-nez v0, :cond_6

    .line 311
    const/4 v0, 0x0

    return v0

    .line 313
    :cond_6
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mPowerManager:Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    return v0
.end method

.method private isKeyguardLocked()Z
    .registers 3

    .line 227
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mKeyguardManager:Landroid/app/KeyguardManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    .line 228
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mKeyguardManager:Landroid/app/KeyguardManager;

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    return v1

    .line 230
    :cond_b
    return v1
.end method

.method private synthetic lambda$new$0(Z)V
    .registers 6
    .param p1, "isKeyguardLocked"    # Z

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onKeyguardLockedStateChanged, isKeyguardLocked: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mCurLux : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mCurLux:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnAutomaticBrightnessControllerExImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    if-nez p1, :cond_50

    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmValue:Ljava/lang/String;

    const-string v1, "2"

    if-ne v0, v1, :cond_50

    .line 97
    iget v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mCurLux:F

    const v1, 0x461c4000    # 10000.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_38

    const-string v0, "1"

    goto :goto_3a

    :cond_38
    const-string v0, "0"

    :goto_3a
    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmValue:Ljava/lang/String;

    .line 98
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_50

    .line 99
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 100
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 103
    :cond_50
    return-void
.end method

.method private preUpdateExtraBriStatus()V
    .registers 7

    .line 143
    const-string v0, "TnAutomaticBrightnessControllerExImpl"

    :try_start_2
    iget-object v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mContentResolver:Landroid/content/ContentResolver;

    const-string v2, "extra_brightness_enabled"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mExtraBrightnessStatus:I

    .line 145
    iget-object v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mContentResolver:Landroid/content/ContentResolver;

    const-string v2, "screen_brightness_mode"

    const/4 v4, -0x2

    invoke-static {v1, v2, v3, v4}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1b

    move v1, v2

    goto :goto_1c

    :cond_1b
    move v1, v3

    .line 150
    .local v1, "screenBrightnessModeSetting":Z
    :goto_1c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "preUpdateExtraBriStatus, mExtraBrightnessStatus: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mExtraBrightnessStatus:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " screenBrightnessModeSetting="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " mRestrictBrightnessStatus="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mRestrictBrightnessStatus:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    if-eqz v1, :cond_4f

    .line 154
    iput v3, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mRestrictBrightnessStatus:I

    goto :goto_60

    .line 155
    :cond_4f
    iget v4, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mExtraBrightnessStatus:I

    if-nez v4, :cond_56

    .line 156
    iput v2, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mRestrictBrightnessStatus:I

    goto :goto_60

    .line 157
    :cond_56
    iget v4, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mExtraBrightnessStatus:I

    if-ne v4, v2, :cond_5e

    .line 158
    const/4 v2, 0x2

    iput v2, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mRestrictBrightnessStatus:I

    goto :goto_60

    .line 160
    :cond_5e
    iput v3, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mRestrictBrightnessStatus:I

    .line 163
    :goto_60
    iget-object v2, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitcExtraBriRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_67} :catch_69

    .line 166
    nop

    .end local v1    # "screenBrightnessModeSetting":Z
    goto :goto_80

    .line 164
    :catch_69
    move-exception v1

    .line 165
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "preUpdateExtraBriStatus update error "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_80
    return-void
.end method

.method private switchDRE(Ljava/lang/String;)V
    .registers 2
    .param p1, "curvalue"    # Ljava/lang/String;

    .line 286
    return-void
.end method

.method private switchExtraBrightness()V
    .registers 4

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "switchExtraBrightness, mRestrictBrightnessStatus: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mRestrictBrightnessStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mLastExtraBriStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mLastExtraBriStatus:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnAutomaticBrightnessControllerExImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    iget v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mRestrictBrightnessStatus:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mLastExtraBriStatus:Ljava/lang/String;

    const-string v2, "/proc/lcd_info/extra_brightness"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->writeFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mLastExtraBriStatus:Ljava/lang/String;

    .line 139
    return-void
.end method

.method private writeFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .param p1, "filename"    # Ljava/lang/String;
    .param p2, "curvalue"    # Ljava/lang/String;
    .param p3, "lastvalue"    # Ljava/lang/String;

    .line 289
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 290
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 291
    const/4 v1, 0x0

    .line 293
    .local v1, "secure_file":Ljava/io/RandomAccessFile;
    :try_start_c
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v2, v0, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v2

    .line 294
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/RandomAccessFile;->write([B)V

    .line 295
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1e
    .catch Ljava/io/FileNotFoundException; {:try_start_c .. :try_end_1e} :catch_2a
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_1e} :catch_25
    .catch Ljava/lang/NumberFormatException; {:try_start_c .. :try_end_1e} :catch_20

    .line 296
    move-object p3, p2

    .line 297
    return-object p3

    .line 302
    :catch_20
    move-exception v2

    .line 303
    .local v2, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->printStackTrace()V

    goto :goto_2f

    .line 300
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :catch_25
    move-exception v2

    .line 301
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .end local v2    # "e":Ljava/io/IOException;
    goto :goto_2e

    .line 298
    :catch_2a
    move-exception v2

    .line 299
    .local v2, "e":Ljava/io/FileNotFoundException;
    invoke-virtual {v2}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 304
    .end local v2    # "e":Ljava/io/FileNotFoundException;
    :goto_2e
    nop

    .line 306
    .end local v1    # "secure_file":Ljava/io/RandomAccessFile;
    :cond_2f
    :goto_2f
    return-object p3
.end method


# virtual methods
.method public setDisplayDevice(Lcom/android/server/display/DisplayDevice;)V
    .registers 2
    .param p1, "device"    # Lcom/android/server/display/DisplayDevice;

    .line 272
    iput-object p1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    .line 273
    return-void
.end method

.method public declared-synchronized switchHBM(Ljava/lang/String;)V
    .registers 5
    .param p1, "value"    # Ljava/lang/String;

    monitor-enter p0

    .line 247
    :try_start_1
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_92

    if-eqz v0, :cond_b

    .line 248
    monitor-exit p0

    return-void

    .line 250
    :cond_b
    :try_start_b
    const-string v0, "TnAutomaticBrightnessControllerExImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "switchHBM  value  = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mHbmLastValue="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mDisplayDevice="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    iget-wide v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mCurReceiverLuxTime:J

    iput-wide v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mTriggerTime:J

    .line 252
    const-string v0, "/proc/lcd_info/backlight_hbm"

    iget-object v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->writeFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    .line 254
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    if-eqz v0, :cond_5c

    const-string v0, "1"

    iget-object v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 255
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mDisplayDevice:Lcom/android/server/display/DisplayDevice;

    invoke-virtual {v0}, Lcom/android/server/display/DisplayDevice;->updateExtraBrightness()V
    :try_end_5c
    .catchall {:try_start_b .. :try_end_5c} :catchall_92

    .line 259
    .end local p0    # "this":Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;
    :cond_5c
    :try_start_5c
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_77

    .line 260
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "default_hbm_open"

    iget-object v2, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_75
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_75} :catch_76
    .catchall {:try_start_5c .. :try_end_75} :catchall_92

    goto :goto_77

    .line 262
    :catch_76
    move-exception v0

    :cond_77
    :goto_77
    nop

    .line 264
    :try_start_78
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    const-string v1, "2"

    if-eq v0, v1, :cond_8b

    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    const-string v1, "1"

    if-ne v0, v1, :cond_85

    goto :goto_8b

    .line 267
    :cond_85
    const-string v0, "0"

    invoke-direct {p0, v0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->switchDRE(Ljava/lang/String;)V

    goto :goto_90

    .line 265
    :cond_8b
    :goto_8b
    const-string v0, "1"

    invoke-direct {p0, v0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->switchDRE(Ljava/lang/String;)V
    :try_end_90
    .catchall {:try_start_78 .. :try_end_90} :catchall_92

    .line 269
    :goto_90
    monitor-exit p0

    return-void

    .line 246
    .end local p1    # "value":Ljava/lang/String;
    :catchall_92
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public updateDimStatus(ZI)V
    .registers 7
    .param p1, "isDim"    # Z
    .param p2, "displayStatus"    # I

    .line 235
    iput-boolean p1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mAppliedDimming:Z

    .line 236
    iget-boolean v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mAppliedDimming:Z

    if-nez v0, :cond_9

    const/4 v0, 0x1

    if-ne p2, v0, :cond_21

    .line 237
    :cond_9
    const-string v0, "0"

    iput-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmValue:Ljava/lang/String;

    .line 238
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_21

    .line 239
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 240
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 244
    :cond_21
    return-void
.end method

.method public updateHBMWhenLightSensorChange(JFLandroid/os/Handler;)V
    .registers 21
    .param p1, "time"    # J
    .param p3, "lux"    # F
    .param p4, "handler"    # Landroid/os/Handler;

    .line 170
    move-object/from16 v0, p0

    move/from16 v1, p3

    move-object/from16 v2, p4

    iput-object v2, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    .line 171
    iput v1, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mCurLux:F

    .line 172
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mCurReceiverLuxTime:J

    .line 173
    iget-wide v3, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mCurReceiverLuxTime:J

    iget-wide v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mTriggerTime:J

    sub-long/2addr v3, v5

    .line 174
    .local v3, "timegap":J
    const-wide/16 v5, 0x898

    cmp-long v7, v3, v5

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x64

    const-string v12, "2"

    const-string v13, "0"

    const v14, 0x461c4000    # 10000.0f

    const-string v15, "1"

    const/4 v5, 0x0

    if-lez v7, :cond_c6

    .line 175
    iget-boolean v6, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->HBM_DEBUG:Z

    if-eqz v6, :cond_69

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "updateHBMWhenLightSensorChange  isInteractive  = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->isInteractive()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "  lux = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " mAppliedDimming="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v7, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mAppliedDimming:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " time ="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "TnAutomaticBrightnessControllerExImpl"

    invoke-static {v7, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    :cond_69
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->isInteractive()Z

    move-result v6

    if-eqz v6, :cond_9e

    .line 178
    cmpl-float v6, v1, v14

    if-ltz v6, :cond_84

    iget-boolean v6, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mAppliedDimming:Z

    if-nez v6, :cond_84

    .line 180
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->isKeyguardLocked()Z

    move-result v6

    if-eqz v6, :cond_7e

    goto :goto_7f

    :cond_7e
    move-object v12, v15

    :goto_7f
    iput-object v12, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmValue:Ljava/lang/String;

    .line 181
    iput-boolean v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mAppliedDimming:Z

    goto :goto_8a

    .line 182
    :cond_84
    cmpg-float v5, v1, v14

    if-gez v5, :cond_8a

    .line 183
    iput-object v13, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmValue:Ljava/lang/String;

    .line 185
    :cond_8a
    :goto_8a
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    if-eqz v5, :cond_132

    .line 186
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v6, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 187
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v6, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    invoke-virtual {v5, v6, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_132

    .line 190
    :cond_9e
    iput-boolean v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mAppliedDimming:Z

    .line 191
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    invoke-virtual {v5, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b0

    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    invoke-virtual {v5, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_132

    .line 192
    :cond_b0
    iput-object v13, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmValue:Ljava/lang/String;

    .line 193
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    if-eqz v5, :cond_132

    .line 194
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v6, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 195
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v6, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    invoke-virtual {v5, v6, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_132

    .line 199
    :cond_c6
    cmp-long v6, v3, v8

    if-lez v6, :cond_132

    const-wide/16 v6, 0x898

    cmp-long v8, v3, v6

    if-gtz v8, :cond_132

    .line 200
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->isInteractive()Z

    move-result v6

    if-eqz v6, :cond_108

    .line 201
    cmpl-float v6, v1, v14

    if-ltz v6, :cond_eb

    iget-boolean v6, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mAppliedDimming:Z

    if-nez v6, :cond_eb

    .line 203
    invoke-direct/range {p0 .. p0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->isKeyguardLocked()Z

    move-result v6

    if-eqz v6, :cond_e5

    goto :goto_e6

    :cond_e5
    move-object v12, v15

    :goto_e6
    iput-object v12, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmValue:Ljava/lang/String;

    .line 204
    iput-boolean v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mAppliedDimming:Z

    goto :goto_f1

    .line 205
    :cond_eb
    cmpg-float v5, v1, v14

    if-gez v5, :cond_f1

    .line 206
    iput-object v13, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmValue:Ljava/lang/String;

    .line 208
    :cond_f1
    :goto_f1
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    if-eqz v5, :cond_132

    .line 209
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v6, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 210
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v6, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    const-wide/16 v7, 0x898

    sub-long/2addr v7, v3

    add-long/2addr v7, v10

    invoke-virtual {v5, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_132

    .line 213
    :cond_108
    iput-boolean v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mAppliedDimming:Z

    .line 214
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    invoke-virtual {v5, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11a

    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmLastValue:Ljava/lang/String;

    invoke-virtual {v5, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_132

    .line 215
    :cond_11a
    iput-object v13, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHbmValue:Ljava/lang/String;

    .line 216
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    if-eqz v5, :cond_132

    .line 217
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v6, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 218
    iget-object v5, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mHandler:Landroid/os/Handler;

    iget-object v6, v0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->mSwitchHBMRunnable:Ljava/lang/Runnable;

    const-wide/16 v7, 0x898

    sub-long/2addr v7, v3

    add-long/2addr v7, v10

    invoke-virtual {v5, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 223
    :cond_132
    :goto_132
    return-void
.end method
