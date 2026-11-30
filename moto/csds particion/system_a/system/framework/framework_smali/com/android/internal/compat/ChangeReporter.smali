.class public final Lcom/android/internal/compat/ChangeReporter;
.super Ljava/lang/Object;
.source "ChangeReporter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/compat/ChangeReporter$ChangeReport;,
        Lcom/android/internal/compat/ChangeReporter$Source;,
        Lcom/android/internal/compat/ChangeReporter$State;
    }
.end annotation


# static fields
.field private static final blacklist NEW_CHANGE_REPORT_SET:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Lcom/android/internal/compat/ChangeReporter$ChangeReport;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final blacklist SOURCE_APP_PROCESS:I = 0x1

.field public static final blacklist SOURCE_SYSTEM_SERVER:I = 0x2

.field public static final blacklist SOURCE_UNKNOWN_SOURCE:I = 0x0

.field public static final blacklist STATE_DISABLED:I = 0x2

.field public static final blacklist STATE_ENABLED:I = 0x1

.field public static final blacklist STATE_LOGGED:I = 0x3

.field public static final blacklist STATE_UNKNOWN_STATE:I = 0x0

.field private static final blacklist TAG:Ljava/lang/String; = "CompatChangeReporter"


# instance fields
.field private blacklist mDebugLogAll:Z

.field private final blacklist mReportedChanges:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Lcom/android/internal/compat/ChangeReporter$ChangeReport;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mSource:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 47
    new-instance v0, Lcom/android/internal/compat/ChangeReporter$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/internal/compat/ChangeReporter$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/android/internal/compat/ChangeReporter;->NEW_CHANGE_REPORT_SET:Ljava/util/function/Function;

    return-void
.end method

.method public constructor blacklist <init>(I)V
    .registers 3
    .param p1, "source"    # I

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput p1, p0, Lcom/android/internal/compat/ChangeReporter;->mSource:I

    .line 83
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/compat/ChangeReporter;->mReportedChanges:Ljava/util/concurrent/ConcurrentHashMap;

    .line 84
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/internal/compat/ChangeReporter;->mDebugLogAll:Z

    .line 85
    return-void
.end method

.method private blacklist checkAndSetIsAlreadyReported(ILcom/android/internal/compat/ChangeReporter$ChangeReport;)Z
    .registers 4
    .param p1, "uid"    # I
    .param p2, "changeReport"    # Lcom/android/internal/compat/ChangeReporter$ChangeReport;

    .line 216
    invoke-direct {p0, p1, p2}, Lcom/android/internal/compat/ChangeReporter;->isAlreadyReported(ILcom/android/internal/compat/ChangeReporter$ChangeReport;)Z

    move-result v0

    .line 217
    .local v0, "isAlreadyReported":Z
    if-nez v0, :cond_9

    .line 218
    invoke-direct {p0, p1, p2}, Lcom/android/internal/compat/ChangeReporter;->markAsReported(ILcom/android/internal/compat/ChangeReporter$ChangeReport;)V

    .line 220
    :cond_9
    return v0
.end method

.method private blacklist debugLog(IJI)V
    .registers 9
    .param p1, "uid"    # I
    .param p2, "changeId"    # J
    .param p4, "state"    # I

    .line 244
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 245
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p4}, Lcom/android/internal/compat/ChangeReporter;->stateToString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    .line 244
    const-string v1, "Compat change id reported: %d; UID %d; state: %s"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 246
    .local v0, "message":Ljava/lang/String;
    iget v1, p0, Lcom/android/internal/compat/ChangeReporter;->mSource:I

    const/4 v2, 0x2

    const-string v3, "CompatChangeReporter"

    if-ne v1, v2, :cond_21

    .line 247
    invoke-static {v3, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_24

    .line 249
    :cond_21
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :goto_24
    return-void
.end method

.method private blacklist isAlreadyReported(ILcom/android/internal/compat/ChangeReporter$ChangeReport;)Z
    .registers 6
    .param p1, "uid"    # I
    .param p2, "report"    # Lcom/android/internal/compat/ChangeReporter$ChangeReport;

    .line 224
    iget-object v0, p0, Lcom/android/internal/compat/ChangeReporter;->mReportedChanges:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$static$0(Ljava/lang/Integer;)Ljava/util/Set;
    .registers 2
    .param p0, "uid"    # Ljava/lang/Integer;

    .line 48
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method private blacklist markAsReported(ILcom/android/internal/compat/ChangeReporter$ChangeReport;)V
    .registers 6
    .param p1, "uid"    # I
    .param p2, "report"    # Lcom/android/internal/compat/ChangeReporter$ChangeReport;

    .line 228
    iget-object v0, p0, Lcom/android/internal/compat/ChangeReporter;->mReportedChanges:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/android/internal/compat/ChangeReporter;->NEW_CHANGE_REPORT_SET:Ljava/util/function/Function;

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 229
    return-void
.end method

.method private blacklist shouldWriteToDebug(ZIZ)Z
    .registers 9
    .param p1, "isAlreadyReported"    # Z
    .param p2, "state"    # I
    .param p3, "isLoggableBySdk"    # Z

    .line 162
    iget-boolean v0, p0, Lcom/android/internal/compat/ChangeReporter;->mDebugLogAll:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    .line 164
    :cond_6
    const/4 v0, 0x0

    if-eqz p1, :cond_a

    return v0

    .line 169
    :cond_a
    invoke-static {}, Lcom/android/internal/compat/flags/Flags;->skipOldAndDisabledCompatLogging()Z

    move-result v2

    .line 170
    .local v2, "skipLoggingFlag":Z
    if-eqz v2, :cond_22

    const-string v3, "CompatChangeReporter"

    const/4 v4, 0x3

    invoke-static {v3, v4}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_1a

    goto :goto_22

    .line 173
    :cond_1a
    if-eqz p3, :cond_20

    const/4 v3, 0x2

    if-eq p2, v3, :cond_20

    goto :goto_21

    :cond_20
    move v1, v0

    :goto_21
    return v1

    .line 170
    :cond_22
    :goto_22
    return v1
.end method

.method private static blacklist stateToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "state"    # I

    .line 260
    packed-switch p0, :pswitch_data_10

    .line 268
    const-string v0, "UNKNOWN"

    return-object v0

    .line 262
    :pswitch_6
    const-string v0, "LOGGED"

    return-object v0

    .line 266
    :pswitch_9
    const-string v0, "DISABLED"

    return-object v0

    .line 264
    :pswitch_c
    const-string v0, "ENABLED"

    return-object v0

    nop

    :pswitch_data_10
    .packed-switch 0x1
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method


# virtual methods
.method public blacklist reportChange(IJI)V
    .registers 11
    .param p1, "uid"    # I
    .param p2, "changeId"    # J
    .param p4, "state"    # I

    .line 119
    const/4 v5, 0x1

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/compat/ChangeReporter;->reportChange(IJIZ)V

    .line 120
    return-void
.end method

.method public blacklist reportChange(IJIZ)V
    .registers 13
    .param p1, "uid"    # I
    .param p2, "changeId"    # J
    .param p4, "state"    # I
    .param p5, "isLoggableBySdk"    # Z

    .line 99
    new-instance v0, Lcom/android/internal/compat/ChangeReporter$ChangeReport;

    invoke-direct {v0, p2, p3, p4}, Lcom/android/internal/compat/ChangeReporter$ChangeReport;-><init>(JI)V

    .line 100
    invoke-direct {p0, p1, v0}, Lcom/android/internal/compat/ChangeReporter;->checkAndSetIsAlreadyReported(ILcom/android/internal/compat/ChangeReporter$ChangeReport;)Z

    move-result v0

    .line 101
    .local v0, "isAlreadyReported":Z
    if-nez v0, :cond_15

    .line 102
    const/16 v1, 0xe4

    iget v6, p0, Lcom/android/internal/compat/ChangeReporter;->mSource:I

    move v2, p1

    move-wide v3, p2

    move v5, p4

    invoke-static/range {v1 .. v6}, Lcom/android/internal/util/FrameworkStatsLog;->write(IIJII)V

    .line 105
    :cond_15
    invoke-direct {p0, v0, p4, p5}, Lcom/android/internal/compat/ChangeReporter;->shouldWriteToDebug(ZIZ)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 106
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/compat/ChangeReporter;->debugLog(IJI)V

    .line 108
    :cond_1e
    return-void
.end method

.method public blacklist resetReportedChanges(I)V
    .registers 4
    .param p1, "uid"    # I

    .line 240
    iget-object v0, p0, Lcom/android/internal/compat/ChangeReporter;->mReportedChanges:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    return-void
.end method

.method blacklist shouldWriteToDebug(IJI)Z
    .registers 11
    .param p1, "uid"    # I
    .param p2, "changeId"    # J
    .param p4, "state"    # I

    .line 187
    const/4 v5, 0x1

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/compat/ChangeReporter;->shouldWriteToDebug(IJIZ)Z

    move-result v0

    return v0
.end method

.method blacklist shouldWriteToDebug(IJIZ)Z
    .registers 7
    .param p1, "uid"    # I
    .param p2, "changeId"    # J
    .param p4, "state"    # I
    .param p5, "isLoggableBySdk"    # Z

    .line 203
    new-instance v0, Lcom/android/internal/compat/ChangeReporter$ChangeReport;

    invoke-direct {v0, p2, p3, p4}, Lcom/android/internal/compat/ChangeReporter$ChangeReport;-><init>(JI)V

    .line 204
    invoke-direct {p0, p1, v0}, Lcom/android/internal/compat/ChangeReporter;->isAlreadyReported(ILcom/android/internal/compat/ChangeReporter$ChangeReport;)Z

    move-result v0

    .line 203
    invoke-direct {p0, v0, p4, p5}, Lcom/android/internal/compat/ChangeReporter;->shouldWriteToDebug(ZIZ)Z

    move-result v0

    return v0
.end method

.method blacklist shouldWriteToStatsLog(IJI)Z
    .registers 6
    .param p1, "uid"    # I
    .param p2, "changeId"    # J
    .param p4, "state"    # I

    .line 146
    new-instance v0, Lcom/android/internal/compat/ChangeReporter$ChangeReport;

    invoke-direct {v0, p2, p3, p4}, Lcom/android/internal/compat/ChangeReporter$ChangeReport;-><init>(JI)V

    invoke-direct {p0, p1, v0}, Lcom/android/internal/compat/ChangeReporter;->isAlreadyReported(ILcom/android/internal/compat/ChangeReporter$ChangeReport;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public blacklist startDebugLogAll()V
    .registers 2

    .line 126
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/internal/compat/ChangeReporter;->mDebugLogAll:Z

    .line 127
    return-void
.end method

.method public blacklist stopDebugLogAll()V
    .registers 2

    .line 133
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/internal/compat/ChangeReporter;->mDebugLogAll:Z

    .line 134
    return-void
.end method
