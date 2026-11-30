.class public final Landroid/view/contentcapture/MainContentCaptureSessionV2;
.super Landroid/view/contentcapture/ContentCaptureSession;
.source "MainContentCaptureSessionV2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/view/contentcapture/MainContentCaptureSessionV2$SessionStateReceiver;,
        Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;
    }
.end annotation


# static fields
.field private static final blacklist CONTENT_CAPTURE_WRONG_THREAD_METRIC_ID:Ljava/lang/String; = "content_capture.value_content_capture_wrong_thread_count"

.field private static final blacklist FORCE_FLUSH:Z = true

.field private static final blacklist MSG_FLUSH:I = 0x1

.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private blacklist mApplicationToken:Landroid/os/IBinder;

.field public blacklist mComponentName:Landroid/content/ComponentName;

.field private final blacklist mContentCaptureHandler:Landroid/os/Handler;

.field public blacklist mContentProtectionEventProcessor:Landroid/view/contentprotection/ContentProtectionEventProcessor;

.field private final blacklist mContext:Landroid/view/contentcapture/ContentCaptureManager$StrippedContext;

.field public blacklist mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

.field private blacklist mDirectServiceVulture:Landroid/os/IBinder$DeathRecipient;

.field private final blacklist mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final blacklist mEventProcessQueue:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Landroid/view/contentcapture/ContentCaptureEvent;",
            ">;"
        }
    .end annotation
.end field

.field public blacklist mEvents:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/contentcapture/ContentCaptureEvent;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mFlushHistory:Landroid/util/LocalLog;

.field private final blacklist mManager:Landroid/view/contentcapture/ContentCaptureManager;

.field private blacklist mNextFlush:J

.field private blacklist mNextFlushForTextChanged:Z

.field private final blacklist mSessionStateReceiver:Landroid/view/contentcapture/MainContentCaptureSessionV2$SessionStateReceiver;

.field private blacklist mShareableActivityToken:Landroid/os/IBinder;

.field private blacklist mState:I

.field private final blacklist mSystemServerInterface:Landroid/view/contentcapture/IContentCaptureManager;

.field private final blacklist mUiHandler:Landroid/os/Handler;

.field private final blacklist mWrongThreadCount:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public static synthetic blacklist $r8$lambda$60nqAWeqk1JwLgXNTPXKCYXGOtE(Landroid/view/contentcapture/MainContentCaptureSessionV2;)V
    .registers 1

    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->lambda$onDestroy$1()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$H49sBXMDO8JAn7tLDtF77ZiKKmc(Landroid/view/contentcapture/MainContentCaptureSessionV2;Ljava/util/List;Landroid/view/contentcapture/ContentCaptureEvent;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->lambda$enqueueEvent$5(Ljava/util/List;Landroid/view/contentcapture/ContentCaptureEvent;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$_RP3yaiF848JFY_-WhV7g0ahqKI(Landroid/view/contentcapture/MainContentCaptureSessionV2;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->lambda$scheduleFlush$3(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$e8XsVdHZUoum99q4fwXS4KlO4Qw(Landroid/view/contentcapture/MainContentCaptureSessionV2;Landroid/util/SparseArray;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->lambda$notifyContentCaptureEvents$7(Landroid/util/SparseArray;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$nUXIwDcFKTty9UXPBKfmRo7NCyg(Landroid/view/contentcapture/MainContentCaptureSessionV2;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/content/ComponentName;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->lambda$start$0(Landroid/os/IBinder;Landroid/os/IBinder;Landroid/content/ComponentName;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$pObTidISUgBLMvA5VsWTwJvEj7Q(Landroid/view/contentcapture/MainContentCaptureSessionV2;)V
    .registers 1

    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->lambda$onSessionStarted$2()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$pSEBhXFClARuArYuZT8owIAfagk(Landroid/view/contentcapture/MainContentCaptureSessionV2;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->lambda$flush$4(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$rD4XwlTb-qfIDszoDC-RlN0gCy8(Landroid/view/contentcapture/MainContentCaptureSessionV2;Landroid/util/SparseArray;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->lambda$notifyContentCaptureEvents$6(Landroid/util/SparseArray;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDisabled(Landroid/view/contentcapture/MainContentCaptureSessionV2;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    iget-object p0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mrunOnContentCaptureThread(Landroid/view/contentcapture/MainContentCaptureSessionV2;Ljava/lang/Runnable;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->runOnContentCaptureThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 87
    const-class v0, Landroid/view/contentcapture/MainContentCaptureSession;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/view/contentcapture/ContentCaptureManager$StrippedContext;Landroid/view/contentcapture/ContentCaptureManager;Landroid/os/Handler;Landroid/os/Handler;Landroid/view/contentcapture/IContentCaptureManager;)V
    .registers 8
    .param p1, "context"    # Landroid/view/contentcapture/ContentCaptureManager$StrippedContext;
    .param p2, "manager"    # Landroid/view/contentcapture/ContentCaptureManager;
    .param p3, "uiHandler"    # Landroid/os/Handler;
    .param p4, "contentCaptureHandler"    # Landroid/os/Handler;
    .param p5, "systemServerInterface"    # Landroid/view/contentcapture/IContentCaptureManager;

    .line 237
    invoke-direct {p0}, Landroid/view/contentcapture/ContentCaptureSession;-><init>()V

    .line 100
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 135
    iput v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    .line 174
    iput-boolean v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mNextFlushForTextChanged:Z

    .line 179
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mWrongThreadCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 238
    iput-object p1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContext:Landroid/view/contentcapture/ContentCaptureManager$StrippedContext;

    .line 239
    iput-object p2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    .line 240
    iput-object p3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mUiHandler:Landroid/os/Handler;

    .line 241
    iput-object p4, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    .line 242
    iput-object p5, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mSystemServerInterface:Landroid/view/contentcapture/IContentCaptureManager;

    .line 244
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v0, v0, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget v0, v0, Landroid/content/ContentCaptureOptions;->logHistorySize:I

    .line 245
    .local v0, "logHistorySize":I
    if-lez v0, :cond_2e

    new-instance v1, Landroid/util/LocalLog;

    invoke-direct {v1, v0}, Landroid/util/LocalLog;-><init>(I)V

    goto :goto_2f

    :cond_2e
    const/4 v1, 0x0

    :goto_2f
    iput-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mFlushHistory:Landroid/util/LocalLog;

    .line 247
    new-instance v1, Landroid/view/contentcapture/MainContentCaptureSessionV2$SessionStateReceiver;

    invoke-direct {v1, p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2$SessionStateReceiver;-><init>(Landroid/view/contentcapture/MainContentCaptureSessionV2;)V

    iput-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mSessionStateReceiver:Landroid/view/contentcapture/MainContentCaptureSessionV2$SessionStateReceiver;

    .line 249
    new-instance v1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEventProcessQueue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 250
    return-void
.end method

.method private blacklist checkOnContentCaptureThread()V
    .registers 5

    .line 1116
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->isCurrentThread()Z

    move-result v0

    .line 1117
    .local v0, "onContentCaptureThread":Z
    if-nez v0, :cond_2d

    .line 1118
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mWrongThreadCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 1119
    sget-object v1, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MainContentCaptureSession running on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1121
    :cond_2d
    return-void
.end method

.method private blacklist clearAndRunOnContentCaptureThread(Ljava/lang/Runnable;I)V
    .registers 4
    .param p1, "r"    # Ljava/lang/Runnable;
    .param p2, "what"    # I

    .line 1144
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->isCurrentThread()Z

    move-result v0

    if-nez v0, :cond_17

    .line 1145
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    invoke-virtual {v0, p2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1146
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1a

    .line 1148
    :cond_17
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1150
    :goto_1a
    return-void
.end method

.method private blacklist clearBufferEvents()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/contentcapture/ContentCaptureEvent;",
            ">;"
        }
    .end annotation

    .line 897
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 899
    .local v0, "bufferEvents":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/contentcapture/ContentCaptureEvent;>;"
    :goto_5
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEventProcessQueue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/contentcapture/ContentCaptureEvent;

    move-object v2, v1

    .local v2, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    if-eqz v1, :cond_14

    .line 900
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 902
    :cond_14
    return-object v0
.end method

.method private blacklist clearEvents()Landroid/content/pm/ParceledListSlice;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/content/pm/ParceledListSlice<",
            "Landroid/view/contentcapture/ContentCaptureEvent;",
            ">;"
        }
    .end annotation

    .line 702
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 705
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    if-nez v0, :cond_f

    .line 706
    new-instance v0, Landroid/content/pm/ParceledListSlice;

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {v0, v1}, Landroid/content/pm/ParceledListSlice;-><init>(Ljava/util/List;)V

    return-object v0

    .line 709
    :cond_f
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 710
    .local v0, "events":Ljava/util/List;, "Ljava/util/List<Landroid/view/contentcapture/ContentCaptureEvent;>;"
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 711
    new-instance v1, Landroid/content/pm/ParceledListSlice;

    invoke-direct {v1, v0}, Landroid/content/pm/ParceledListSlice;-><init>(Ljava/util/List;)V

    return-object v1
.end method

.method private blacklist enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V
    .registers 3
    .param p1, "event"    # Landroid/view/contentcapture/ContentCaptureEvent;

    .line 906
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V

    .line 907
    return-void
.end method

.method private blacklist enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V
    .registers 5
    .param p1, "event"    # Landroid/view/contentcapture/ContentCaptureEvent;
    .param p2, "forceFlush"    # Z

    .line 914
    if-nez p2, :cond_19

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEventProcessQueue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v0

    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v1, v1, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget v1, v1, Landroid/content/ContentCaptureOptions;->maxBufferSize:I

    add-int/lit8 v1, v1, -0x1

    if-lt v0, v1, :cond_13

    goto :goto_19

    .line 926
    :cond_13
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEventProcessQueue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_26

    .line 918
    :cond_19
    :goto_19
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->clearBufferEvents()Ljava/util/List;

    move-result-object v0

    .line 919
    .local v0, "batchEvents":Ljava/util/List;, "Ljava/util/List<Landroid/view/contentcapture/ContentCaptureEvent;>;"
    new-instance v1, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, v0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda3;-><init>(Landroid/view/contentcapture/MainContentCaptureSessionV2;Ljava/util/List;Landroid/view/contentcapture/ContentCaptureEvent;)V

    invoke-direct {p0, v1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->runOnContentCaptureThread(Ljava/lang/Runnable;)V

    .line 925
    .end local v0    # "batchEvents":Ljava/util/List;, "Ljava/util/List<Landroid/view/contentcapture/ContentCaptureEvent;>;"
    nop

    .line 928
    :goto_26
    return-void
.end method

.method private blacklist flushIfNeeded(I)V
    .registers 4
    .param p1, "reason"    # I

    .line 617
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 618
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_14

    .line 622
    :cond_10
    invoke-virtual {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->flush(I)V

    .line 623
    return-void

    .line 619
    :cond_14
    :goto_14
    sget-boolean v0, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v0, :cond_1f

    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    const-string v1, "Nothing to flush"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 620
    :cond_1f
    return-void
.end method

.method private blacklist flushImpl(I)V
    .registers 10
    .param p1, "reason"    # I

    .line 633
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 634
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    if-eqz v0, :cond_171

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_171

    .line 641
    :cond_11
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const-string v1, "handleForceFlush("

    if-eqz v0, :cond_3c

    .line 642
    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "): should not be when disabled"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 644
    return-void

    .line 647
    :cond_3c
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->isContentCaptureReceiverEnabled()Z

    move-result v0

    if-nez v0, :cond_43

    .line 648
    return-void

    .line 651
    :cond_43
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_7f

    .line 652
    sget-boolean v0, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v0, :cond_73

    .line 653
    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "): hold your horses, client not ready: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    :cond_73
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_7e

    .line 657
    invoke-direct {p0, p1, v2}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->scheduleFlush(IZ)V

    .line 659
    :cond_7e
    return-void

    .line 662
    :cond_7f
    iput-boolean v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mNextFlushForTextChanged:Z

    .line 664
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 665
    .local v0, "numberEvents":I
    invoke-static {p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getFlushReasonAsString(I)Ljava/lang/String;

    move-result-object v1

    .line 667
    .local v1, "reasonString":Ljava/lang/String;
    sget-boolean v2, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v2, :cond_e5

    .line 668
    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/contentcapture/ContentCaptureEvent;

    .line 669
    .local v2, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    const/16 v4, 0x8

    if-ne p1, v4, :cond_b9

    .line 670
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ". The force flush event "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Landroid/view/contentcapture/ContentCaptureEvent;->getType()I

    move-result v5

    invoke-static {v5}, Landroid/view/contentcapture/ContentCaptureEvent;->getTypeAsString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_bb

    :cond_b9
    const-string v4, ""

    .line 671
    .local v4, "forceString":Ljava/lang/String;
    :goto_bb
    sget-object v5, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Flushing "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " event(s) for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    .end local v2    # "event":Landroid/view/contentcapture/ContentCaptureEvent;
    .end local v4    # "forceString":Ljava/lang/String;
    :cond_e5
    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mFlushHistory:Landroid/util/LocalLog;

    if-eqz v2, :cond_12c

    .line 676
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "r="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " s="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " m="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v4, v4, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget v4, v4, Landroid/content/ContentCaptureOptions;->maxBufferSize:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " i="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v4, v4, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget v4, v4, Landroid/content/ContentCaptureOptions;->idleFlushingFrequencyMs:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 679
    .local v2, "logRecord":Ljava/lang/String;
    iget-object v4, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mFlushHistory:Landroid/util/LocalLog;

    invoke-virtual {v4, v2}, Landroid/util/LocalLog;->log(Ljava/lang/String;)V

    .line 682
    .end local v2    # "logRecord":Ljava/lang/String;
    :cond_12c
    :try_start_12c
    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 684
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->clearEvents()Landroid/content/pm/ParceledListSlice;

    move-result-object v2

    .line 685
    .local v2, "events":Landroid/content/pm/ParceledListSlice;, "Landroid/content/pm/ParceledListSlice<Landroid/view/contentcapture/ContentCaptureEvent;>;"
    iget-object v3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

    iget-object v4, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v4, v4, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    invoke-interface {v3, v2, p1, v4}, Landroid/view/contentcapture/IContentCaptureDirectManager;->sendEvents(Landroid/content/pm/ParceledListSlice;ILandroid/content/ContentCaptureOptions;)V
    :try_end_13e
    .catch Landroid/os/RemoteException; {:try_start_12c .. :try_end_13e} :catch_13f

    .line 689
    .end local v2    # "events":Landroid/content/pm/ParceledListSlice;, "Landroid/content/pm/ParceledListSlice<Landroid/view/contentcapture/ContentCaptureEvent;>;"
    goto :goto_170

    .line 686
    :catch_13f
    move-exception v2

    .line 687
    .local v2, "e":Landroid/os/RemoteException;
    sget-object v3, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error sending "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_170
    return-void

    .line 635
    .end local v0    # "numberEvents":I
    .end local v1    # "reasonString":Ljava/lang/String;
    :cond_171
    :goto_171
    sget-boolean v0, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v0, :cond_17c

    .line 636
    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    const-string v1, "Don\'t flush for empty event buffer."

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 638
    :cond_17c
    return-void
.end method

.method private blacklist getActivityName()Ljava/lang/String;
    .registers 3

    .line 1073
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mComponentName:Landroid/content/ComponentName;

    if-nez v0, :cond_1f

    .line 1074
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "pkg:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContext:Landroid/view/contentcapture/ContentCaptureManager$StrippedContext;

    invoke-virtual {v1}, Landroid/view/contentcapture/ContentCaptureManager$StrippedContext;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_38

    .line 1075
    :cond_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "act:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mComponentName:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1073
    :goto_38
    return-object v0
.end method

.method private blacklist getDebugState()Ljava/lang/String;
    .registers 3

    .line 1080
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getActivityName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " [state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    invoke-static {v1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getStateAsString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", disabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1081
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1080
    return-object v0
.end method

.method private blacklist getDebugState(I)Ljava/lang/String;
    .registers 4
    .param p1, "reason"    # I

    .line 1086
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getFlushReasonAsString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist hasStarted()Z
    .registers 2

    .line 566
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 567
    iget v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method private blacklist isContentCaptureReceiverEnabled()Z
    .registers 2

    .line 1094
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v0, v0, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget-boolean v0, v0, Landroid/content/ContentCaptureOptions;->enableReceiver:Z

    return v0
.end method

.method private blacklist isContentProtectionEnabled()Z
    .registers 2

    .line 1100
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v0, v0, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget-object v0, v0, Landroid/content/ContentCaptureOptions;->contentProtectionOptions:Landroid/content/ContentCaptureOptions$ContentProtectionOptions;

    iget-boolean v0, v0, Landroid/content/ContentCaptureOptions$ContentProtectionOptions;->enableReceiver:Z

    if-eqz v0, :cond_34

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    .line 1101
    invoke-virtual {v0}, Landroid/view/contentcapture/ContentCaptureManager;->getContentProtectionEventBuffer()Lcom/android/internal/util/RingBuffer;

    move-result-object v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mComponentName:Landroid/content/ComponentName;

    if-eqz v0, :cond_34

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v0, v0, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget-object v0, v0, Landroid/content/ContentCaptureOptions;->contentProtectionOptions:Landroid/content/ContentCaptureOptions$ContentProtectionOptions;

    iget-object v0, v0, Landroid/content/ContentCaptureOptions$ContentProtectionOptions;->requiredGroups:Ljava/util/List;

    .line 1103
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v0, v0, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget-object v0, v0, Landroid/content/ContentCaptureOptions;->contentProtectionOptions:Landroid/content/ContentCaptureOptions$ContentProtectionOptions;

    iget-object v0, v0, Landroid/content/ContentCaptureOptions$ContentProtectionOptions;->optionalGroups:Ljava/util/List;

    .line 1104
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_34

    :cond_32
    const/4 v0, 0x1

    goto :goto_35

    :cond_34
    const/4 v0, 0x0

    .line 1100
    :goto_35
    return v0
.end method

.method private blacklist isContentProtectionReceiverEnabled()Z
    .registers 2

    .line 1090
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v0, v0, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget-object v0, v0, Landroid/content/ContentCaptureOptions;->contentProtectionOptions:Landroid/content/ContentCaptureOptions$ContentProtectionOptions;

    iget-boolean v0, v0, Landroid/content/ContentCaptureOptions$ContentProtectionOptions;->enableReceiver:Z

    return v0
.end method

.method private synthetic blacklist lambda$enqueueEvent$5(Ljava/util/List;Landroid/view/contentcapture/ContentCaptureEvent;)V
    .registers 5
    .param p1, "batchEvents"    # Ljava/util/List;
    .param p2, "event"    # Landroid/view/contentcapture/ContentCaptureEvent;

    .line 920
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_13

    .line 921
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/contentcapture/ContentCaptureEvent;

    invoke-virtual {p0, v1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->sendEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V

    .line 920
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 923
    .end local v0    # "i":I
    :cond_13
    const/4 v0, 0x1

    invoke-direct {p0, p2, v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->sendEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V

    .line 924
    return-void
.end method

.method private synthetic blacklist lambda$flush$4(I)V
    .registers 2
    .param p1, "reason"    # I

    .line 629
    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->flushImpl(I)V

    return-void
.end method

.method private synthetic blacklist lambda$notifyContentCaptureEvents$6(Landroid/util/SparseArray;)V
    .registers 2
    .param p1, "contentCaptureEvents"    # Landroid/util/SparseArray;

    .line 936
    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->notifyContentCaptureEventsImpl(Landroid/util/SparseArray;)V

    return-void
.end method

.method private synthetic blacklist lambda$notifyContentCaptureEvents$7(Landroid/util/SparseArray;)V
    .registers 3
    .param p1, "contentCaptureEvents"    # Landroid/util/SparseArray;

    .line 934
    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->prepareViewStructures(Landroid/util/SparseArray;)V

    .line 935
    new-instance v0, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda6;-><init>(Landroid/view/contentcapture/MainContentCaptureSessionV2;Landroid/util/SparseArray;)V

    invoke-direct {p0, v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->runOnContentCaptureThread(Ljava/lang/Runnable;)V

    .line 937
    return-void
.end method

.method private synthetic blacklist lambda$onDestroy$1()V
    .registers 2

    .line 314
    const/4 v0, 0x4

    :try_start_1
    invoke-virtual {p0, v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->flush(I)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_9

    .line 316
    invoke-virtual {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->destroySession()V

    .line 317
    nop

    .line 318
    return-void

    .line 316
    :catchall_9
    move-exception v0

    invoke-virtual {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->destroySession()V

    .line 317
    throw v0
.end method

.method private synthetic blacklist lambda$onSessionStarted$2()V
    .registers 4

    .line 335
    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Keeping session "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " when service died"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    const/16 v0, 0x400

    iput v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    .line 337
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 338
    return-void
.end method

.method private synthetic blacklist lambda$scheduleFlush$3(I)V
    .registers 2
    .param p1, "reason"    # I

    .line 613
    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->flushIfNeeded(I)V

    return-void
.end method

.method private synthetic blacklist lambda$start$0(Landroid/os/IBinder;Landroid/os/IBinder;Landroid/content/ComponentName;I)V
    .registers 5
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "shareableActivityToken"    # Landroid/os/IBinder;
    .param p3, "component"    # Landroid/content/ComponentName;
    .param p4, "flags"    # I

    .line 271
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->startImpl(Landroid/os/IBinder;Landroid/os/IBinder;Landroid/content/ComponentName;I)V

    return-void
.end method

.method private blacklist notifyContentCaptureEventsImpl(Landroid/util/SparseArray;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .line 983
    .local p1, "contentCaptureEvents":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/ArrayList<Ljava/lang/Object;>;>;"
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 985
    const-wide/16 v0, 0x8

    :try_start_5
    invoke-static {v0, v1}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 986
    const-string v2, "notifyContentCaptureEvents"

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 988
    :cond_10
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_11
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_73

    .line 989
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 990
    .local v3, "sessionId":I
    const/4 v4, 0x1

    invoke-virtual {p0, v3, v4}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->internalNotifyViewTreeEvent(IZ)V

    .line 991
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    .line 992
    .local v4, "events":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_26
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_6c

    .line 993
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 994
    .local v6, "event":Ljava/lang/Object;
    instance-of v7, v6, Landroid/view/autofill/AutofillId;

    if-eqz v7, :cond_3b

    .line 995
    move-object v7, v6

    check-cast v7, Landroid/view/autofill/AutofillId;

    invoke-virtual {p0, v3, v7}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->internalNotifyViewDisappeared(ILandroid/view/autofill/AutofillId;)V

    goto :goto_69

    .line 996
    :cond_3b
    instance-of v7, v6, Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;

    if-eqz v7, :cond_46

    move-object v7, v6

    check-cast v7, Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;

    .line 997
    .local v7, "viewStructureSession":Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;
    invoke-virtual {v7}, Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;->notifyViewAppeared()V

    goto :goto_69

    .line 998
    .end local v7    # "viewStructureSession":Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;
    :cond_46
    instance-of v7, v6, Landroid/graphics/Insets;

    if-eqz v7, :cond_51

    .line 999
    move-object v7, v6

    check-cast v7, Landroid/graphics/Insets;

    invoke-virtual {p0, v3, v7}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->internalNotifyViewInsetsChanged(ILandroid/graphics/Insets;)V

    goto :goto_69

    .line 1001
    :cond_51
    sget-object v7, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "invalid content capture event: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 992
    .end local v6    # "event":Ljava/lang/Object;
    :goto_69
    add-int/lit8 v5, v5, 0x1

    goto :goto_26

    .line 1004
    .end local v5    # "j":I
    :cond_6c
    const/4 v5, 0x0

    invoke-virtual {p0, v3, v5}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->internalNotifyViewTreeEvent(IZ)V
    :try_end_70
    .catchall {:try_start_5 .. :try_end_70} :catchall_78

    .line 988
    .end local v3    # "sessionId":I
    .end local v4    # "events":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 1007
    .end local v2    # "i":I
    :cond_73
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 1008
    nop

    .line 1009
    return-void

    .line 1007
    :catchall_78
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 1008
    throw v2
.end method

.method private blacklist prepareViewStructures(Landroid/util/SparseArray;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .line 947
    .local p1, "contentCaptureEvents":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/ArrayList<Ljava/lang/Object;>;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_99

    .line 948
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    .line 949
    .local v1, "sessionId":I
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 950
    .local v2, "events":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_12
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_95

    .line 951
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 952
    .local v4, "event":Ljava/lang/Object;
    instance-of v5, v4, Landroid/view/View;

    if-eqz v5, :cond_91

    .line 953
    move-object v5, v4

    check-cast v5, Landroid/view/View;

    .line 954
    .local v5, "view":Landroid/view/View;
    invoke-virtual {v5}, Landroid/view/View;->getContentCaptureSession()Landroid/view/contentcapture/ContentCaptureSession;

    move-result-object v6

    .line 955
    .local v6, "session":Landroid/view/contentcapture/ContentCaptureSession;
    new-instance v7, Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;

    invoke-direct {v7}, Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;-><init>()V

    .line 960
    .local v7, "structureSession":Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;
    invoke-virtual {v2, v3, v7}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 961
    if-nez v6, :cond_4a

    .line 962
    sget-object v8, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "no content capture session on view: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 963
    goto :goto_91

    .line 965
    :cond_4a
    invoke-virtual {v6}, Landroid/view/contentcapture/ContentCaptureSession;->getId()I

    move-result v8

    .line 966
    .local v8, "actualId":I
    if-eq v8, v1, :cond_83

    .line 967
    sget-object v9, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "content capture session mismatch for view ("

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "): was "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " before, it\'s "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " now"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 969
    goto :goto_91

    .line 971
    :cond_83
    invoke-virtual {v6, v5}, Landroid/view/contentcapture/ContentCaptureSession;->newViewStructure(Landroid/view/View;)Landroid/view/ViewStructure;

    move-result-object v9

    .line 972
    .local v9, "structure":Landroid/view/ViewStructure;
    const/4 v10, 0x0

    invoke-virtual {v5, v9, v10}, Landroid/view/View;->onProvideContentCaptureStructure(Landroid/view/ViewStructure;I)V

    .line 974
    invoke-virtual {v7, v6}, Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;->setSession(Landroid/view/contentcapture/ContentCaptureSession;)V

    .line 975
    invoke-virtual {v7, v9}, Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;->setStructure(Landroid/view/ViewStructure;)V

    .line 950
    .end local v4    # "event":Ljava/lang/Object;
    .end local v5    # "view":Landroid/view/View;
    .end local v6    # "session":Landroid/view/contentcapture/ContentCaptureSession;
    .end local v7    # "structureSession":Landroid/view/contentcapture/MainContentCaptureSessionV2$ViewStructureSession;
    .end local v8    # "actualId":I
    .end local v9    # "structure":Landroid/view/ViewStructure;
    :cond_91
    :goto_91
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_12

    .line 947
    .end local v1    # "sessionId":I
    .end local v2    # "events":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    .end local v3    # "j":I
    :cond_95
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 979
    .end local v0    # "i":I
    :cond_99
    return-void
.end method

.method private blacklist reportWrongThreadMetric()V
    .registers 4

    .line 1125
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mWrongThreadCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1126
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    move-result v0

    int-to-long v0, v0

    .line 1125
    const-string v2, "content_capture.value_content_capture_wrong_thread_count"

    invoke-static {v2, v0, v1}, Lcom/android/modules/expresslog/Counter;->logIncrement(Ljava/lang/String;J)V

    .line 1127
    return-void
.end method

.method private blacklist runOnContentCaptureThread(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 1136
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->isCurrentThread()Z

    move-result v0

    if-nez v0, :cond_12

    .line 1137
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_15

    .line 1139
    :cond_12
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1141
    :goto_15
    return-void
.end method

.method private blacklist runOnUiThread(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 1153
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mUiHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->isCurrentThread()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1154
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_15

    .line 1156
    :cond_10
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mUiHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1158
    :goto_15
    return-void
.end method

.method private blacklist scheduleFlush(IZ)V
    .registers 9
    .param p1, "reason"    # I
    .param p2, "checkExisting"    # Z

    .line 571
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 572
    sget-boolean v0, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    const-string v1, "handleScheduleFlush("

    if-eqz v0, :cond_2d

    .line 573
    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", checkExisting="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    :cond_2d
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->hasStarted()Z

    move-result v0

    if-nez v0, :cond_3f

    .line 577
    sget-boolean v0, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v0, :cond_3e

    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    const-string v1, "handleScheduleFlush(): session not started yet"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    :cond_3e
    return-void

    .line 581
    :cond_3f
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 584
    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "): should not be called when disabled. events="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 585
    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    if-nez v2, :cond_66

    const/4 v2, 0x0

    goto :goto_70

    :cond_66
    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :goto_70
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 584
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    return-void

    .line 588
    :cond_7c
    const/4 v0, 0x1

    if-eqz p2, :cond_8c

    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-eqz v2, :cond_8c

    .line 590
    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 594
    :cond_8c
    const/4 v2, 0x6

    if-ne p1, v2, :cond_96

    .line 595
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v1, v1, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget v1, v1, Landroid/content/ContentCaptureOptions;->textChangeFlushingFrequencyMs:I

    .local v1, "flushFrequencyMs":I
    goto :goto_c3

    .line 597
    .end local v1    # "flushFrequencyMs":I
    :cond_96
    const/4 v2, 0x5

    if-eq p1, v2, :cond_bd

    .line 598
    sget-boolean v2, Landroid/view/contentcapture/ContentCaptureHelper;->sDebug:Z

    if-eqz v2, :cond_bd

    .line 599
    sget-object v2, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "): not a timeout reason because mDirectServiceInterface is not ready yet"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 603
    :cond_bd
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v1, v1, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget v1, v1, Landroid/content/ContentCaptureOptions;->idleFlushingFrequencyMs:I

    .line 606
    .restart local v1    # "flushFrequencyMs":I
    :goto_c3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mNextFlush:J

    .line 607
    sget-boolean v2, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v2, :cond_f7

    .line 608
    sget-object v2, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleScheduleFlush(): scheduled to flush in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "ms: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mNextFlush:J

    .line 609
    invoke-static {v4, v5}, Landroid/util/TimeUtils;->logTimeOfDay(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 608
    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    :cond_f7
    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    new-instance v3, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda7;-><init>(Landroid/view/contentcapture/MainContentCaptureSessionV2;I)V

    int-to-long v4, v1

    invoke-virtual {v2, v3, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;IJ)Z

    .line 614
    return-void
.end method

.method private blacklist sendContentCaptureEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V
    .registers 20
    .param p1, "event"    # Landroid/view/contentcapture/ContentCaptureEvent;
    .param p2, "forceFlush"    # Z

    .line 431
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 432
    invoke-virtual/range {p1 .. p1}, Landroid/view/contentcapture/ContentCaptureEvent;->getType()I

    move-result v2

    .line 433
    .local v2, "eventType":I
    iget-object v3, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v3, v3, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget v3, v3, Landroid/content/ContentCaptureOptions;->maxBufferSize:I

    .line 434
    .local v3, "maxBufferSize":I
    iget-object v4, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    if-nez v4, :cond_3e

    .line 435
    sget-boolean v4, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v4, :cond_37

    .line 436
    sget-object v4, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleSendEvent(): creating buffer for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " events"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    :cond_37
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v4, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    .line 442
    :cond_3e
    const/4 v4, 0x1

    .line 444
    .local v4, "addEvent":Z
    const/4 v5, 0x3

    const/4 v7, 0x1

    if-ne v2, v5, :cond_cf

    .line 451
    invoke-virtual/range {p1 .. p1}, Landroid/view/contentcapture/ContentCaptureEvent;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    .line 452
    .local v8, "text":Ljava/lang/CharSequence;
    invoke-virtual/range {p1 .. p1}, Landroid/view/contentcapture/ContentCaptureEvent;->hasComposingSpan()Z

    move-result v9

    .line 453
    .local v9, "hasComposingSpan":Z
    if-eqz v9, :cond_cf

    .line 454
    const/4 v10, 0x0

    .line 455
    .local v10, "lastEvent":Landroid/view/contentcapture/ContentCaptureEvent;
    iget-object v11, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    sub-int/2addr v11, v7

    .local v11, "index":I
    :goto_55
    if-ltz v11, :cond_72

    .line 456
    iget-object v12, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/contentcapture/ContentCaptureEvent;

    .line 457
    .local v12, "tmpEvent":Landroid/view/contentcapture/ContentCaptureEvent;
    invoke-virtual/range {p1 .. p1}, Landroid/view/contentcapture/ContentCaptureEvent;->getId()Landroid/view/autofill/AutofillId;

    move-result-object v13

    invoke-virtual {v12}, Landroid/view/contentcapture/ContentCaptureEvent;->getId()Landroid/view/autofill/AutofillId;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/view/autofill/AutofillId;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6f

    .line 458
    move-object v10, v12

    .line 459
    goto :goto_72

    .line 455
    .end local v12    # "tmpEvent":Landroid/view/contentcapture/ContentCaptureEvent;
    :cond_6f
    add-int/lit8 v11, v11, -0x1

    goto :goto_55

    .line 462
    .end local v11    # "index":I
    :cond_72
    :goto_72
    if-eqz v10, :cond_cf

    invoke-virtual {v10}, Landroid/view/contentcapture/ContentCaptureEvent;->hasComposingSpan()Z

    move-result v11

    if-eqz v11, :cond_cf

    .line 463
    invoke-virtual {v10}, Landroid/view/contentcapture/ContentCaptureEvent;->getText()Ljava/lang/CharSequence;

    move-result-object v11

    .line 464
    .local v11, "lastText":Ljava/lang/CharSequence;
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_8c

    .line 465
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_8c

    move v12, v7

    goto :goto_8d

    :cond_8c
    const/4 v12, 0x0

    .line 466
    .local v12, "bothNonEmpty":Z
    :goto_8d
    nop

    .line 467
    invoke-static {v11, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_a2

    .line 468
    invoke-virtual {v10, v1}, Landroid/view/contentcapture/ContentCaptureEvent;->hasSameComposingSpan(Landroid/view/contentcapture/ContentCaptureEvent;)Z

    move-result v13

    if-eqz v13, :cond_a2

    .line 469
    invoke-virtual {v10, v1}, Landroid/view/contentcapture/ContentCaptureEvent;->hasSameSelectionSpan(Landroid/view/contentcapture/ContentCaptureEvent;)Z

    move-result v13

    if-eqz v13, :cond_a2

    move v13, v7

    goto :goto_a3

    :cond_a2
    const/4 v13, 0x0

    .line 470
    .local v13, "equalContent":Z
    :goto_a3
    if-eqz v13, :cond_a7

    .line 471
    const/4 v4, 0x0

    goto :goto_ad

    .line 472
    :cond_a7
    if-eqz v12, :cond_ad

    .line 473
    invoke-virtual {v10, v1}, Landroid/view/contentcapture/ContentCaptureEvent;->mergeEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V

    .line 474
    const/4 v4, 0x0

    .line 476
    :cond_ad
    :goto_ad
    if-nez v4, :cond_cf

    sget-boolean v14, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v14, :cond_cf

    .line 477
    sget-object v14, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Buffering VIEW_TEXT_CHANGED event, updated text="

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 478
    invoke-static {v8}, Landroid/view/contentcapture/ContentCaptureHelper;->getSanitizedString(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 477
    invoke-static {v14, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    .end local v8    # "text":Ljava/lang/CharSequence;
    .end local v9    # "hasComposingSpan":Z
    .end local v10    # "lastEvent":Landroid/view/contentcapture/ContentCaptureEvent;
    .end local v11    # "lastText":Ljava/lang/CharSequence;
    .end local v12    # "bothNonEmpty":Z
    .end local v13    # "equalContent":Z
    :cond_cf
    iget-object v6, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    const/4 v8, 0x2

    if-nez v6, :cond_11d

    if-ne v2, v8, :cond_11d

    .line 485
    iget-object v6, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    iget-object v9, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v7

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/contentcapture/ContentCaptureEvent;

    .line 486
    .local v6, "lastEvent":Landroid/view/contentcapture/ContentCaptureEvent;
    invoke-virtual {v6}, Landroid/view/contentcapture/ContentCaptureEvent;->getType()I

    move-result v9

    if-ne v9, v8, :cond_11d

    .line 487
    invoke-virtual/range {p1 .. p1}, Landroid/view/contentcapture/ContentCaptureEvent;->getSessionId()I

    move-result v9

    invoke-virtual {v6}, Landroid/view/contentcapture/ContentCaptureEvent;->getSessionId()I

    move-result v10

    if-ne v9, v10, :cond_11d

    .line 488
    sget-boolean v9, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v9, :cond_119

    .line 489
    sget-object v9, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Buffering TYPE_VIEW_DISAPPEARED events for session "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 490
    invoke-virtual {v6}, Landroid/view/contentcapture/ContentCaptureEvent;->getSessionId()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 489
    invoke-static {v9, v10}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    :cond_119
    invoke-virtual {v6, v1}, Landroid/view/contentcapture/ContentCaptureEvent;->mergeEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V

    .line 493
    const/4 v4, 0x0

    .line 497
    .end local v6    # "lastEvent":Landroid/view/contentcapture/ContentCaptureEvent;
    :cond_11d
    if-eqz v4, :cond_124

    .line 498
    iget-object v6, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 506
    :cond_124
    iget-object v6, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 508
    .local v6, "numberEvents":I
    if-ge v6, v3, :cond_12f

    move/from16 v16, v7

    goto :goto_131

    :cond_12f
    const/16 v16, 0x0

    :goto_131
    move/from16 v9, v16

    .line 510
    .local v9, "bufferEvent":Z
    if-eqz v9, :cond_152

    if-nez p2, :cond_152

    .line 512
    if-ne v2, v5, :cond_13d

    .line 513
    iput-boolean v7, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mNextFlushForTextChanged:Z

    .line 514
    const/4 v5, 0x6

    .local v5, "flushReason":I
    goto :goto_14e

    .line 516
    .end local v5    # "flushReason":I
    :cond_13d
    iget-boolean v5, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mNextFlushForTextChanged:Z

    if-eqz v5, :cond_14d

    .line 517
    sget-boolean v5, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v5, :cond_14c

    .line 518
    sget-object v5, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    const-string v7, "Not scheduling flush because next flush is for text changed"

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    :cond_14c
    return-void

    .line 523
    :cond_14d
    const/4 v5, 0x5

    .line 525
    .restart local v5    # "flushReason":I
    :goto_14e
    invoke-direct {v0, v5, v7}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->scheduleFlush(IZ)V

    .line 526
    return-void

    .line 529
    .end local v5    # "flushReason":I
    :cond_152
    iget v5, v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    if-eq v5, v8, :cond_18e

    if-lt v6, v3, :cond_18e

    .line 535
    sget-boolean v5, Landroid/view/contentcapture/ContentCaptureHelper;->sDebug:Z

    if-eqz v5, :cond_188

    .line 536
    sget-object v5, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Closing session for "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-direct/range {p0 .. p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " after "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " delayed events"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    :cond_188
    const/16 v5, 0x84

    invoke-virtual {v0, v5}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->resetSession(I)V

    .line 542
    return-void

    .line 545
    :cond_18e
    sparse-switch v2, :sswitch_data_1a6

    .line 559
    if-eqz p2, :cond_1a0

    const/16 v7, 0x8

    goto :goto_1a0

    .line 556
    :sswitch_196
    const/16 v5, 0xa

    .line 557
    .restart local v5    # "flushReason":I
    goto :goto_1a1

    .line 553
    .end local v5    # "flushReason":I
    :sswitch_199
    const/16 v5, 0x9

    .line 554
    .restart local v5    # "flushReason":I
    goto :goto_1a1

    .line 547
    .end local v5    # "flushReason":I
    :sswitch_19c
    const/4 v5, 0x3

    .line 548
    .restart local v5    # "flushReason":I
    goto :goto_1a1

    .line 550
    .end local v5    # "flushReason":I
    :sswitch_19e
    const/4 v5, 0x4

    .line 551
    .restart local v5    # "flushReason":I
    goto :goto_1a1

    .line 559
    .end local v5    # "flushReason":I
    :cond_1a0
    :goto_1a0
    move v5, v7

    .line 562
    .restart local v5    # "flushReason":I
    :goto_1a1
    invoke-virtual {v0, v5}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->flush(I)V

    .line 563
    return-void

    nop

    :sswitch_data_1a6
    .sparse-switch
        -0x2 -> :sswitch_19e
        -0x1 -> :sswitch_19c
        0x4 -> :sswitch_199
        0x5 -> :sswitch_196
    .end sparse-switch
.end method

.method private blacklist sendContentProtectionEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V
    .registers 3
    .param p1, "event"    # Landroid/view/contentcapture/ContentCaptureEvent;

    .line 424
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 425
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentProtectionEventProcessor:Landroid/view/contentprotection/ContentProtectionEventProcessor;

    if-eqz v0, :cond_c

    .line 426
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentProtectionEventProcessor:Landroid/view/contentprotection/ContentProtectionEventProcessor;

    invoke-virtual {v0, p1}, Landroid/view/contentprotection/ContentProtectionEventProcessor;->processEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V

    .line 428
    :cond_c
    return-void
.end method

.method private blacklist sendEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V
    .registers 9
    .param p1, "event"    # Landroid/view/contentcapture/ContentCaptureEvent;
    .param p2, "forceFlush"    # Z

    .line 380
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 381
    invoke-virtual {p1}, Landroid/view/contentcapture/ContentCaptureEvent;->getType()I

    move-result v0

    .line 382
    .local v0, "eventType":I
    sget-boolean v1, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    const-string v2, "handleSendEvent("

    if-eqz v1, :cond_31

    sget-object v1, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    :cond_31
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->hasStarted()Z

    move-result v1

    if-nez v1, :cond_70

    const/4 v1, -0x1

    if-eq v0, v1, :cond_70

    const/4 v1, 0x6

    if-eq v0, v1, :cond_70

    .line 386
    sget-boolean v1, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v1, :cond_6f

    .line 387
    sget-object v1, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 388
    invoke-static {v0}, Landroid/view/contentcapture/ContentCaptureEvent;->getTypeAsString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "): dropping because session not started yet"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 387
    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    :cond_6f
    return-void

    .line 393
    :cond_70
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_84

    .line 397
    sget-boolean v1, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v1, :cond_83

    sget-object v1, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    const-string v2, "handleSendEvent(): ignoring when disabled"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    :cond_83
    return-void

    .line 401
    :cond_84
    const-wide/16 v1, 0x8

    invoke-static {v1, v2}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v3

    const/4 v4, 0x0

    const-string/jumbo v5, "sendEventAsync"

    if-eqz v3, :cond_96

    .line 402
    const/4 v3, 0x4

    if-ne v0, v3, :cond_96

    .line 403
    invoke-static {v1, v2, v5, v4}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    .line 408
    :cond_96
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->isContentProtectionReceiverEnabled()Z

    move-result v3

    if-eqz v3, :cond_9f

    .line 409
    invoke-direct {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->sendContentProtectionEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V

    .line 411
    :cond_9f
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->isContentCaptureReceiverEnabled()Z

    move-result v3

    if-eqz v3, :cond_a8

    .line 412
    invoke-direct {p0, p1, p2}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->sendContentCaptureEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V

    .line 415
    :cond_a8
    invoke-static {v1, v2}, Landroid/os/Trace;->isTagEnabled(J)Z

    move-result v3

    if-eqz v3, :cond_b4

    .line 416
    const/4 v3, 0x5

    if-ne v0, v3, :cond_b4

    .line 417
    invoke-static {v1, v2, v5, v4}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    .line 421
    :cond_b4
    return-void
.end method

.method private blacklist startImpl(Landroid/os/IBinder;Landroid/os/IBinder;Landroid/content/ComponentName;I)V
    .registers 14
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "shareableActivityToken"    # Landroid/os/IBinder;
    .param p3, "component"    # Landroid/content/ComponentName;
    .param p4, "flags"    # I

    .line 276
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 277
    invoke-virtual {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->isContentCaptureEnabled()Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 279
    :cond_a
    sget-boolean v0, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v0, :cond_35

    .line 280
    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start(): token="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", comp="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 281
    invoke-static {p3}, Landroid/content/ComponentName;->flattenToShortString(Landroid/content/ComponentName;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 280
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    :cond_35
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->hasStarted()Z

    move-result v0

    if-eqz v0, :cond_76

    .line 286
    sget-boolean v0, Landroid/view/contentcapture/ContentCaptureHelper;->sDebug:Z

    if-eqz v0, :cond_75

    .line 287
    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ignoring handleStartSession("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 288
    invoke-static {p3}, Landroid/content/ComponentName;->flattenToShortString(Landroid/content/ComponentName;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " while on state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    .line 289
    invoke-static {v2}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getStateAsString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 287
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    :cond_75
    return-void

    .line 293
    :cond_76
    const/4 v0, 0x1

    iput v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    .line 294
    iput-object p1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mApplicationToken:Landroid/os/IBinder;

    .line 295
    iput-object p2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mShareableActivityToken:Landroid/os/IBinder;

    .line 296
    iput-object p3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mComponentName:Landroid/content/ComponentName;

    .line 298
    sget-boolean v0, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v0, :cond_b5

    .line 299
    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleStartSession(): token="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", act="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 300
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 299
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    :cond_b5
    :try_start_b5
    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mSystemServerInterface:Landroid/view/contentcapture/IContentCaptureManager;

    iget-object v3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mApplicationToken:Landroid/os/IBinder;

    iget-object v4, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mShareableActivityToken:Landroid/os/IBinder;

    iget v6, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mId:I

    iget-object v8, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mSessionStateReceiver:Landroid/view/contentcapture/MainContentCaptureSessionV2$SessionStateReceiver;

    move-object v5, p3

    move v7, p4

    invoke-interface/range {v2 .. v8}, Landroid/view/contentcapture/IContentCaptureManager;->startSession(Landroid/os/IBinder;Landroid/os/IBinder;Landroid/content/ComponentName;IILcom/android/internal/os/IResultReceiver;)V
    :try_end_c4
    .catch Landroid/os/RemoteException; {:try_start_b5 .. :try_end_c4} :catch_c5

    .line 308
    goto :goto_ec

    .line 306
    :catch_c5
    move-exception v0

    .line 307
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error starting session for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_ec
    return-void
.end method


# virtual methods
.method public blacklist destroySession()V
    .registers 6

    .line 717
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 718
    sget-boolean v0, Landroid/view/contentcapture/ContentCaptureHelper;->sDebug:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_52

    .line 719
    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Destroying session (ctx="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContext:Landroid/view/contentcapture/ContentCaptureManager$StrippedContext;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 720
    iget-object v3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    if-nez v3, :cond_33

    move v3, v1

    goto :goto_39

    :cond_33
    iget-object v3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_39
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " event(s) for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 721
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 719
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 724
    :cond_52
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->reportWrongThreadMetric()V

    .line 726
    :try_start_55
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mSystemServerInterface:Landroid/view/contentcapture/IContentCaptureManager;

    iget v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mId:I

    invoke-interface {v0, v2}, Landroid/view/contentcapture/IContentCaptureManager;->finishSession(I)V
    :try_end_5c
    .catch Landroid/os/RemoteException; {:try_start_55 .. :try_end_5c} :catch_5d

    .line 730
    goto :goto_90

    .line 727
    :catch_5d
    move-exception v0

    .line 728
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v2, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error destroying system-service session "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 729
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getDebugState()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 728
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 732
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_90
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

    if-eqz v0, :cond_9f

    .line 733
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

    invoke-interface {v0}, Landroid/view/contentcapture/IContentCaptureDirectManager;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceVulture:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v0, v2, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 735
    :cond_9f
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

    .line 736
    iput-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentProtectionEventProcessor:Landroid/view/contentprotection/ContentProtectionEventProcessor;

    .line 737
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEventProcessQueue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 738
    return-void
.end method

.method blacklist dump(Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 8
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "pw"    # Ljava/io/PrintWriter;

    .line 1013
    invoke-super {p0, p1, p2}, Landroid/view/contentcapture/ContentCaptureSession;->dump(Ljava/lang/String;Ljava/io/PrintWriter;)V

    .line 1015
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mContext: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContext:Landroid/view/contentcapture/ContentCaptureManager$StrippedContext;

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 1016
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "user: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContext:Landroid/view/contentcapture/ContentCaptureManager$StrippedContext;

    invoke-virtual {v0}, Landroid/view/contentcapture/ContentCaptureManager$StrippedContext;->getUserId()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 1017
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

    if-eqz v0, :cond_33

    .line 1018
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mDirectServiceInterface: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1019
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 1021
    :cond_33
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mDisabled: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 1022
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "isEnabled(): "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->isContentCaptureEnabled()Z

    move-result v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 1023
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "state: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    invoke-static {v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getStateAsString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1024
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mApplicationToken:Landroid/os/IBinder;

    if-eqz v0, :cond_76

    .line 1025
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "app token: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mApplicationToken:Landroid/os/IBinder;

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 1027
    :cond_76
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mShareableActivityToken:Landroid/os/IBinder;

    if-eqz v0, :cond_88

    .line 1028
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "sharable activity token: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1029
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mShareableActivityToken:Landroid/os/IBinder;

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 1031
    :cond_88
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mComponentName:Landroid/content/ComponentName;

    if-eqz v0, :cond_9d

    .line 1032
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "component name: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1033
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mComponentName:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1035
    :cond_9d
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    if-eqz v0, :cond_151

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_151

    .line 1036
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1037
    .local v0, "numberEvents":I
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "buffered events: "

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 1038
    const/16 v1, 0x2f

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(C)V

    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v1, v1, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget v1, v1, Landroid/content/ContentCaptureOptions;->maxBufferSize:I

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(I)V

    .line 1039
    sget-boolean v1, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v1, :cond_100

    if-lez v0, :cond_100

    .line 1040
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1041
    .local v1, "prefix3":Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e2
    if-ge v2, v0, :cond_100

    .line 1042
    iget-object v3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/contentcapture/ContentCaptureEvent;

    .line 1043
    .local v3, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->print(I)V

    const-string v4, ": "

    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Landroid/view/contentcapture/ContentCaptureEvent;->dump(Ljava/io/PrintWriter;)V

    .line 1044
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 1041
    .end local v3    # "event":Landroid/view/contentcapture/ContentCaptureEvent;
    add-int/lit8 v2, v2, 0x1

    goto :goto_e2

    .line 1047
    .end local v1    # "prefix3":Ljava/lang/String;
    .end local v2    # "i":I
    :cond_100
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "mNextFlushForTextChanged: "

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1048
    iget-boolean v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mNextFlushForTextChanged:Z

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Z)V

    .line 1049
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "flush frequency: "

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1050
    iget-boolean v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mNextFlushForTextChanged:Z

    if-eqz v1, :cond_123

    .line 1051
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v1, v1, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget v1, v1, Landroid/content/ContentCaptureOptions;->textChangeFlushingFrequencyMs:I

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(I)V

    goto :goto_12c

    .line 1053
    :cond_123
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v1, v1, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget v1, v1, Landroid/content/ContentCaptureOptions;->idleFlushingFrequencyMs:I

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(I)V

    .line 1055
    :goto_12c
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "next flush: "

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1056
    iget-wide v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mNextFlush:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-static {v1, v2, p2}, Landroid/util/TimeUtils;->formatDuration(JLjava/io/PrintWriter;)V

    .line 1057
    const-string v1, " ("

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-wide v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mNextFlush:J

    invoke-static {v1, v2}, Landroid/util/TimeUtils;->logTimeOfDay(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, ")"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1059
    .end local v0    # "numberEvents":I
    :cond_151
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mFlushHistory:Landroid/util/LocalLog;

    if-eqz v0, :cond_167

    .line 1060
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "flush history:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1061
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mFlushHistory:Landroid/util/LocalLog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p2, v1}, Landroid/util/LocalLog;->reverseDump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    goto :goto_16f

    .line 1063
    :cond_167
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "not logging flush history"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1066
    :goto_16f
    invoke-super {p0, p1, p2}, Landroid/view/contentcapture/ContentCaptureSession;->dump(Ljava/lang/String;Ljava/io/PrintWriter;)V

    .line 1067
    return-void
.end method

.method public blacklist flush(I)V
    .registers 3
    .param p1, "reason"    # I

    .line 629
    new-instance v0, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda1;-><init>(Landroid/view/contentcapture/MainContentCaptureSessionV2;I)V

    invoke-direct {p0, v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->runOnContentCaptureThread(Ljava/lang/Runnable;)V

    .line 630
    return-void
.end method

.method blacklist getMainCaptureSession()Landroid/view/contentcapture/ContentCaptureSession;
    .registers 1

    .line 254
    return-object p0
.end method

.method blacklist internalNotifyChildSessionFinished(II)V
    .registers 5
    .param p1, "parentSessionId"    # I
    .param p2, "childSessionId"    # I

    .line 875
    new-instance v0, Landroid/view/contentcapture/ContentCaptureEvent;

    const/4 v1, -0x2

    invoke-direct {v0, p2, v1}, Landroid/view/contentcapture/ContentCaptureEvent;-><init>(II)V

    .line 877
    invoke-virtual {v0, p1}, Landroid/view/contentcapture/ContentCaptureEvent;->setParentSessionId(I)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v0

    .line 878
    .local v0, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V

    .line 879
    return-void
.end method

.method blacklist internalNotifyChildSessionStarted(IILandroid/view/contentcapture/ContentCaptureContext;)V
    .registers 6
    .param p1, "parentSessionId"    # I
    .param p2, "childSessionId"    # I
    .param p3, "clientContext"    # Landroid/view/contentcapture/ContentCaptureContext;

    .line 866
    new-instance v0, Landroid/view/contentcapture/ContentCaptureEvent;

    const/4 v1, -0x1

    invoke-direct {v0, p2, v1}, Landroid/view/contentcapture/ContentCaptureEvent;-><init>(II)V

    .line 868
    invoke-virtual {v0, p1}, Landroid/view/contentcapture/ContentCaptureEvent;->setParentSessionId(I)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v0

    .line 869
    invoke-virtual {v0, p3}, Landroid/view/contentcapture/ContentCaptureEvent;->setClientContext(Landroid/view/contentcapture/ContentCaptureContext;)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v0

    .line 870
    .local v0, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V

    .line 871
    return-void
.end method

.method blacklist internalNotifyContextUpdated(ILandroid/view/contentcapture/ContentCaptureContext;)V
    .registers 5
    .param p1, "sessionId"    # I
    .param p2, "context"    # Landroid/view/contentcapture/ContentCaptureContext;

    .line 883
    new-instance v0, Landroid/view/contentcapture/ContentCaptureEvent;

    const/4 v1, 0x6

    invoke-direct {v0, p1, v1}, Landroid/view/contentcapture/ContentCaptureEvent;-><init>(II)V

    .line 884
    invoke-virtual {v0, p2}, Landroid/view/contentcapture/ContentCaptureEvent;->setClientContext(Landroid/view/contentcapture/ContentCaptureContext;)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v0

    .line 885
    .local v0, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V

    .line 886
    return-void
.end method

.method public blacklist internalNotifySessionPaused()V
    .registers 4

    .line 840
    new-instance v0, Landroid/view/contentcapture/ContentCaptureEvent;

    iget v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mId:I

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Landroid/view/contentcapture/ContentCaptureEvent;-><init>(II)V

    .line 841
    .local v0, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V

    .line 842
    return-void
.end method

.method public blacklist internalNotifySessionResumed()V
    .registers 4

    .line 834
    new-instance v0, Landroid/view/contentcapture/ContentCaptureEvent;

    iget v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mId:I

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Landroid/view/contentcapture/ContentCaptureEvent;-><init>(II)V

    .line 835
    .local v0, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V

    .line 836
    return-void
.end method

.method blacklist internalNotifyViewAppeared(ILandroid/view/contentcapture/ViewNode$ViewStructureImpl;)V
    .registers 5
    .param p1, "sessionId"    # I
    .param p2, "node"    # Landroid/view/contentcapture/ViewNode$ViewStructureImpl;

    .line 771
    new-instance v0, Landroid/view/contentcapture/ContentCaptureEvent;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Landroid/view/contentcapture/ContentCaptureEvent;-><init>(II)V

    iget-object v1, p2, Landroid/view/contentcapture/ViewNode$ViewStructureImpl;->mNode:Landroid/view/contentcapture/ViewNode;

    .line 772
    invoke-virtual {v0, v1}, Landroid/view/contentcapture/ContentCaptureEvent;->setViewNode(Landroid/view/contentcapture/ViewNode;)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v0

    .line 773
    .local v0, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    invoke-direct {p0, v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V

    .line 774
    return-void
.end method

.method blacklist internalNotifyViewDisappeared(ILandroid/view/autofill/AutofillId;)V
    .registers 5
    .param p1, "sessionId"    # I
    .param p2, "id"    # Landroid/view/autofill/AutofillId;

    .line 778
    new-instance v0, Landroid/view/contentcapture/ContentCaptureEvent;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, Landroid/view/contentcapture/ContentCaptureEvent;-><init>(II)V

    .line 779
    invoke-virtual {v0, p2}, Landroid/view/contentcapture/ContentCaptureEvent;->setAutofillId(Landroid/view/autofill/AutofillId;)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v0

    .line 780
    .local v0, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    invoke-direct {p0, v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V

    .line 781
    return-void
.end method

.method blacklist internalNotifyViewInsetsChanged(ILandroid/graphics/Insets;)V
    .registers 5
    .param p1, "sessionId"    # I
    .param p2, "viewInsets"    # Landroid/graphics/Insets;

    .line 816
    new-instance v0, Landroid/view/contentcapture/ContentCaptureEvent;

    const/16 v1, 0x9

    invoke-direct {v0, p1, v1}, Landroid/view/contentcapture/ContentCaptureEvent;-><init>(II)V

    .line 818
    invoke-virtual {v0, p2}, Landroid/view/contentcapture/ContentCaptureEvent;->setInsets(Landroid/graphics/Insets;)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v0

    .line 819
    .local v0, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    invoke-direct {p0, v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V

    .line 820
    return-void
.end method

.method blacklist internalNotifyViewTextChanged(ILandroid/view/autofill/AutofillId;Ljava/lang/CharSequence;)V
    .registers 12
    .param p1, "sessionId"    # I
    .param p2, "id"    # Landroid/view/autofill/AutofillId;
    .param p3, "text"    # Ljava/lang/CharSequence;

    .line 789
    invoke-static {p3}, Landroid/text/TextUtils;->trimToParcelableSize(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 790
    .local v0, "trimmed":Ljava/lang/CharSequence;
    if-eqz v0, :cond_d

    if-ne v0, p3, :cond_d

    .line 791
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_e

    .line 792
    :cond_d
    move-object v1, v0

    :goto_e
    nop

    .line 796
    .local v1, "eventText":Ljava/lang/CharSequence;
    instance-of v2, p3, Landroid/text/Spannable;

    if-eqz v2, :cond_22

    .line 797
    move-object v2, p3

    check-cast v2, Landroid/text/Spannable;

    invoke-static {v2}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanStart(Landroid/text/Spannable;)I

    move-result v2

    .line 798
    .local v2, "composingStart":I
    move-object v3, p3

    check-cast v3, Landroid/text/Spannable;

    invoke-static {v3}, Landroid/view/inputmethod/BaseInputConnection;->getComposingSpanEnd(Landroid/text/Spannable;)I

    move-result v3

    .local v3, "composingEnd":I
    goto :goto_24

    .line 800
    .end local v2    # "composingStart":I
    .end local v3    # "composingEnd":I
    :cond_22
    const/4 v2, -0x1

    .line 801
    .restart local v2    # "composingStart":I
    const/4 v3, -0x1

    .line 804
    .restart local v3    # "composingEnd":I
    :goto_24
    invoke-static {p3}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v4

    .line 805
    .local v4, "startIndex":I
    invoke-static {p3}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v5

    .line 807
    .local v5, "endIndex":I
    new-instance v6, Landroid/view/contentcapture/ContentCaptureEvent;

    const/4 v7, 0x3

    invoke-direct {v6, p1, v7}, Landroid/view/contentcapture/ContentCaptureEvent;-><init>(II)V

    .line 808
    invoke-virtual {v6, p2}, Landroid/view/contentcapture/ContentCaptureEvent;->setAutofillId(Landroid/view/autofill/AutofillId;)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/view/contentcapture/ContentCaptureEvent;->setText(Ljava/lang/CharSequence;)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v6

    .line 809
    invoke-virtual {v6, v2, v3}, Landroid/view/contentcapture/ContentCaptureEvent;->setComposingIndex(II)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v6

    .line 810
    invoke-virtual {v6, v4, v5}, Landroid/view/contentcapture/ContentCaptureEvent;->setSelectionIndex(II)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v6

    .line 811
    .local v6, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    invoke-direct {p0, v6}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V

    .line 812
    return-void
.end method

.method public blacklist internalNotifyViewTreeEvent(IZ)V
    .registers 7
    .param p1, "sessionId"    # I
    .param p2, "started"    # Z

    .line 824
    if-eqz p2, :cond_4

    const/4 v0, 0x4

    goto :goto_5

    :cond_4
    const/4 v0, 0x5

    .line 825
    .local v0, "type":I
    :goto_5
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    invoke-virtual {v1}, Landroid/view/contentcapture/ContentCaptureManager;->getFlushViewTreeAppearingEventDisabled()Z

    move-result v1

    .line 826
    .local v1, "disableFlush":Z
    const/4 v2, 0x1

    if-eqz v1, :cond_12

    if-nez p2, :cond_11

    goto :goto_12

    :cond_11
    const/4 v2, 0x0

    .line 828
    .local v2, "forceFlush":Z
    :cond_12
    :goto_12
    new-instance v3, Landroid/view/contentcapture/ContentCaptureEvent;

    invoke-direct {v3, p1, v0}, Landroid/view/contentcapture/ContentCaptureEvent;-><init>(II)V

    .line 829
    .local v3, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    invoke-direct {p0, v3, v2}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V

    .line 830
    return-void
.end method

.method blacklist isContentCaptureEnabled()Z
    .registers 2

    .line 846
    invoke-super {p0}, Landroid/view/contentcapture/ContentCaptureSession;->isContentCaptureEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    invoke-virtual {v0}, Landroid/view/contentcapture/ContentCaptureManager;->isContentCaptureEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method blacklist isDisabled()Z
    .registers 2

    .line 851
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method blacklist newChild(Landroid/view/contentcapture/ContentCaptureContext;)Landroid/view/contentcapture/ContentCaptureSession;
    .registers 5
    .param p1, "clientContext"    # Landroid/view/contentcapture/ContentCaptureContext;

    .line 259
    new-instance v0, Landroid/view/contentcapture/ChildContentCaptureSession;

    invoke-direct {v0, p0, p1}, Landroid/view/contentcapture/ChildContentCaptureSession;-><init>(Landroid/view/contentcapture/ContentCaptureSession;Landroid/view/contentcapture/ContentCaptureContext;)V

    .line 260
    .local v0, "child":Landroid/view/contentcapture/ContentCaptureSession;
    iget v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mId:I

    iget v2, v0, Landroid/view/contentcapture/ContentCaptureSession;->mId:I

    invoke-virtual {p0, v1, v2, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->internalNotifyChildSessionStarted(IILandroid/view/contentcapture/ContentCaptureContext;)V

    .line 261
    return-object v0
.end method

.method public blacklist notifyContentCaptureEvents(Landroid/util/SparseArray;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .line 933
    .local p1, "contentCaptureEvents":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/ArrayList<Ljava/lang/Object;>;>;"
    new-instance v0, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda4;-><init>(Landroid/view/contentcapture/MainContentCaptureSessionV2;Landroid/util/SparseArray;)V

    invoke-direct {p0, v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 938
    return-void
.end method

.method public blacklist notifyWindowBoundsChanged(ILandroid/graphics/Rect;)V
    .registers 5
    .param p1, "sessionId"    # I
    .param p2, "bounds"    # Landroid/graphics/Rect;

    .line 890
    new-instance v0, Landroid/view/contentcapture/ContentCaptureEvent;

    const/16 v1, 0xa

    invoke-direct {v0, p1, v1}, Landroid/view/contentcapture/ContentCaptureEvent;-><init>(II)V

    .line 892
    invoke-virtual {v0, p2}, Landroid/view/contentcapture/ContentCaptureEvent;->setBounds(Landroid/graphics/Rect;)Landroid/view/contentcapture/ContentCaptureEvent;

    move-result-object v0

    .line 893
    .local v0, "event":Landroid/view/contentcapture/ContentCaptureEvent;
    invoke-direct {p0, v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->enqueueEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V

    .line 894
    return-void
.end method

.method blacklist onDestroy()V
    .registers 3

    .line 312
    new-instance v0, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda5;-><init>(Landroid/view/contentcapture/MainContentCaptureSessionV2;)V

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->clearAndRunOnContentCaptureThread(Ljava/lang/Runnable;I)V

    .line 319
    return-void
.end method

.method public blacklist onSessionStarted(ILandroid/os/IBinder;)V
    .registers 11
    .param p1, "resultCode"    # I
    .param p2, "binder"    # Landroid/os/IBinder;

    .line 331
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 332
    const/4 v0, 0x0

    if-eqz p2, :cond_3c

    .line 333
    invoke-static {p2}, Landroid/view/contentcapture/IContentCaptureDirectManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/contentcapture/IContentCaptureDirectManager;

    move-result-object v1

    iput-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

    .line 334
    new-instance v1, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda0;-><init>(Landroid/view/contentcapture/MainContentCaptureSessionV2;)V

    iput-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceVulture:Landroid/os/IBinder$DeathRecipient;

    .line 340
    :try_start_13
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceVulture:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {p2, v1, v0}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_18} :catch_19

    .line 343
    goto :goto_3c

    .line 341
    :catch_19
    move-exception v1

    .line 342
    .local v1, "e":Landroid/os/RemoteException;
    sget-object v2, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to link to death on "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_3c
    :goto_3c
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->isContentProtectionEnabled()Z

    move-result v1

    if-eqz v1, :cond_61

    .line 347
    new-instance v1, Landroid/view/contentprotection/ContentProtectionEventProcessor;

    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    .line 349
    invoke-virtual {v2}, Landroid/view/contentcapture/ContentCaptureManager;->getContentProtectionEventBuffer()Lcom/android/internal/util/RingBuffer;

    move-result-object v3

    iget-object v4, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    iget-object v5, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mSystemServerInterface:Landroid/view/contentcapture/IContentCaptureManager;

    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mComponentName:Landroid/content/ComponentName;

    .line 352
    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    iget-object v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mManager:Landroid/view/contentcapture/ContentCaptureManager;

    iget-object v2, v2, Landroid/view/contentcapture/ContentCaptureManager;->mOptions:Landroid/content/ContentCaptureOptions;

    iget-object v7, v2, Landroid/content/ContentCaptureOptions;->contentProtectionOptions:Landroid/content/ContentCaptureOptions$ContentProtectionOptions;

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Landroid/view/contentprotection/ContentProtectionEventProcessor;-><init>(Lcom/android/internal/util/RingBuffer;Landroid/os/Handler;Landroid/view/contentcapture/IContentCaptureManager;Ljava/lang/String;Landroid/content/ContentCaptureOptions$ContentProtectionOptions;)V

    iput-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentProtectionEventProcessor:Landroid/view/contentprotection/ContentProtectionEventProcessor;

    goto :goto_64

    .line 355
    :cond_61
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentProtectionEventProcessor:Landroid/view/contentprotection/ContentProtectionEventProcessor;

    .line 358
    :goto_64
    and-int/lit8 v1, p1, 0x4

    if-eqz v1, :cond_6c

    .line 359
    invoke-virtual {p0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->resetSession(I)V

    goto :goto_77

    .line 361
    :cond_6c
    iput p1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    .line 362
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 364
    const/4 v1, 0x7

    invoke-direct {p0, v1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->flushIfNeeded(I)V

    .line 366
    :goto_77
    sget-boolean v1, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v1, :cond_de

    .line 367
    sget-object v1, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleSessionStarted() result: id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " resultCode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    .line 368
    invoke-static {v3}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getStateAsString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", disabled="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", binder="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", events="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 369
    iget-object v3, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    if-nez v3, :cond_cd

    goto :goto_d3

    :cond_cd
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_d3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 367
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    :cond_de
    return-void
.end method

.method public blacklist resetSession(I)V
    .registers 7
    .param p1, "newState"    # I

    .line 745
    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->checkOnContentCaptureThread()V

    .line 746
    sget-boolean v0, Landroid/view/contentcapture/ContentCaptureHelper;->sVerbose:Z

    if-eqz v0, :cond_41

    .line 747
    sget-object v0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleResetSession("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getActivityName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "): from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    .line 748
    invoke-static {v2}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getStateAsString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->getStateAsString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 747
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    :cond_41
    iput p1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mState:I

    .line 751
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    and-int/lit8 v1, p1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_4d

    move v1, v2

    goto :goto_4e

    :cond_4d
    move v1, v3

    :goto_4e
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 753
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mApplicationToken:Landroid/os/IBinder;

    .line 754
    iput-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mShareableActivityToken:Landroid/os/IBinder;

    .line 755
    iput-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mComponentName:Landroid/content/ComponentName;

    .line 756
    iput-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mEvents:Ljava/util/ArrayList;

    .line 757
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

    if-eqz v1, :cond_72

    .line 759
    :try_start_5e
    iget-object v1, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

    invoke-interface {v1}, Landroid/view/contentcapture/IContentCaptureDirectManager;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    iget-object v4, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceVulture:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v1, v4, v3}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_69
    .catch Ljava/util/NoSuchElementException; {:try_start_5e .. :try_end_69} :catch_6a

    .line 762
    goto :goto_72

    .line 760
    :catch_6a
    move-exception v1

    .line 761
    .local v1, "e":Ljava/util/NoSuchElementException;
    sget-object v3, Landroid/view/contentcapture/MainContentCaptureSessionV2;->TAG:Ljava/lang/String;

    const-string v4, "IContentCaptureDirectManager does not exist"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 764
    .end local v1    # "e":Ljava/util/NoSuchElementException;
    :cond_72
    :goto_72
    iput-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDirectServiceInterface:Landroid/view/contentcapture/IContentCaptureDirectManager;

    .line 765
    iput-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentProtectionEventProcessor:Landroid/view/contentprotection/ContentProtectionEventProcessor;

    .line 766
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mContentCaptureHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 767
    return-void
.end method

.method public blacklist sendEvent(Landroid/view/contentcapture/ContentCaptureEvent;)V
    .registers 3
    .param p1, "event"    # Landroid/view/contentcapture/ContentCaptureEvent;

    .line 376
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->sendEvent(Landroid/view/contentcapture/ContentCaptureEvent;Z)V

    .line 377
    return-void
.end method

.method blacklist setDisabled(Z)Z
    .registers 4
    .param p1, "disabled"    # Z

    .line 860
    iget-object v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mDisabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    xor-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    return v0
.end method

.method blacklist start(Landroid/os/IBinder;Landroid/os/IBinder;Landroid/content/ComponentName;I)V
    .registers 12
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "shareableActivityToken"    # Landroid/os/IBinder;
    .param p3, "component"    # Landroid/content/ComponentName;
    .param p4, "flags"    # I

    .line 270
    new-instance v6, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda2;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Landroid/view/contentcapture/MainContentCaptureSessionV2$$ExternalSyntheticLambda2;-><init>(Landroid/view/contentcapture/MainContentCaptureSessionV2;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/content/ComponentName;I)V

    invoke-direct {p0, v6}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->runOnContentCaptureThread(Ljava/lang/Runnable;)V

    .line 272
    return-void
.end method

.method public blacklist updateContentCaptureContext(Landroid/view/contentcapture/ContentCaptureContext;)V
    .registers 3
    .param p1, "context"    # Landroid/view/contentcapture/ContentCaptureContext;

    .line 694
    iget v0, p0, Landroid/view/contentcapture/MainContentCaptureSessionV2;->mId:I

    invoke-virtual {p0, v0, p1}, Landroid/view/contentcapture/MainContentCaptureSessionV2;->internalNotifyContextUpdated(ILandroid/view/contentcapture/ContentCaptureContext;)V

    .line 695
    return-void
.end method
