.class final Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;
.super Ljava/lang/Object;
.source "TraceEvent.java"

# interfaces
.implements Landroid/os/MessageQueue$IdleHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/TraceEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ViewHierarchyDumper"
.end annotation


# static fields
.field private static final blacklist MIN_VIEW_DUMP_INTERVAL_MILLIS:J = 0x3e8L

.field private static blacklist sInstance:Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;


# instance fields
.field private blacklist mLastDumpTs:J


# direct methods
.method static bridge synthetic blacklist -$$Nest$smdumpView(Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;ILandroid/view/View;)V
    .registers 3

    invoke-static {p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->dumpView(Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;ILandroid/view/View;)V

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 827
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist dumpView(Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;ILandroid/view/View;)V
    .registers 11
    .param p0, "collection"    # Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;
    .param p1, "parentId"    # I
    .param p2, "v"    # Landroid/view/View;

    .line 851
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 852
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v1

    .line 853
    .local v1, "id":I
    iget-object v7, p0, Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;->mViews:Ljava/util/ArrayList;

    new-instance v0, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;

    .line 857
    invoke-virtual {p2}, Landroid/view/View;->isShown()Z

    move-result v3

    .line 858
    invoke-virtual {p2}, Landroid/view/View;->isDirty()Z

    move-result v4

    .line 859
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    .line 860
    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    move v2, p1

    .end local p1    # "parentId":I
    .local v2, "parentId":I
    invoke-direct/range {v0 .. v6}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;-><init>(IIZZLjava/lang/String;Landroid/content/res/Resources;)V

    .line 853
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 862
    instance-of p1, p2, Landroid/view/ViewGroup;

    if-eqz p1, :cond_3e

    .line 863
    move-object p1, p2

    check-cast p1, Landroid/view/ViewGroup;

    .line 864
    .local p1, "vg":Landroid/view/ViewGroup;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2e
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_3e

    .line 865
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {p0, v1, v3}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->dumpView(Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;ILandroid/view/View;)V

    .line 864
    add-int/lit8 v0, v0, 0x1

    goto :goto_2e

    .line 868
    .end local v0    # "i":I
    .end local p1    # "vg":Landroid/view/ViewGroup;
    :cond_3e
    return-void
.end method

.method static synthetic blacklist lambda$updateEnabledState$0()V
    .registers 1

    .line 847
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->viewHierarchyDumpEnabled()Z

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->setEnabled(Z)V

    return-void
.end method

.method private static blacklist setEnabled(Z)V
    .registers 3
    .param p0, "value"    # Z

    .line 871
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 872
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->sInstance:Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;

    if-nez v0, :cond_1a

    if-eqz p0, :cond_1a

    .line 873
    new-instance v0, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->sInstance:Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;

    .line 874
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    sget-object v1, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->sInstance:Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    goto :goto_2c

    .line 875
    :cond_1a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->sInstance:Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;

    if-eqz v0, :cond_2c

    if-nez p0, :cond_2c

    .line 876
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    sget-object v1, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->sInstance:Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->removeIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 877
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->sInstance:Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;

    .line 879
    :cond_2c
    :goto_2c
    return-void
.end method

.method public static blacklist updateEnabledState()V
    .registers 2

    .line 845
    new-instance v0, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper$$ExternalSyntheticLambda0;-><init>()V

    const/4 v1, 0x7

    invoke-static {v1, v0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->runOrPostTask(ILjava/lang/Runnable;)V

    .line 848
    return-void
.end method


# virtual methods
.method public final whitelist queueIdle()Z
    .registers 7

    .line 834
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TimeUtils;->elapsedRealtimeMillis()J

    move-result-wide v0

    .line 835
    .local v0, "now":J
    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->mLastDumpTs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_16

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->mLastDumpTs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-lez v2, :cond_1b

    .line 836
    :cond_16
    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->mLastDumpTs:J

    .line 837
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->snapshotViewHierarchy()V

    .line 841
    :cond_1b
    const/4 v2, 0x1

    return v2
.end method
