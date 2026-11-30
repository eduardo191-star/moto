.class public Lcom/android/server/wm/ThreeFingerPointerEventListener;
.super Ljava/lang/Object;
.source "ThreeFingerPointerEventListener.java"

# interfaces
.implements Landroid/view/WindowManagerPolicyConstants$PointerEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/ThreeFingerPointerEventListener$Callbacks;,
        Lcom/android/server/wm/ThreeFingerPointerEventListener$CallTelephonyCallback;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = true

.field private static final DELAY_IS_THREE_TIME:J = 0x32L

.field private static final DELAY_TAKE_TIME:J = 0x190L

.field private static final HANDLER_IS_THREE_TIME_OUT:I = 0x66

.field private static final HANDLER_TAKE_SCREENSHOT:I = 0x65

.field private static final KEY_THREE_FINGER:Ljava/lang/String; = "uni_three_pointer_touch_screenshot"

.field private static final KEY_THREE_FINGER_SCREENSHOT_BLOCKED_APPS:Ljava/lang/String; = "tf_exclude_apps"

.field private static final MARGIN_PER:I = 0x6

.field private static final MOVE_DPI:I = 0xa

.field private static final POINT_COUNT:I = 0x3

.field private static final TAG:Ljava/lang/String; = "ThreeFingerPointerEventListener"


# instance fields
.field private isEnableDetected:Z

.field private isInCallState:Z

.field private isKeyguardLocked:Z

.field private final mBlackList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mCallbacks:Lcom/android/server/wm/ThreeFingerPointerEventListener$Callbacks;

.field private mChooseBlackList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mCurrentFocusWindowName:Ljava/lang/String;

.field private final mHandler:Landroid/os/Handler;

.field private mHasDetected:Z

.field private final mInitPosition:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private mKeyguardManager:Landroid/app/KeyguardManager;

.field private final mKeyguardStateListener:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

.field private mMaxHeight:I

.field private mMaxWidth:I

.field private final mSettingsObserver:Landroid/database/ContentObserver;

.field private mSwipeDistanceThreshold:I

.field private mTelephonyCallback:Lcom/android/server/wm/ThreeFingerPointerEventListener$CallTelephonyCallback;

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mTnPolicy:Lcom/android/server/policy/ITnWindowManagerPolicyEx;

.field private final mTouchRegion:Landroid/graphics/Rect;

.field private settingBlockedName:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$BBO3w72-ABRJmHF-knSoeWoAKoc(Lcom/android/server/wm/ThreeFingerPointerEventListener;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->lambda$new$0(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetisEnableDetected(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isEnableDetected:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmBlackList(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mBlackList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallbacks(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Lcom/android/server/wm/ThreeFingerPointerEventListener$Callbacks;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mCallbacks:Lcom/android/server/wm/ThreeFingerPointerEventListener$Callbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmChooseBlackList(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mChooseBlackList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentFocusWindowName(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mCurrentFocusWindowName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsettingBlockedName(Lcom/android/server/wm/ThreeFingerPointerEventListener;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->settingBlockedName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputisInCallState(Lcom/android/server/wm/ThreeFingerPointerEventListener;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isInCallState:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHasDetected(Lcom/android/server/wm/ThreeFingerPointerEventListener;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHasDetected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetSettingBlockedName(Lcom/android/server/wm/ThreeFingerPointerEventListener;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->getSettingBlockedName()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlog(Lcom/android/server/wm/ThreeFingerPointerEventListener;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateDetectEnable(Lcom/android/server/wm/ThreeFingerPointerEventListener;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->updateDetectEnable()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wm/ThreeFingerPointerEventListener$Callbacks;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "callbacks"    # Lcom/android/server/wm/ThreeFingerPointerEventListener$Callbacks;

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTouchRegion:Landroid/graphics/Rect;

    .line 70
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mInitPosition:Landroid/util/SparseArray;

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mBlackList:Ljava/util/List;

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mChooseBlackList:Ljava/util/List;

    .line 92
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->settingBlockedName:Ljava/lang/String;

    .line 93
    new-instance v0, Lcom/android/server/wm/ThreeFingerPointerEventListener$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wm/ThreeFingerPointerEventListener$1;-><init>(Lcom/android/server/wm/ThreeFingerPointerEventListener;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mSettingsObserver:Landroid/database/ContentObserver;

    .line 120
    new-instance v0, Lcom/android/server/wm/ThreeFingerPointerEventListener$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wm/ThreeFingerPointerEventListener;)V

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mKeyguardStateListener:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

    .line 125
    new-instance v0, Lcom/android/server/wm/ThreeFingerPointerEventListener$2;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/server/wm/ThreeFingerPointerEventListener$2;-><init>(Lcom/android/server/wm/ThreeFingerPointerEventListener;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHandler:Landroid/os/Handler;

    .line 148
    iput-object p1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mContext:Landroid/content/Context;

    .line 149
    iput-object p2, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mCallbacks:Lcom/android/server/wm/ThreeFingerPointerEventListener$Callbacks;

    .line 150
    return-void
.end method

.method private checkProcessedDown(Landroid/view/MotionEvent;)Z
    .registers 6
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 356
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 357
    .local v0, "n":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    if-ge v1, v0, :cond_19

    .line 358
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    .line 359
    .local v2, "id":I
    iget-object v3, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mInitPosition:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_15

    .line 360
    const/4 v3, 0x0

    return v3

    .line 359
    :cond_15
    nop

    .line 357
    .end local v2    # "id":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_19
    nop

    .line 363
    .end local v1    # "i":I
    const/4 v1, 0x1

    return v1
.end method

.method private clear()V
    .registers 2

    .line 300
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mInitPosition:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 301
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHasDetected:Z

    .line 302
    return-void
.end method

.method private dp2px(I)I
    .registers 5
    .param p1, "dp"    # I

    .line 373
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 374
    .local v0, "scale":F
    int-to-float v1, p1

    mul-float/2addr v1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    return v1
.end method

.method private getSettingBlockedName()V
    .registers 3

    .line 112
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "tf_exclude_apps"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->settingBlockedName:Ljava/lang/String;

    .line 113
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->settingBlockedName:Ljava/lang/String;

    if-eqz v0, :cond_42

    .line 114
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->settingBlockedName:Ljava/lang/String;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mChooseBlackList:Ljava/util/List;

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settingBlockedName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->settingBlockedName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ,mChooseBlackList:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mChooseBlackList:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ThreeFingerPointerEventListener"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    :cond_42
    return-void
.end method

.method private initBlackList()V
    .registers 3

    .line 237
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mBlackList:Ljava/util/List;

    const-string v1, "android.accessibilityservice.cts"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mBlackList:Ljava/util/List;

    const-string v1, "com.ape.setupwizard"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mBlackList:Ljava/util/List;

    const-string v1, "com.google.android.setupwizard"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 243
    invoke-direct {p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->getSettingBlockedName()V

    .line 245
    return-void
.end method

.method private isDeviceProvisioned(Landroid/content/Context;)Z
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 400
    const/4 v0, 0x0

    if-eqz p1, :cond_1d

    .line 401
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "device_provisioned"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_1b

    .line 402
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "user_setup_complete"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_1d

    :cond_1b
    const/4 v0, 0x1

    goto :goto_1e

    :cond_1d
    nop

    .line 400
    :goto_1e
    return v0
.end method

.method private synthetic lambda$new$0(Z)V
    .registers 4
    .param p1, "lock"    # Z

    .line 121
    iput-boolean p1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isKeyguardLocked:Z

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isKeyguardLocked:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isKeyguardLocked:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->log(Ljava/lang/String;)V

    .line 123
    return-void
.end method

.method private log(Ljava/lang/String;)V
    .registers 3
    .param p1, "msg"    # Ljava/lang/String;

    .line 379
    const-string v0, "ThreeFingerPointerEventListener"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    return-void
.end method

.method private onPointDown(Landroid/view/MotionEvent;)V
    .registers 12
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 305
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 306
    .local v0, "pointIndex":I
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 307
    .local v1, "pointId":I
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    .line 308
    .local v2, "currentX":F
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    .line 309
    .local v3, "currentY":F
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onPointDown... pointIndex = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", pointId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " currentX = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, ", currentY = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, " mTouchRegion:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTouchRegion:Landroid/graphics/Rect;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->log(Ljava/lang/String;)V

    .line 312
    iget-object v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTouchRegion:Landroid/graphics/Rect;

    float-to-int v5, v2

    float-to-int v6, v3

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Rect;->contains(II)Z

    move-result v4

    const/4 v5, 0x1

    const/16 v6, 0x65

    if-nez v4, :cond_5b

    .line 313
    iput-boolean v5, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHasDetected:Z

    .line 314
    iget-object v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHandler:Landroid/os/Handler;

    invoke-virtual {v4, v6}, Landroid/os/Handler;->removeMessages(I)V

    .line 315
    return-void

    .line 318
    :cond_5b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    .line 319
    .local v4, "numPoints":I
    new-instance v7, Landroid/graphics/PointF;

    invoke-direct {v7, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 320
    .local v7, "p":Landroid/graphics/PointF;
    iget-object v8, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mInitPosition:Landroid/util/SparseArray;

    invoke-virtual {v8, v1, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 321
    const/4 v8, 0x3

    if-ne v4, v8, :cond_7b

    .line 322
    iget-object v5, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHandler:Landroid/os/Handler;

    const/16 v8, 0x66

    invoke-virtual {v5, v8}, Landroid/os/Handler;->removeMessages(I)V

    .line 323
    iget-object v5, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHandler:Landroid/os/Handler;

    const-wide/16 v8, 0x190

    invoke-virtual {v5, v6, v8, v9}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_84

    .line 324
    :cond_7b
    if-le v4, v8, :cond_84

    .line 325
    iput-boolean v5, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHasDetected:Z

    .line 326
    iget-object v5, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHandler:Landroid/os/Handler;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeMessages(I)V

    .line 328
    :cond_84
    :goto_84
    return-void
.end method

.method private onPointUp(Landroid/view/MotionEvent;)V
    .registers 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 350
    const-string v0, "onPointUp"

    invoke-direct {p0, v0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->log(Ljava/lang/String;)V

    .line 351
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHasDetected:Z

    .line 352
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x65

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 353
    return-void
.end method

.method private onPointUpdate(Landroid/view/MotionEvent;)V
    .registers 9
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 331
    invoke-direct {p0, p1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->checkProcessedDown(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 332
    return-void

    .line 334
    :cond_7
    const/4 v0, 0x0

    .line 335
    .local v0, "swipe":Z
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 336
    .local v1, "pointIndex":I
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    .line 337
    .local v2, "pointId":I
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    iget-object v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mInitPosition:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    .line 338
    .local v3, "xDelta":F
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    iget-object v5, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mInitPosition:Landroid/util/SparseArray;

    invoke-virtual {v5, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 339
    .local v4, "yDelta":F
    iget v5, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mSwipeDistanceThreshold:I

    int-to-float v5, v5

    cmpl-float v5, v3, v5

    if-gtz v5, :cond_44

    iget v5, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mSwipeDistanceThreshold:I

    int-to-float v5, v5

    cmpl-float v5, v4, v5

    if-lez v5, :cond_45

    .line 340
    :cond_44
    const/4 v0, 0x1

    .line 342
    :cond_45
    if-eqz v0, :cond_56

    .line 343
    const-string v5, "has move"

    invoke-direct {p0, v5}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->log(Ljava/lang/String;)V

    .line 344
    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHasDetected:Z

    .line 345
    iget-object v5, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHandler:Landroid/os/Handler;

    const/16 v6, 0x65

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeMessages(I)V

    .line 347
    :cond_56
    return-void
.end method

.method private registerListeners()V
    .registers 6

    .line 252
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "uni_three_pointer_touch_screenshot"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mSettingsObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x1

    const/4 v4, -0x1

    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 255
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "tf_exclude_apps"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mSettingsObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 258
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mKeyguardManager:Landroid/app/KeyguardManager;

    if-eqz v0, :cond_36

    .line 259
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mKeyguardManager:Landroid/app/KeyguardManager;

    new-instance v1, Landroid/os/HandlerExecutor;

    iget-object v2, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, v2}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object v2, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mKeyguardStateListener:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

    invoke-virtual {v0, v1, v2}, Landroid/app/KeyguardManager;->addKeyguardLockedStateListener(Ljava/util/concurrent/Executor;Landroid/app/KeyguardManager$KeyguardLockedStateListener;)V

    .line 261
    :cond_36
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_4f

    .line 262
    new-instance v0, Lcom/android/server/wm/ThreeFingerPointerEventListener$CallTelephonyCallback;

    invoke-direct {v0, p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener$CallTelephonyCallback;-><init>(Lcom/android/server/wm/ThreeFingerPointerEventListener;)V

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTelephonyCallback:Lcom/android/server/wm/ThreeFingerPointerEventListener$CallTelephonyCallback;

    .line 263
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    new-instance v1, Landroid/os/HandlerExecutor;

    iget-object v2, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, v2}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object v2, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTelephonyCallback:Lcom/android/server/wm/ThreeFingerPointerEventListener$CallTelephonyCallback;

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 265
    :cond_4f
    return-void
.end method

.method private shouldSuppress(Landroid/view/MotionEvent;)Z
    .registers 7
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 269
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTnPolicy:Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTnPolicy:Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    invoke-interface {v0}, Lcom/android/server/policy/ITnWindowManagerPolicyEx;->isInPocket()Z

    move-result v0

    if-eqz v0, :cond_10

    move v0, v2

    goto :goto_11

    :cond_10
    move v0, v1

    .line 270
    .local v0, "isInPocket":Z
    :goto_11
    if-nez v0, :cond_34

    iget-boolean v3, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isEnableDetected:Z

    if-eqz v3, :cond_34

    iget-boolean v3, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isKeyguardLocked:Z

    if-nez v3, :cond_34

    iget-boolean v3, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isInCallState:Z

    if-nez v3, :cond_34

    iget-object v3, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mCurrentFocusWindowName:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mBlackList:Ljava/util/List;

    .line 272
    invoke-direct {p0, v3, v4}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->suppressByBlackList(Ljava/lang/String;Ljava/util/List;)Z

    move-result v3

    nop

    if-nez v3, :cond_34

    iget-object v3, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mCurrentFocusWindowName:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mChooseBlackList:Ljava/util/List;

    .line 273
    invoke-direct {p0, v3, v4}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->suppressByBlackList(Ljava/lang/String;Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_35

    :cond_34
    move v1, v2

    .line 274
    .local v1, "suppress":Z
    :cond_35
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    .line 275
    .local v2, "action":I
    if-eqz v1, :cond_8d

    if-nez v2, :cond_8d

    .line 276
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "suppress isInPocket:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " isEnableDetected:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isEnableDetected:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " isKeyguardLocked:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isKeyguardLocked:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " isInCallState:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isInCallState:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " mCurrentFocusWindowName\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mCurrentFocusWindowName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " mBlackList\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mBlackList:Ljava/util/List;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " mChooseBlackList\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mChooseBlackList:Ljava/util/List;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->log(Ljava/lang/String;)V

    .line 283
    :cond_8d
    return v1
.end method

.method private suppressByBlackList(Ljava/lang/String;Ljava/util/List;)Z
    .registers 6
    .param p1, "pkg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 288
    .local p2, "mBlackList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz p2, :cond_23

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23

    .line 289
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    nop

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 290
    .local v1, "black":Ljava/lang/String;
    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 291
    const/4 v0, 0x1

    return v0

    .line 290
    :cond_21
    nop

    .line 293
    .end local v1    # "black":Ljava/lang/String;
    goto :goto_c

    .line 295
    :cond_23
    const/4 v0, 0x0

    return v0
.end method

.method private updateDetectEnable()V
    .registers 4

    .line 248
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "uni_three_pointer_touch_screenshot"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_10

    const/4 v2, 0x1

    :cond_10
    iput-boolean v2, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isEnableDetected:Z

    .line 249
    return-void
.end method

.method private updateResources()V
    .registers 6

    .line 367
    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->dp2px(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mSwipeDistanceThreshold:I

    .line 368
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTouchRegion:Landroid/graphics/Rect;

    iget v1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mMaxWidth:I

    mul-int/lit8 v1, v1, 0x6

    div-int/lit8 v1, v1, 0x64

    iget v2, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mMaxHeight:I

    mul-int/lit8 v2, v2, 0x6

    div-int/lit8 v2, v2, 0x64

    iget v3, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mMaxWidth:I

    mul-int/lit8 v3, v3, 0x5e

    div-int/lit8 v3, v3, 0x64

    iget v4, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mMaxHeight:I

    mul-int/lit8 v4, v4, 0x5e

    div-int/lit8 v4, v4, 0x64

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 370
    return-void
.end method


# virtual methods
.method public focusChangedLw(Lcom/android/server/wm/WindowState;)V
    .registers 3
    .param p1, "newFocus"    # Lcom/android/server/wm/WindowState;

    .line 229
    if-eqz p1, :cond_d

    iget-object v0, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_d

    .line 230
    iget-object v0, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mCurrentFocusWindowName:Ljava/lang/String;

    goto :goto_10

    .line 232
    :cond_d
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mCurrentFocusWindowName:Ljava/lang/String;

    .line 234
    :goto_10
    return-void
.end method

.method public onDisplayInfoChanged(Landroid/view/DisplayInfo;)V
    .registers 3
    .param p1, "info"    # Landroid/view/DisplayInfo;

    .line 205
    iget v0, p1, Landroid/view/DisplayInfo;->logicalWidth:I

    iput v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mMaxWidth:I

    .line 206
    iget v0, p1, Landroid/view/DisplayInfo;->logicalHeight:I

    iput v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mMaxHeight:I

    .line 207
    invoke-direct {p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->updateResources()V

    .line 208
    return-void
.end method

.method public onPointerEvent(Landroid/view/MotionEvent;)V
    .registers 7
    .param p1, "event"    # Landroid/view/MotionEvent;

    .line 154
    invoke-direct {p0, p1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->shouldSuppress(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 155
    return-void

    .line 158
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->isTouchEvent()Z

    move-result v0

    if-nez v0, :cond_e

    .line 159
    return-void

    .line 163
    :cond_e
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->isDeviceProvisioned(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 164
    return-void

    .line 168
    :cond_17
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 170
    .local v0, "action":I
    iget-boolean v1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHasDetected:Z

    if-eqz v1, :cond_28

    .line 171
    if-nez v0, :cond_27

    .line 172
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHasDetected:Z

    goto :goto_28

    .line 174
    :cond_27
    return-void

    .line 178
    :cond_28
    :goto_28
    packed-switch v0, :pswitch_data_54

    .line 199
    :pswitch_2b
    invoke-direct {p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->clear()V

    goto :goto_52

    .line 191
    :pswitch_2f
    invoke-direct {p0, p1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->onPointUp(Landroid/view/MotionEvent;)V

    .line 192
    goto :goto_52

    .line 185
    :pswitch_33
    invoke-direct {p0, p1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->onPointDown(Landroid/view/MotionEvent;)V

    .line 186
    goto :goto_52

    .line 188
    :pswitch_37
    invoke-direct {p0, p1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->onPointUpdate(Landroid/view/MotionEvent;)V

    .line 189
    goto :goto_52

    .line 195
    :pswitch_3b
    invoke-direct {p0, p1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->onPointUp(Landroid/view/MotionEvent;)V

    .line 196
    invoke-direct {p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->clear()V

    .line 197
    goto :goto_52

    .line 180
    :pswitch_42
    invoke-direct {p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->clear()V

    .line 181
    iget-object v1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mHandler:Landroid/os/Handler;

    const/16 v2, 0x66

    const-wide/16 v3, 0x32

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 182
    invoke-direct {p0, p1}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->onPointDown(Landroid/view/MotionEvent;)V

    .line 183
    nop

    .line 202
    :goto_52
    return-void

    nop

    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_42
        :pswitch_3b
        :pswitch_37
        :pswitch_3b
        :pswitch_2b
        :pswitch_33
        :pswitch_2f
    .end packed-switch
.end method

.method public switchUser()V
    .registers 1

    .line 225
    invoke-direct {p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->updateDetectEnable()V

    .line 226
    return-void
.end method

.method public systemReady()V
    .registers 3

    .line 211
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/KeyguardManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mKeyguardManager:Landroid/app/KeyguardManager;

    .line 212
    iget-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 214
    const-class v0, Lcom/android/server/policy/WindowManagerPolicy;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/policy/WindowManagerPolicy;

    .line 215
    .local v0, "policy":Lcom/android/server/policy/WindowManagerPolicy;
    if-eqz v0, :cond_28

    .line 216
    invoke-interface {v0}, Lcom/android/server/policy/WindowManagerPolicy;->getTnServiceEx()Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wm/ThreeFingerPointerEventListener;->mTnPolicy:Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    .line 219
    :cond_28
    invoke-direct {p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->initBlackList()V

    .line 220
    invoke-direct {p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->updateDetectEnable()V

    .line 221
    invoke-direct {p0}, Lcom/android/server/wm/ThreeFingerPointerEventListener;->registerListeners()V

    .line 222
    return-void
.end method
