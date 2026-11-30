.class public Landroid/net/http/internal/org/chromium/base/TraceEvent;
.super Ljava/lang/Object;
.source "TraceEvent.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/TraceEvent$LooperMonitorHolder;,
        Landroid/net/http/internal/org/chromium/base/TraceEvent$BasicLooperMonitor;,
        Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;,
        Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;,
        Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;,
        Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;,
        Landroid/net/http/internal/org/chromium/base/TraceEvent$IdleTracingLooperMonitor;
    }
.end annotation


# static fields
.field private static volatile blacklist sEnabled:Z

.field private static blacklist sEventNameFilteringEnabled:Z

.field private static volatile blacklist sUiThreadReady:Z


# instance fields
.field private final blacklist mName:Ljava/lang/String;


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetsEnabled()Z
    .registers 1

    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsEventNameFilteringEnabled()Z
    .registers 1

    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEventNameFilteringEnabled:Z

    return v0
.end method

.method private constructor blacklist <init>(Ljava/lang/String;I)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "arg"    # I

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->mName:Ljava/lang/String;

    .line 273
    invoke-static {p1, p2}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->begin(Ljava/lang/String;I)V

    .line 274
    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "arg"    # Ljava/lang/String;

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->mName:Ljava/lang/String;

    .line 267
    invoke-static {p1, p2}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->begin(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    return-void
.end method

.method public static blacklist begin(Ljava/lang/String;)V
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 581
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->begin(Ljava/lang/String;Ljava/lang/String;)V

    .line 582
    return-void
.end method

.method public static blacklist begin(Ljava/lang/String;I)V
    .registers 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "arg"    # I

    .line 602
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->begin(Ljava/lang/String;Z)V

    .line 603
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_f

    .line 604
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->beginWithIntArg(Ljava/lang/String;I)V

    .line 606
    :cond_f
    return-void
.end method

.method public static blacklist begin(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "arg"    # Ljava/lang/String;

    .line 590
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->begin(Ljava/lang/String;Z)V

    .line 591
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_f

    .line 592
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->begin(Ljava/lang/String;Ljava/lang/String;)V

    .line 594
    :cond_f
    return-void
.end method

.method public static blacklist dumpViewHierarchy(JLjava/lang/Object;)V
    .registers 20
    .param p0, "dumpProtoPtr"    # J
    .param p2, "list"    # Ljava/lang/Object;

    .line 723
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_7

    .line 724
    return-void

    .line 729
    :cond_7
    move-object/from16 v1, p2

    check-cast v1, Ljava/util/ArrayList;

    .line 731
    .local v1, "activities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_86

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;

    .line 733
    .local v3, "activity":Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    iget-object v4, v3, Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;->mActivityName:Ljava/lang/String;

    move-wide/from16 v5, p0

    invoke-interface {v0, v4, v5, v6}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->startActivityDump(Ljava/lang/String;J)J

    move-result-wide v14

    .line 734
    .local v14, "activityProtoPtr":J
    iget-object v0, v3, Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;->mViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_85

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;

    .line 740
    .local v16, "view":Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;
    :try_start_3c
    invoke-static/range {v16 .. v16}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;->-$$Nest$fgetmRes(Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;)Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_60

    .line 741
    invoke-static/range {v16 .. v16}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;->-$$Nest$fgetmId(Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;)I

    move-result v0

    if-eqz v0, :cond_5d

    invoke-static/range {v16 .. v16}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;->-$$Nest$fgetmId(Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;)I

    move-result v0

    const/4 v7, -0x1

    if-ne v0, v7, :cond_50

    goto :goto_5d

    .line 743
    :cond_50
    invoke-static/range {v16 .. v16}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;->-$$Nest$fgetmRes(Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;)Landroid/content/res/Resources;

    move-result-object v0

    invoke-static/range {v16 .. v16}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;->-$$Nest$fgetmId(Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;)I

    move-result v7

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_62

    .line 742
    :cond_5d
    :goto_5d
    const-string v0, "__no_id__"

    goto :goto_62

    .line 744
    :cond_60
    const-string v0, "__no_resources__"
    :try_end_62
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_3c .. :try_end_62} :catch_65

    :goto_62
    nop

    .line 747
    .local v0, "resource":Ljava/lang/String;
    move-object v13, v0

    goto :goto_69

    .line 745
    .end local v0    # "resource":Ljava/lang/String;
    :catch_65
    move-exception v0

    .line 746
    .local v0, "e":Landroid/content/res/Resources$NotFoundException;
    const-string v7, "__name_not_found__"

    move-object v13, v7

    .line 748
    .end local v0    # "e":Landroid/content/res/Resources$NotFoundException;
    .local v13, "resource":Ljava/lang/String;
    :goto_69
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v7

    invoke-static/range {v16 .. v16}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;->-$$Nest$fgetmId(Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;)I

    move-result v8

    invoke-static/range {v16 .. v16}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;->-$$Nest$fgetmParentId(Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;)I

    move-result v9

    invoke-static/range {v16 .. v16}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;->-$$Nest$fgetmIsShown(Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;)Z

    move-result v10

    invoke-static/range {v16 .. v16}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;->-$$Nest$fgetmIsDirty(Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;)Z

    move-result v11

    invoke-static/range {v16 .. v16}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;->-$$Nest$fgetmClassName(Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;)Ljava/lang/String;

    move-result-object v12

    .line 749
    invoke-interface/range {v7 .. v15}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->addViewDump(IIZZLjava/lang/String;Ljava/lang/String;J)V

    .line 757
    .end local v13    # "resource":Ljava/lang/String;
    .end local v16    # "view":Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewInfo;
    goto :goto_2e

    .line 758
    .end local v3    # "activity":Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;
    .end local v14    # "activityProtoPtr":J
    :cond_85
    goto :goto_f

    .line 759
    :cond_86
    move-wide/from16 v5, p0

    return-void
.end method

.method public static blacklist enabled()Z
    .registers 1

    .line 387
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    return v0
.end method

.method public static blacklist end(Ljava/lang/String;)V
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 613
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->end(Ljava/lang/String;Ljava/lang/String;)V

    .line 614
    return-void
.end method

.method public static blacklist end(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "arg"    # Ljava/lang/String;

    .line 622
    const-wide/16 v0, 0x0

    invoke-static {p0, p1, v0, v1}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->end(Ljava/lang/String;Ljava/lang/String;J)V

    .line 623
    return-void
.end method

.method public static blacklist end(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 5
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "arg"    # Ljava/lang/String;
    .param p2, "flow"    # J

    .line 632
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->end(Ljava/lang/String;Z)V

    .line 633
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_f

    .line 634
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->end(Ljava/lang/String;J)V

    .line 636
    :cond_f
    return-void
.end method

.method public static blacklist eventNameFilteringEnabled()Z
    .registers 1

    .line 344
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEventNameFilteringEnabled:Z

    return v0
.end method

.method public static blacklist finishAsync(Ljava/lang/String;J)V
    .registers 4
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "id"    # J

    .line 570
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->finishAsync(Ljava/lang/String;J)V

    .line 571
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_e

    .line 572
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->finishAsync(J)V

    .line 574
    :cond_e
    return-void
.end method

.method public static blacklist instant(Ljava/lang/String;)V
    .registers 3
    .param p0, "name"    # Ljava/lang/String;

    .line 395
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_c

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->instant(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    :cond_c
    return-void
.end method

.method public static blacklist instant(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "arg"    # Ljava/lang/String;

    .line 404
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_b

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->instant(Ljava/lang/String;Ljava/lang/String;)V

    .line 405
    :cond_b
    return-void
.end method

.method public static blacklist instantAndroidIPC(Ljava/lang/String;J)V
    .registers 4
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "durMs"    # J

    .line 413
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_b

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->instantAndroidIPC(Ljava/lang/String;J)V

    .line 414
    :cond_b
    return-void
.end method

.method public static blacklist instantAndroidToolbar(III)V
    .registers 4
    .param p0, "blockReason"    # I
    .param p1, "allowReason"    # I
    .param p2, "snapshotDiff"    # I

    .line 423
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_b

    .line 424
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->instantAndroidToolbar(III)V

    .line 426
    :cond_b
    return-void
.end method

.method static synthetic blacklist lambda$snapshotViewHierarchy$0(JLjava/util/ArrayList;)V
    .registers 4
    .param p0, "flow"    # J
    .param p2, "views"    # Ljava/util/ArrayList;

    .line 546
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->initViewHierarchyDump(JLjava/lang/Object;)V

    .line 547
    return-void
.end method

.method public static blacklist maybeEnableEarlyTracing(Z)V
    .registers 3
    .param p0, "readCommandLine"    # Z

    .line 357
    if-eqz p0, :cond_5

    .line 358
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->maybeEnableInBrowserProcess()V

    .line 360
    :cond_5
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->enabled()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 362
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sUiThreadReady:Z

    if-eqz v0, :cond_1a

    .line 363
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->getUiThreadLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent$LooperMonitorHolder;->-$$Nest$sfgetsInstance()Landroid/net/http/internal/org/chromium/base/TraceEvent$BasicLooperMonitor;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Looper;->setMessageLogging(Landroid/util/Printer;)V

    .line 366
    :cond_1a
    return-void
.end method

.method public static blacklist onNativeTracingReady()V
    .registers 1

    .line 369
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->registerEnabledObserver()V

    .line 370
    return-void
.end method

.method static blacklist onUiThreadReady()V
    .registers 2

    .line 374
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sUiThreadReady:Z

    .line 375
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_15

    .line 376
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->updateEnabledState()V

    .line 377
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->getUiThreadLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent$LooperMonitorHolder;->-$$Nest$sfgetsInstance()Landroid/net/http/internal/org/chromium/base/TraceEvent$BasicLooperMonitor;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Looper;->setMessageLogging(Landroid/util/Printer;)V

    .line 379
    :cond_15
    return-void
.end method

.method public static blacklist scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 311
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist scoped(Ljava/lang/String;I)Landroid/net/http/internal/org/chromium/base/TraceEvent;
    .registers 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "arg"    # I

    .line 305
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->enabled()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->enabled()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x0

    return-object v0

    .line 306
    :cond_e
    new-instance v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/TraceEvent;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method public static blacklist scoped(Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;
    .registers 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "arg"    # Ljava/lang/String;

    .line 291
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->enabled()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->enabled()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x0

    return-object v0

    .line 292
    :cond_e
    new-instance v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/TraceEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static blacklist setEnabled(Z)V
    .registers 3
    .param p0, "enabled"    # Z

    .line 317
    if-eqz p0, :cond_5

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->disable()V

    .line 320
    :cond_5
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eq v0, p0, :cond_1e

    .line 321
    sput-boolean p0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    .line 323
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sUiThreadReady:Z

    if-eqz v0, :cond_1e

    .line 324
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->getUiThreadLooper()Landroid/os/Looper;

    move-result-object v0

    .line 325
    if-eqz p0, :cond_1a

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent$LooperMonitorHolder;->-$$Nest$sfgetsInstance()Landroid/net/http/internal/org/chromium/base/TraceEvent$BasicLooperMonitor;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    invoke-virtual {v0, v1}, Landroid/os/Looper;->setMessageLogging(Landroid/util/Printer;)V

    .line 329
    :cond_1e
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_25

    .line 330
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->dumpActivityStartupEvents()V

    .line 333
    :cond_25
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sUiThreadReady:Z

    if-eqz v0, :cond_2c

    .line 334
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->updateEnabledState()V

    .line 336
    :cond_2c
    return-void
.end method

.method public static blacklist setEventNameFilteringEnabled(Z)V
    .registers 1
    .param p0, "enabled"    # Z

    .line 340
    sput-boolean p0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEventNameFilteringEnabled:Z

    .line 341
    return-void
.end method

.method public static blacklist snapshotViewHierarchy()V
    .registers 6

    .line 525
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_33

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->viewHierarchyDumpEnabled()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 527
    const-string v0, "instantAndroidViewHierarchy"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->begin(Ljava/lang/String;)V

    .line 530
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->snapshotViewHierarchyState()Ljava/util/ArrayList;

    move-result-object v1

    .line 531
    .local v1, "views":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 532
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->end(Ljava/lang/String;)V

    .line 533
    return-void

    .line 540
    :cond_21
    invoke-virtual {v1}, Ljava/util/ArrayList;->hashCode()I

    move-result v2

    int-to-long v2, v2

    .line 542
    .local v2, "flow":J
    new-instance v4, Landroid/net/http/internal/org/chromium/base/TraceEvent$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, v3, v1}, Landroid/net/http/internal/org/chromium/base/TraceEvent$$ExternalSyntheticLambda0;-><init>(JLjava/util/ArrayList;)V

    const/4 v5, 0x0

    invoke-static {v5, v4}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postTask(ILjava/lang/Runnable;)V

    .line 548
    const/4 v4, 0x0

    invoke-static {v0, v4, v2, v3}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->end(Ljava/lang/String;Ljava/lang/String;J)V

    .line 550
    .end local v1    # "views":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;>;"
    .end local v2    # "flow":J
    :cond_33
    return-void
.end method

.method public static blacklist snapshotViewHierarchyState()Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;",
            ">;"
        }
    .end annotation

    .line 639
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_c

    .line 640
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 644
    :cond_c
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 645
    .local v0, "views":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;>;"
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->getRunningActivities()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    .line 646
    .local v2, "a":Landroid/app/Activity;
    new-instance v3, Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 647
    nop

    .line 648
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;

    .line 650
    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v4

    .line 647
    const/4 v5, 0x0

    invoke-static {v3, v5, v4}, Landroid/net/http/internal/org/chromium/base/TraceEvent$ViewHierarchyDumper;->-$$Nest$smdumpView(Landroid/net/http/internal/org/chromium/base/TraceEvent$ActivityInfo;ILandroid/view/View;)V

    .line 651
    .end local v2    # "a":Landroid/app/Activity;
    goto :goto_1a

    .line 652
    :cond_54
    return-object v0
.end method

.method public static blacklist startAsync(Ljava/lang/String;J)V
    .registers 4
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "id"    # J

    .line 558
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->startAsync(Ljava/lang/String;J)V

    .line 559
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_e

    .line 560
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->startAsync(Ljava/lang/String;J)V

    .line 562
    :cond_e
    return-void
.end method

.method public static blacklist startupActivityStart(JJ)V
    .registers 5
    .param p0, "activityId"    # J
    .param p2, "startTimeMs"    # J

    .line 496
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_c

    .line 497
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->startupActivityStart(JJ)V

    goto :goto_f

    .line 499
    :cond_c
    invoke-static {p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->startupActivityStart(JJ)V

    .line 501
    :goto_f
    return-void
.end method

.method public static blacklist startupLaunchCause(JI)V
    .registers 10
    .param p0, "activityId"    # J
    .param p2, "launchCause"    # I

    .line 505
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_12

    .line 506
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v1

    .line 507
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    move-wide v2, p0

    move v6, p2

    .end local p0    # "activityId":J
    .end local p2    # "launchCause":I
    .local v2, "activityId":J
    .local v6, "launchCause":I
    invoke-interface/range {v1 .. v6}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->startupLaunchCause(JJI)V

    goto :goto_17

    .line 509
    .end local v2    # "activityId":J
    .end local v6    # "launchCause":I
    .restart local p0    # "activityId":J
    .restart local p2    # "launchCause":I
    :cond_12
    move-wide v2, p0

    move v6, p2

    .end local p0    # "activityId":J
    .end local p2    # "launchCause":I
    .restart local v2    # "activityId":J
    .restart local v6    # "launchCause":I
    invoke-static {v2, v3, v6}, Landroid/net/http/internal/org/chromium/base/EarlyTraceEvent;->startupLaunchCause(JI)V

    .line 511
    :goto_17
    return-void
.end method

.method public static blacklist startupTimeToFirstVisibleContent2(JJJ)V
    .registers 14
    .param p0, "activityId"    # J
    .param p2, "startTimeMs"    # J
    .param p4, "durationMs"    # J

    .line 516
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-nez v0, :cond_5

    return-void

    .line 517
    :cond_5
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v1

    move-wide v2, p0

    move-wide v4, p2

    move-wide v6, p4

    .end local p0    # "activityId":J
    .end local p2    # "startTimeMs":J
    .end local p4    # "durationMs":J
    .local v2, "activityId":J
    .local v4, "startTimeMs":J
    .local v6, "durationMs":J
    invoke-interface/range {v1 .. v7}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->startupTimeToFirstVisibleContent2(JJJ)V

    .line 518
    return-void
.end method

.method public static blacklist webViewStartupFirstInstance(JJZ)V
    .registers 12
    .param p0, "startTimeMs"    # J
    .param p2, "durationMs"    # J
    .param p4, "includedGlobalStartup"    # Z

    .line 458
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_f

    .line 459
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v1

    .line 460
    move-wide v2, p0

    move-wide v4, p2

    move v6, p4

    .end local p0    # "startTimeMs":J
    .end local p2    # "durationMs":J
    .end local p4    # "includedGlobalStartup":Z
    .local v2, "startTimeMs":J
    .local v4, "durationMs":J
    .local v6, "includedGlobalStartup":Z
    invoke-interface/range {v1 .. v6}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->webViewStartupFirstInstance(JJZ)V

    goto :goto_12

    .line 458
    .end local v2    # "startTimeMs":J
    .end local v4    # "durationMs":J
    .end local v6    # "includedGlobalStartup":Z
    .restart local p0    # "startTimeMs":J
    .restart local p2    # "durationMs":J
    .restart local p4    # "includedGlobalStartup":Z
    :cond_f
    move-wide v2, p0

    move-wide v4, p2

    move v6, p4

    .line 462
    .end local p0    # "startTimeMs":J
    .end local p2    # "durationMs":J
    .end local p4    # "includedGlobalStartup":Z
    .restart local v2    # "startTimeMs":J
    .restart local v4    # "durationMs":J
    .restart local v6    # "includedGlobalStartup":Z
    :goto_12
    return-void
.end method

.method public static blacklist webViewStartupNotFirstInstance(JJ)V
    .registers 5
    .param p0, "startTimeMs"    # J
    .param p2, "durationMs"    # J

    .line 470
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_b

    .line 471
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->webViewStartupNotFirstInstance(JJ)V

    .line 473
    :cond_b
    return-void
.end method

.method public static blacklist webViewStartupStage1(JJ)V
    .registers 5
    .param p0, "startTimeMs"    # J
    .param p2, "durationMs"    # J

    .line 445
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_b

    .line 446
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->webViewStartupStage1(JJ)V

    .line 448
    :cond_b
    return-void
.end method

.method public static blacklist webViewStartupStartChromiumLocked(JJIII)V
    .registers 16
    .param p0, "startTimeMs"    # J
    .param p2, "durationMs"    # J
    .param p4, "startCallSite"    # I
    .param p5, "finishCallSite"    # I
    .param p6, "startupMode"    # I

    .line 487
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_11

    .line 488
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v1

    .line 489
    move-wide v2, p0

    move-wide v4, p2

    move v6, p4

    move v7, p5

    move v8, p6

    .end local p0    # "startTimeMs":J
    .end local p2    # "durationMs":J
    .end local p4    # "startCallSite":I
    .end local p5    # "finishCallSite":I
    .end local p6    # "startupMode":I
    .local v2, "startTimeMs":J
    .local v4, "durationMs":J
    .local v6, "startCallSite":I
    .local v7, "finishCallSite":I
    .local v8, "startupMode":I
    invoke-interface/range {v1 .. v8}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->webViewStartupStartChromiumLocked(JJIII)V

    goto :goto_16

    .line 487
    .end local v2    # "startTimeMs":J
    .end local v4    # "durationMs":J
    .end local v6    # "startCallSite":I
    .end local v7    # "finishCallSite":I
    .end local v8    # "startupMode":I
    .restart local p0    # "startTimeMs":J
    .restart local p2    # "durationMs":J
    .restart local p4    # "startCallSite":I
    .restart local p5    # "finishCallSite":I
    .restart local p6    # "startupMode":I
    :cond_11
    move-wide v2, p0

    move-wide v4, p2

    move v6, p4

    move v7, p5

    move v8, p6

    .line 492
    .end local p0    # "startTimeMs":J
    .end local p2    # "durationMs":J
    .end local p4    # "startCallSite":I
    .end local p5    # "finishCallSite":I
    .end local p6    # "startupMode":I
    .restart local v2    # "startTimeMs":J
    .restart local v4    # "durationMs":J
    .restart local v6    # "startCallSite":I
    .restart local v7    # "finishCallSite":I
    .restart local v8    # "startupMode":I
    :goto_16
    return-void
.end method

.method public static blacklist webViewStartupTotalFactoryInit(JJ)V
    .registers 5
    .param p0, "startTimeMs"    # J
    .param p2, "durationMs"    # J

    .line 434
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->sEnabled:Z

    if-eqz v0, :cond_b

    .line 435
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEventJni;->get()Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/base/TraceEvent$Natives;->webViewStartupTotalFactoryInit(JJ)V

    .line 437
    :cond_b
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 2

    .line 278
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/TraceEvent;->mName:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->end(Ljava/lang/String;)V

    .line 279
    return-void
.end method
