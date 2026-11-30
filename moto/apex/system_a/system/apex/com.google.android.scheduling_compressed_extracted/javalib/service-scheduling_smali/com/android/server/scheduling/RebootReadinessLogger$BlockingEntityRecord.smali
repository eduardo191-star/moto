.class final Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;
.super Ljava/lang/Object;
.source "RebootReadinessLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/scheduling/RebootReadinessLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BlockingEntityRecord"
.end annotation


# instance fields
.field private mAppUid:I

.field private mComponentName:Ljava/lang/String;

.field private mLastMetricLoggedTime:J

.field private final mType:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmAppUid(Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mAppUid:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mlogLongRebootBlockingIfNecessary(Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->logLongRebootBlockingIfNecessary(J)V

    return-void
.end method

.method private constructor <init>(I)V
    .registers 4

    .line 406
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 407
    iput v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mType:I

    .line 408
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mComponentName:Ljava/lang/String;

    .line 409
    iput p1, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mAppUid:I

    .line 410
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mLastMetricLoggedTime:J

    return-void
.end method

.method synthetic constructor <init>(ILcom/android/server/scheduling/RebootReadinessLogger-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;-><init>(I)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 400
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 401
    iput v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mType:I

    .line 402
    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mComponentName:Ljava/lang/String;

    .line 403
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mLastMetricLoggedTime:J

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/android/server/scheduling/RebootReadinessLogger-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private logLongRebootBlockingIfNecessary(J)V
    .registers 7

    .line 420
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 421
    iget-wide v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mLastMetricLoggedTime:J

    sub-long v2, v0, v2

    cmp-long p1, v2, p1

    if-lez p1, :cond_4b

    .line 422
    iget p1, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mType:I

    invoke-static {p1}, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mapEntityTypeToRebootBlockReason(I)I

    move-result p1

    .line 423
    iget-object p2, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mComponentName:Ljava/lang/String;

    iget v2, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mAppUid:I

    const/16 v3, 0x166

    invoke-static {v3, p1, p2, v2}, Lcom/android/server/scheduling/SchedulingStatsLog;->write(IILjava/lang/String;I)V

    .line 425
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LongRebootBlockingReported  rebootBlockReason="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 426
    invoke-static {p1}, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->rebootBlockReasonToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " componentName="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mComponentName:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " appUid="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mAppUid:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 425
    const-string p2, "RebootReadinessLogger"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    iput-wide v0, p0, Lcom/android/server/scheduling/RebootReadinessLogger$BlockingEntityRecord;->mLastMetricLoggedTime:J

    :cond_4b
    return-void
.end method

.method private static mapEntityTypeToRebootBlockReason(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    return v0

    :cond_4
    const/4 p0, 0x2

    return p0
.end method

.method private static rebootBlockReasonToString(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_c

    const/4 v0, 0x2

    if-eq p0, v0, :cond_9

    .line 455
    const-string p0, "UNKNOWN"

    return-object p0

    .line 451
    :cond_9
    const-string p0, "APP_UID"

    return-object p0

    .line 453
    :cond_c
    const-string p0, "SYSTEM_COMPONENT"

    return-object p0
.end method
