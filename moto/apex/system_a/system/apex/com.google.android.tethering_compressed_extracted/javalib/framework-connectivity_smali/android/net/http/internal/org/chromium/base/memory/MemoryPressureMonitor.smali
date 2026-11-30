.class public Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;
.super Ljava/lang/Object;
.source "MemoryPressureMonitor.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist DEFAULT_THROTTLING_INTERVAL_MS:I = 0xea60

.field public static final blacklist INSTANCE:Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;


# instance fields
.field private blacklist mCurrentPressureSupplierForTesting:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsInsideThrottlingInterval:Z

.field private blacklist mLastReportedPressure:I

.field private blacklist mPollingEnabled:Z

.field private blacklist mPostToBackgroundIsEnabled:Z

.field private blacklist mReportingCallbackForTesting:Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureCallback;

.field private blacklist mThrottledPressure:Ljava/lang/Integer;

.field private final blacklist mThrottlingIntervalMs:I

.field private final blacklist mThrottlingIntervalTask:Ljava/lang/Runnable;


# direct methods
.method public static synthetic blacklist $r8$lambda$1AfEfRqqY_14QHwUf54IBERx-Ek(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->onThrottlingIntervalFinished()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$3Jm2ist7B9PwEyAR51k0Ex4z6ig(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->lambda$queryCurrentPressure$1()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$9lUuvkZbZ_RD3JsUodjZ6CQvm-8(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;Ljava/lang/Integer;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->lambda$queryCurrentPressure$0(Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$DLu2RZhLe3MQjwpVUXn4-_ABX08(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->lambda$setReportingCallbackForTesting$3()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$xrGmho-shNq0-RhDjFF-XpwwLhw(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->lambda$setCurrentPressureSupplierForTesting$2()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 80
    nop

    .line 107
    new-instance v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;

    const v1, 0xea60

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;-><init>(I)V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->INSTANCE:Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;

    return-void
.end method

.method protected constructor blacklist <init>(I)V
    .registers 3
    .param p1, "throttlingIntervalMs"    # I

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mLastReportedPressure:I

    .line 104
    new-instance v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;)V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mThrottlingIntervalTask:Ljava/lang/Runnable;

    .line 112
    iput p1, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mThrottlingIntervalMs:I

    .line 113
    return-void
.end method

.method private static blacklist getCurrentMemoryPressure()Ljava/lang/Integer;
    .registers 2

    .line 282
    :try_start_0
    new-instance v0, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    .line 284
    .local v0, "processInfo":Landroid/app/ActivityManager$RunningAppProcessInfo;
    invoke-static {v0}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    .line 285
    iget v1, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;->lastTrimLevel:I

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->memoryPressureFromTrimLevel(I)Ljava/lang/Integer;

    move-result-object v1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    return-object v1

    .line 286
    .end local v0    # "processInfo":Landroid/app/ActivityManager$RunningAppProcessInfo;
    :catch_f
    move-exception v0

    .line 288
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private synthetic blacklist lambda$queryCurrentPressure$0(Ljava/lang/Integer;)V
    .registers 3
    .param p1, "pressure"    # Ljava/lang/Integer;

    .line 249
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->notifyPressure(I)V

    return-void
.end method

.method private synthetic blacklist lambda$queryCurrentPressure$1()V
    .registers 4

    .line 246
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->getCurrentMemoryPressure()Ljava/lang/Integer;

    move-result-object v0

    .line 247
    .local v0, "pressure":Ljava/lang/Integer;
    if-eqz v0, :cond_f

    .line 248
    new-instance v1, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$$ExternalSyntheticLambda2;-><init>(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;Ljava/lang/Integer;)V

    const/4 v2, 0x7

    invoke-static {v2, v1}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postTask(ILjava/lang/Runnable;)V

    .line 251
    :cond_f
    return-void
.end method

.method private synthetic blacklist lambda$setCurrentPressureSupplierForTesting$2()V
    .registers 2

    .line 265
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mCurrentPressureSupplierForTesting:Ljava/util/function/Supplier;

    return-void
.end method

.method private synthetic blacklist lambda$setReportingCallbackForTesting$3()V
    .registers 2

    .line 270
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mReportingCallbackForTesting:Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureCallback;

    return-void
.end method

.method public static blacklist memoryPressureFromTrimLevel(I)Ljava/lang/Integer;
    .registers 3
    .param p0, "level"    # I

    .line 298
    const/16 v0, 0x50

    const/4 v1, 0x2

    if-ge p0, v0, :cond_1d

    const/16 v0, 0xf

    if-ne p0, v0, :cond_a

    goto :goto_1d

    .line 301
    :cond_a
    const/16 v0, 0x28

    if-lt p0, v0, :cond_1b

    .line 304
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/MemoryPressureListener;->isTrimMemoryBackgroundCritical()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 305
    goto :goto_16

    .line 306
    :cond_15
    const/4 v1, 0x1

    .line 304
    :goto_16
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 308
    :cond_1b
    const/4 v0, 0x0

    return-object v0

    .line 300
    :cond_1d
    :goto_1d
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method private blacklist onThrottlingIntervalFinished()V
    .registers 3

    .line 219
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mIsInsideThrottlingInterval:Z

    .line 221
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mThrottledPressure:Ljava/lang/Integer;

    if-eqz v0, :cond_1e

    iget v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mLastReportedPressure:I

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mThrottledPressure:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_1e

    .line 222
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mThrottledPressure:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 223
    .local v0, "throttledPressure":I
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mThrottledPressure:Ljava/lang/Integer;

    .line 224
    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->reportPressure(I)V

    .line 225
    return-void

    .line 230
    .end local v0    # "throttledPressure":I
    :cond_1e
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mPollingEnabled:Z

    if-eqz v0, :cond_2a

    iget v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mLastReportedPressure:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2a

    .line 231
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->queryCurrentPressure()V

    .line 233
    :cond_2a
    return-void
.end method

.method private blacklist queryCurrentPressure()V
    .registers 3

    .line 236
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mCurrentPressureSupplierForTesting:Ljava/util/function/Supplier;

    if-eqz v0, :cond_16

    .line 237
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mCurrentPressureSupplierForTesting:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 238
    .local v0, "pressure":Ljava/lang/Integer;
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->reportPressure(I)V

    .line 239
    :cond_15
    return-void

    .line 242
    .end local v0    # "pressure":Ljava/lang/Integer;
    :cond_16
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mPostToBackgroundIsEnabled:Z

    if-eqz v0, :cond_24

    .line 243
    new-instance v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$$ExternalSyntheticLambda4;-><init>(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;)V

    const/4 v1, 0x1

    invoke-static {v1, v0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postTask(ILjava/lang/Runnable;)V

    goto :goto_31

    .line 253
    :cond_24
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->getCurrentMemoryPressure()Ljava/lang/Integer;

    move-result-object v0

    .line 254
    .restart local v0    # "pressure":Ljava/lang/Integer;
    if-eqz v0, :cond_31

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->notifyPressure(I)V

    .line 256
    .end local v0    # "pressure":Ljava/lang/Integer;
    :cond_31
    :goto_31
    return-void
.end method

.method private blacklist reportPressure(I)V
    .registers 3
    .param p1, "pressure"    # I

    .line 206
    nop

    .line 208
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->startThrottlingInterval()V

    .line 210
    iput p1, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mLastReportedPressure:I

    .line 211
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mReportingCallbackForTesting:Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureCallback;

    if-eqz v0, :cond_10

    .line 212
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mReportingCallbackForTesting:Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureCallback;

    invoke-interface {v0, p1}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureCallback;->onPressure(I)V

    goto :goto_13

    .line 214
    :cond_10
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/base/MemoryPressureListener;->notifyMemoryPressure(I)V

    .line 216
    :goto_13
    return-void
.end method

.method private blacklist startThrottlingInterval()V
    .registers 4

    .line 259
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mThrottlingIntervalTask:Ljava/lang/Runnable;

    iget v1, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mThrottlingIntervalMs:I

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->postOnUiThreadDelayed(Ljava/lang/Runnable;J)V

    .line 260
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mIsInsideThrottlingInterval:Z

    .line 261
    return-void
.end method


# virtual methods
.method public blacklist disablePolling()V
    .registers 2

    .line 172
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 173
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mPollingEnabled:Z

    if-nez v0, :cond_8

    return-void

    .line 175
    :cond_8
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mPollingEnabled:Z

    .line 176
    return-void
.end method

.method public blacklist enablePolling(Z)V
    .registers 3
    .param p1, "postToBackground"    # Z

    .line 160
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 161
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mPostToBackgroundIsEnabled:Z

    .line 162
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mPollingEnabled:Z

    if-eqz v0, :cond_a

    return-void

    .line 164
    :cond_a
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mPollingEnabled:Z

    .line 165
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mIsInsideThrottlingInterval:Z

    if-nez v0, :cond_14

    .line 166
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->queryCurrentPressure()V

    .line 168
    :cond_14
    return-void
.end method

.method public blacklist getLastReportedPressure()I
    .registers 2

    .line 201
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 202
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mLastReportedPressure:I

    return v0
.end method

.method public blacklist notifyPressure(I)V
    .registers 3
    .param p1, "pressure"    # I

    .line 184
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 186
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mIsInsideThrottlingInterval:Z

    if-eqz v0, :cond_e

    .line 189
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mThrottledPressure:Ljava/lang/Integer;

    .line 190
    return-void

    .line 193
    :cond_e
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->reportPressure(I)V

    .line 194
    return-void
.end method

.method public blacklist registerComponentCallbacks()V
    .registers 3

    .line 117
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 119
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$1;

    invoke-direct {v1, p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$1;-><init>(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;)V

    .line 120
    invoke-virtual {v0, v1}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 153
    return-void
.end method

.method public blacklist setCurrentPressureSupplierForTesting(Ljava/util/function/Supplier;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 264
    .local p1, "supplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/lang/Integer;>;"
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mCurrentPressureSupplierForTesting:Ljava/util/function/Supplier;

    .line 265
    new-instance v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;)V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 266
    return-void
.end method

.method public blacklist setReportingCallbackForTesting(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureCallback;

    .line 269
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;->mReportingCallbackForTesting:Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureCallback;

    .line 270
    new-instance v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor$$ExternalSyntheticLambda3;-><init>(Landroid/net/http/internal/org/chromium/base/memory/MemoryPressureMonitor;)V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 271
    return-void
.end method
