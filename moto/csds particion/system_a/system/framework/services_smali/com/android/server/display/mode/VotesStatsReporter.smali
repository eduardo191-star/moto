.class Lcom/android/server/display/mode/VotesStatsReporter;
.super Ljava/lang/Object;
.source "VotesStatsReporter.java"


# static fields
.field private static final REFRESH_RATE_NOT_LIMITED:I = 0x3e8

.field private static final TAG:Ljava/lang/String; = "VotesStatsReporter"


# instance fields
.field private final mFrameworkStatsLogReportingEnabled:Z

.field private final mIgnoredRenderRate:Z

.field private mLastMinPriorityReported:I


# direct methods
.method public constructor <init>(ZZ)V
    .registers 4
    .param p1, "ignoreRenderRate"    # Z
    .param p2, "refreshRateVotingTelemetryEnabled"    # Z

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const/16 v0, 0x15

    iput v0, p0, Lcom/android/server/display/mode/VotesStatsReporter;->mLastMinPriorityReported:I

    .line 44
    iput-boolean p1, p0, Lcom/android/server/display/mode/VotesStatsReporter;->mIgnoredRenderRate:Z

    .line 45
    iput-boolean p2, p0, Lcom/android/server/display/mode/VotesStatsReporter;->mFrameworkStatsLogReportingEnabled:Z

    .line 46
    return-void
.end method

.method private static getMaxRefreshRate(Lcom/android/server/display/mode/Vote;Z)I
    .registers 7
    .param p0, "vote"    # Lcom/android/server/display/mode/Vote;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "ignoreRenderRate"    # Z

    .line 115
    const/16 v0, 0x3e8

    .line 116
    .local v0, "maxRefreshRate":I
    instance-of v1, p0, Lcom/android/server/display/mode/RefreshRateVote$PhysicalVote;

    if-eqz v1, :cond_d

    move-object v1, p0

    check-cast v1, Lcom/android/server/display/mode/RefreshRateVote$PhysicalVote;

    .line 117
    .local v1, "physicalVote":Lcom/android/server/display/mode/RefreshRateVote$PhysicalVote;
    iget v2, v1, Lcom/android/server/display/mode/RefreshRateVote;->mMaxRefreshRate:F

    float-to-int v0, v2

    goto :goto_62

    .line 118
    .end local v1    # "physicalVote":Lcom/android/server/display/mode/RefreshRateVote$PhysicalVote;
    :cond_d
    if-nez p1, :cond_1a

    instance-of v1, p0, Lcom/android/server/display/mode/RefreshRateVote$RenderVote;

    if-eqz v1, :cond_1a

    move-object v1, p0

    check-cast v1, Lcom/android/server/display/mode/RefreshRateVote$RenderVote;

    .line 119
    .local v1, "renderVote":Lcom/android/server/display/mode/RefreshRateVote$RenderVote;
    iget v2, v1, Lcom/android/server/display/mode/RefreshRateVote;->mMaxRefreshRate:F

    float-to-int v0, v2

    goto :goto_62

    .line 120
    .end local v1    # "renderVote":Lcom/android/server/display/mode/RefreshRateVote$RenderVote;
    :cond_1a
    instance-of v1, p0, Lcom/android/server/display/mode/SupportedRefreshRatesVote;

    if-eqz v1, :cond_3d

    move-object v1, p0

    check-cast v1, Lcom/android/server/display/mode/SupportedRefreshRatesVote;

    .line 122
    .local v1, "refreshRatesVote":Lcom/android/server/display/mode/SupportedRefreshRatesVote;
    const/4 v0, 0x0

    .line 123
    iget-object v2, v1, Lcom/android/server/display/mode/SupportedRefreshRatesVote;->mRefreshRates:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_28
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/display/mode/SupportedRefreshRatesVote$RefreshRates;

    .line 124
    .local v3, "rr":Lcom/android/server/display/mode/SupportedRefreshRatesVote$RefreshRates;
    iget v4, v3, Lcom/android/server/display/mode/SupportedRefreshRatesVote$RefreshRates;->mPeakRefreshRate:F

    float-to-int v4, v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 125
    .end local v3    # "rr":Lcom/android/server/display/mode/SupportedRefreshRatesVote$RefreshRates;
    goto :goto_28

    :cond_3c
    goto :goto_62

    .line 126
    .end local v1    # "refreshRatesVote":Lcom/android/server/display/mode/SupportedRefreshRatesVote;
    :cond_3d
    instance-of v1, p0, Lcom/android/server/display/mode/CombinedVote;

    nop

    if-eqz v1, :cond_62

    move-object v1, p0

    check-cast v1, Lcom/android/server/display/mode/CombinedVote;

    .line 127
    .local v1, "combinedVote":Lcom/android/server/display/mode/CombinedVote;
    iget-object v2, v1, Lcom/android/server/display/mode/CombinedVote;->mVotes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    nop

    if-eqz v3, :cond_62

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/display/mode/Vote;

    .line 129
    .local v3, "subVote":Lcom/android/server/display/mode/Vote;
    nop

    .line 130
    invoke-static {v3, p1}, Lcom/android/server/display/mode/VotesStatsReporter;->getMaxRefreshRate(Lcom/android/server/display/mode/Vote;Z)I

    move-result v4

    .line 129
    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 131
    .end local v3    # "subVote":Lcom/android/server/display/mode/Vote;
    goto :goto_4b

    .line 133
    .end local v1    # "combinedVote":Lcom/android/server/display/mode/CombinedVote;
    :cond_62
    :goto_62
    return v0
.end method

.method private reportVoteAdded(IILcom/android/server/display/mode/Vote;)V
    .registers 11
    .param p1, "displayId"    # I
    .param p2, "priority"    # I
    .param p3, "vote"    # Lcom/android/server/display/mode/Vote;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 57
    iget-boolean v0, p0, Lcom/android/server/display/mode/VotesStatsReporter;->mIgnoredRenderRate:Z

    invoke-static {p3, v0}, Lcom/android/server/display/mode/VotesStatsReporter;->getMaxRefreshRate(Lcom/android/server/display/mode/Vote;Z)I

    move-result v0

    .line 58
    .local v0, "maxRefreshRate":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "VotesStatsReporter."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    invoke-static {p2}, Lcom/android/server/display/mode/Vote;->priorityToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 58
    const-wide/32 v2, 0x20000

    invoke-static {v2, v3, v1, v0}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 60
    iget-boolean v1, p0, Lcom/android/server/display/mode/VotesStatsReporter;->mFrameworkStatsLogReportingEnabled:Z

    if-eqz v1, :cond_37

    .line 61
    const/4 v4, 0x1

    const/4 v6, -0x1

    const/16 v1, 0x318

    move v2, p1

    move v3, p2

    move v5, v0

    invoke-static/range {v1 .. v6}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIIIII)V

    .line 66
    :cond_37
    return-void
.end method

.method private reportVoteRemoved(II)V
    .registers 10
    .param p1, "displayId"    # I
    .param p2, "priority"    # I

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VotesStatsReporter."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    invoke-static {p2}, Lcom/android/server/display/mode/Vote;->priorityToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 69
    const-wide/32 v1, 0x20000

    const/4 v3, -0x1

    invoke-static {v1, v2, v0, v3}, Landroid/os/Trace;->traceCounter(JLjava/lang/String;I)V

    .line 71
    iget-boolean v0, p0, Lcom/android/server/display/mode/VotesStatsReporter;->mFrameworkStatsLogReportingEnabled:Z

    if-eqz v0, :cond_32

    .line 72
    const/4 v5, -0x1

    const/4 v6, -0x1

    const/16 v1, 0x318

    const/4 v4, 0x3

    move v2, p1

    move v3, p2

    invoke-static/range {v1 .. v6}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIIIII)V

    .line 76
    :cond_32
    return-void
.end method


# virtual methods
.method reportVoteChanged(IILcom/android/server/display/mode/Vote;)V
    .registers 4
    .param p1, "displayId"    # I
    .param p2, "priority"    # I
    .param p3, "vote"    # Lcom/android/server/display/mode/Vote;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 49
    if-nez p3, :cond_6

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/android/server/display/mode/VotesStatsReporter;->reportVoteRemoved(II)V

    goto :goto_9

    .line 52
    :cond_6
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/display/mode/VotesStatsReporter;->reportVoteAdded(IILcom/android/server/display/mode/Vote;)V

    .line 54
    :goto_9
    return-void
.end method

.method reportVotesActivated(IILandroid/view/Display$Mode;Landroid/util/SparseArray;)V
    .registers 21
    .param p1, "displayId"    # I
    .param p2, "minPriority"    # I
    .param p3, "baseMode"    # Landroid/view/Display$Mode;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Landroid/view/Display$Mode;",
            "Landroid/util/SparseArray<",
            "Lcom/android/server/display/mode/Vote;",
            ">;)V"
        }
    .end annotation

    .line 80
    .local p4, "votes":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/display/mode/Vote;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-boolean v2, v0, Lcom/android/server/display/mode/VotesStatsReporter;->mFrameworkStatsLogReportingEnabled:Z

    if-nez v2, :cond_9

    .line 81
    return-void

    .line 83
    :cond_9
    if-eqz p3, :cond_12

    invoke-virtual/range {p3 .. p3}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v2

    float-to-int v2, v2

    :goto_10
    move v8, v2

    goto :goto_14

    :cond_12
    const/4 v2, -0x1

    goto :goto_10

    .line 84
    .local v8, "selectedRefreshRate":I
    :goto_14
    const/4 v2, 0x0

    .local v2, "priority":I
    :goto_15
    const/16 v3, 0x14

    if-gt v2, v3, :cond_63

    .line 85
    iget v3, v0, Lcom/android/server/display/mode/VotesStatsReporter;->mLastMinPriorityReported:I

    if-ge v2, v3, :cond_22

    if-ge v2, v1, :cond_22

    .line 86
    move-object/from16 v15, p4

    goto :goto_60

    .line 88
    :cond_22
    move-object/from16 v15, p4

    invoke-virtual {v15, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Lcom/android/server/display/mode/Vote;

    .line 89
    .local v14, "vote":Lcom/android/server/display/mode/Vote;
    if-nez v14, :cond_2e

    .line 90
    goto :goto_60

    .line 94
    :cond_2e
    iget v3, v0, Lcom/android/server/display/mode/VotesStatsReporter;->mLastMinPriorityReported:I

    if-lt v2, v3, :cond_44

    if-ge v2, v1, :cond_44

    .line 95
    iget-boolean v3, v0, Lcom/android/server/display/mode/VotesStatsReporter;->mIgnoredRenderRate:Z

    invoke-static {v14, v3}, Lcom/android/server/display/mode/VotesStatsReporter;->getMaxRefreshRate(Lcom/android/server/display/mode/Vote;Z)I

    move-result v9

    .line 96
    .local v9, "maxRefreshRate":I
    const/16 v3, 0x318

    const/4 v6, 0x1

    move/from16 v4, p1

    move v5, v2

    move v7, v9

    invoke-static/range {v3 .. v8}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIIIII)V

    .line 102
    .end local v9    # "maxRefreshRate":I
    :cond_44
    if-lt v2, v1, :cond_5d

    iget v3, v0, Lcom/android/server/display/mode/VotesStatsReporter;->mLastMinPriorityReported:I

    if-ge v2, v3, :cond_5d

    .line 103
    iget-boolean v3, v0, Lcom/android/server/display/mode/VotesStatsReporter;->mIgnoredRenderRate:Z

    invoke-static {v14, v3}, Lcom/android/server/display/mode/VotesStatsReporter;->getMaxRefreshRate(Lcom/android/server/display/mode/Vote;Z)I

    move-result v3

    .line 104
    .local v3, "maxRefreshRate":I
    const/16 v9, 0x318

    const/4 v12, 0x2

    move/from16 v10, p1

    move v11, v2

    move v13, v3

    move-object v4, v14

    .end local v14    # "vote":Lcom/android/server/display/mode/Vote;
    .local v4, "vote":Lcom/android/server/display/mode/Vote;
    move v14, v8

    invoke-static/range {v9 .. v14}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIIIII)V

    goto :goto_5e

    .line 102
    .end local v3    # "maxRefreshRate":I
    .end local v4    # "vote":Lcom/android/server/display/mode/Vote;
    .restart local v14    # "vote":Lcom/android/server/display/mode/Vote;
    :cond_5d
    move-object v4, v14

    .line 110
    .end local v14    # "vote":Lcom/android/server/display/mode/Vote;
    .restart local v4    # "vote":Lcom/android/server/display/mode/Vote;
    :goto_5e
    iput v1, v0, Lcom/android/server/display/mode/VotesStatsReporter;->mLastMinPriorityReported:I

    .line 84
    .end local v4    # "vote":Lcom/android/server/display/mode/Vote;
    :goto_60
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_63
    move-object/from16 v15, p4

    .line 112
    .end local v2    # "priority":I
    return-void
.end method
