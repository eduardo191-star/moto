.class public Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;
.super Ljava/lang/Object;
.source "MemoryPurgeManager.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field static final blacklist BACKGROUND_DURATION_HISTOGRAM_NAME:Ljava/lang/String; = "Android.ApplicationState.TimeInBackgroundBeforeForegroundedAgain"

.field private static final blacklist NEVER:J = -0x1L

.field static final blacklist PURGE_DELAY_MS:J = 0x3a980L

.field static final blacklist SELF_FREEZE_DELAY_MS:J = 0x493e0L

.field private static final blacklist sInstance:Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;


# instance fields
.field private blacklist mDelayedPurgeTaskPending:Z

.field private blacklist mHasBeenInForeground:Z

.field private blacklist mLastBackgroundPeriodStart:J

.field private blacklist mStarted:Z


# direct methods
.method public static synthetic blacklist $r8$lambda$hHte5LlHfDEUp6jJZkb6I9TZGnE(Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->lambda$maybePostDelayedSelfFreezeTask$1()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$sxYLYDY1uV0jvP-eEkW4d4muQGI(Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->lambda$maybePostDelayedPurgingTask$0()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 29
    nop

    .line 52
    new-instance v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->sInstance:Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 3

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mLastBackgroundPeriodStart:J

    .line 55
    return-void
.end method

.method private blacklist delayedPurge(Z)V
    .registers 7
    .param p1, "mustPurgeNow"    # Z

    .line 113
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mLastBackgroundPeriodStart:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_9

    return-void

    .line 115
    :cond_9
    if-nez p1, :cond_1f

    .line 116
    nop

    .line 117
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TimeUtils;->elapsedRealtimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mLastBackgroundPeriodStart:J

    sub-long/2addr v0, v2

    .line 118
    .local v0, "inBackgroundFor":J
    const-wide/32 v2, 0x3a980

    cmp-long v4, v0, v2

    if-gez v4, :cond_1f

    .line 119
    sub-long/2addr v2, v0

    invoke-direct {p0, v2, v3}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->maybePostDelayedPurgingTask(J)V

    .line 120
    return-void

    .line 124
    .end local v0    # "inBackgroundFor":J
    :cond_1f
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->notifyMemoryPressure()V

    .line 125
    return-void
.end method

.method private blacklist delayedPurgeTask(Z)V
    .registers 3
    .param p1, "mustPurgeNow"    # Z

    .line 170
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mDelayedPurgeTaskPending:Z

    .line 171
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->delayedPurge(Z)V

    .line 172
    return-void
.end method

.method public static blacklist doDelayedPurge(Z)V
    .registers 2
    .param p0, "mustPurgeNow"    # Z

    .line 107
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->getInstance()Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;

    move-result-object v0

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->delayedPurgeTask(Z)V

    .line 108
    return-void
.end method

.method private blacklist doSelfFreeze()V
    .registers 5

    .line 176
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mLastBackgroundPeriodStart:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_9

    return-void

    .line 178
    :cond_9
    nop

    .line 179
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TimeUtils;->elapsedRealtimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mLastBackgroundPeriodStart:J

    sub-long/2addr v0, v2

    .line 180
    .local v0, "inBackgroundFor":J
    const-wide/32 v2, 0x493e0

    cmp-long v2, v0, v2

    if-gez v2, :cond_19

    .line 181
    return-void

    .line 184
    :cond_19
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->notifySelfFreeze()V

    .line 185
    return-void
.end method

.method public static blacklist getInstance()Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;
    .registers 1

    .line 58
    sget-object v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->sInstance:Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;

    return-object v0
.end method

.method private synthetic blacklist lambda$maybePostDelayedPurgingTask$0()V
    .registers 2

    .line 148
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->delayedPurgeTask(Z)V

    .line 149
    return-void
.end method

.method private synthetic blacklist lambda$maybePostDelayedSelfFreezeTask$1()V
    .registers 1

    .line 164
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->doSelfFreeze()V

    .line 165
    return-void
.end method

.method private blacklist maybePostDelayedPurgingTask(J)V
    .registers 4
    .param p1, "delayMillis"    # J

    .line 142
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 143
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mDelayedPurgeTaskPending:Z

    if-eqz v0, :cond_8

    return-void

    .line 145
    :cond_8
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->shouldTrimMemoryOnPreFreeze()Z

    move-result v0

    if-nez v0, :cond_17

    .line 146
    new-instance v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;)V

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->postOnUiThreadDelayed(Ljava/lang/Runnable;J)V

    goto :goto_1e

    .line 152
    :cond_17
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;->get()Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;->postDelayedPurgeTaskOnUiThread(J)V

    .line 154
    :goto_1e
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mDelayedPurgeTaskPending:Z

    .line 155
    return-void
.end method

.method private blacklist maybePostDelayedSelfFreezeTask()V
    .registers 4

    .line 158
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 160
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->shouldSelfFreeze()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 162
    :cond_a
    new-instance v0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;)V

    const-wide/32 v1, 0x493e0

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->postOnUiThreadDelayed(Ljava/lang/Runnable;J)V

    .line 167
    return-void
.end method

.method private blacklist shouldTrimMemoryOnPreFreeze()Z
    .registers 3

    .line 188
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->getInstance()Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->isInitialized()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 189
    :cond_c
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;->get()Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;

    move-result-object v0

    if-nez v0, :cond_13

    return v1

    .line 191
    :cond_13
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;->get()Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;->isOnPreFreezeMemoryTrimEnabled()Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected blacklist getApplicationState()I
    .registers 2

    .line 138
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->getStateForApplication()I

    move-result v0

    return v0
.end method

.method protected blacklist notifyMemoryPressure()V
    .registers 2

    .line 128
    const/4 v0, 0x2

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/MemoryPressureListener;->notifyMemoryPressure(I)V

    .line 129
    return-void
.end method

.method protected blacklist notifySelfFreeze()V
    .registers 2

    .line 132
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;->get()Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 134
    :cond_7
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/MemoryPressureListener;->notifySelfFreeze()V

    .line 135
    return-void
.end method

.method public blacklist onApplicationStateChange(I)V
    .registers 8
    .param p1, "state"    # I

    .line 78
    const-wide/16 v0, -0x1

    packed-switch p1, :pswitch_data_3a

    goto :goto_38

    .line 92
    :pswitch_6
    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mLastBackgroundPeriodStart:J

    cmp-long v0, v2, v0

    if-nez v0, :cond_38

    .line 93
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TimeUtils;->elapsedRealtimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mLastBackgroundPeriodStart:J

    .line 94
    const-wide/32 v0, 0x3a980

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->maybePostDelayedPurgingTask(J)V

    .line 95
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->maybePostDelayedSelfFreezeTask()V

    goto :goto_38

    .line 82
    :pswitch_1c
    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mLastBackgroundPeriodStart:J

    cmp-long v2, v2, v0

    if-eqz v2, :cond_32

    iget-boolean v2, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mHasBeenInForeground:Z

    if-eqz v2, :cond_32

    .line 84
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TimeUtils;->elapsedRealtimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mLastBackgroundPeriodStart:J

    sub-long/2addr v2, v4

    .line 85
    .local v2, "durationInBackgroundMs":J
    const-string v4, "Android.ApplicationState.TimeInBackgroundBeforeForegroundedAgain"

    invoke-static {v4, v2, v3}, Landroid/net/http/internal/org/chromium/base/metrics/RecordHistogram;->recordLongTimesHistogram(Ljava/lang/String;J)V

    .line 88
    .end local v2    # "durationInBackgroundMs":J
    :cond_32
    const/4 v2, 0x1

    iput-boolean v2, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mHasBeenInForeground:Z

    .line 89
    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mLastBackgroundPeriodStart:J

    .line 90
    nop

    .line 103
    :cond_38
    :goto_38
    return-void

    nop

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_6
    .end packed-switch
.end method

.method protected blacklist shouldSelfFreeze()Z
    .registers 3

    .line 196
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->getInstance()Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->isInitialized()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 197
    :cond_c
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManagerJni;->get()Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager$Natives;

    move-result-object v0

    if-nez v0, :cond_13

    return v1

    .line 201
    :cond_13
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist start()V
    .registers 2

    .line 68
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 69
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mStarted:Z

    if-eqz v0, :cond_8

    return-void

    .line 70
    :cond_8
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->mStarted:Z

    .line 71
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->registerApplicationStateListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;)V

    .line 73
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->getApplicationState()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/base/memory/MemoryPurgeManager;->onApplicationStateChange(I)V

    .line 74
    return-void
.end method
