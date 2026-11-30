.class Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;
.super Ljava/lang/Object;
.source "PowerComponentAggregatedPowerStats.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    }
.end annotation


# static fields
.field private static final UNKNOWN:J = -0x1L

.field static final XML_ATTR_ID:Ljava/lang/String; = "id"

.field private static final XML_ATTR_KEY:Ljava/lang/String; = "key"

.field private static final XML_ATTR_UID:Ljava/lang/String; = "uid"

.field private static final XML_TAG_DEVICE_STATS:Ljava/lang/String; = "device-stats"

.field static final XML_TAG_POWER_COMPONENT:Ljava/lang/String; = "power_component"

.field private static final XML_TAG_STATE_STATS:Ljava/lang/String; = "state-stats"

.field private static final XML_TAG_UID_STATS:Ljava/lang/String; = "uid-stats"


# instance fields
.field private final mAggregatedPowerStats:Lcom/android/server/power/stats/AggregatedPowerStats;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mConfig:Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

.field private final mDeviceStates:[I

.field private mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

.field private mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

.field private mPowerStatsTimestamp:J

.field private final mStateStats:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/power/stats/MultiStateStats;",
            ">;"
        }
    .end annotation
.end field

.field private mStateStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

.field private mStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

.field private final mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

.field private final mUidStats:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;",
            ">;"
        }
    .end annotation
.end field

.field private mUidStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

.field private mZeroArray:[J

.field public final powerComponentId:I


# direct methods
.method public static synthetic $r8$lambda$KuERWL2lb6HkFHLMTqDopjIWyGk(Lcom/android/server/power/stats/MultiStateStats;[J[ZLandroid/util/IndentingPrintWriter;Ljava/lang/String;[Lcom/android/server/power/stats/MultiStateStats$States;Ljava/lang/String;Lcom/android/internal/os/PowerStats$PowerStatsFormatter;[I)V
    .registers 9

    .line 0
    invoke-static/range {p0 .. p8}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->lambda$dumpMultiStateStats$0(Lcom/android/server/power/stats/MultiStateStats;[J[ZLandroid/util/IndentingPrintWriter;Ljava/lang/String;[Lcom/android/server/power/stats/MultiStateStats$States;Ljava/lang/String;Lcom/android/internal/os/PowerStats$PowerStatsFormatter;[I)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/power/stats/AggregatedPowerStats;Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;)V
    .registers 5
    .param p1, "aggregatedPowerStats"    # Lcom/android/server/power/stats/AggregatedPowerStats;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "config"    # Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    .line 73
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    .line 84
    iput-object p1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mAggregatedPowerStats:Lcom/android/server/power/stats/AggregatedPowerStats;

    .line 85
    iput-object p2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mConfig:Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;

    .line 86
    invoke-virtual {p2}, Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;->getPowerComponentId()I

    move-result v0

    iput v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->powerComponentId:I

    .line 87
    invoke-virtual {p2}, Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;->getDeviceStateConfig()[Lcom/android/server/power/stats/MultiStateStats$States;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    .line 88
    invoke-virtual {p2}, Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;->getUidStateConfig()[Lcom/android/server/power/stats/MultiStateStats$States;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    .line 89
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStates:[I

    .line 90
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsTimestamp:J

    .line 91
    return-void
.end method

.method private createDeviceStats(J)V
    .registers 7
    .param p1, "timestampMs"    # J

    .line 317
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

    if-nez v0, :cond_16

    .line 318
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    if-nez v0, :cond_9

    .line 319
    return-void

    .line 321
    :cond_9
    new-instance v0, Lcom/android/server/power/stats/MultiStateStats$Factory;

    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    iget v1, v1, Lcom/android/internal/os/PowerStats$Descriptor;->statsArrayLength:I

    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    invoke-direct {v0, v1, v2}, Lcom/android/server/power/stats/MultiStateStats$Factory;-><init>(I[Lcom/android/server/power/stats/MultiStateStats$States;)V

    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

    .line 325
    :cond_16
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

    invoke-virtual {v0}, Lcom/android/server/power/stats/MultiStateStats$Factory;->create()Lcom/android/server/power/stats/MultiStateStats;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    .line 326
    iget-wide v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsTimestamp:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_28

    .line 327
    iget-wide p1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsTimestamp:J

    .line 329
    :cond_28
    cmp-long v0, p1, v2

    if-eqz v0, :cond_57

    .line 330
    const/4 v0, 0x0

    .local v0, "stateId":I
    :goto_2d
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    array-length v1, v1

    if-ge v0, v1, :cond_57

    .line 331
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStates:[I

    aget v1, v1, v0

    .line 332
    .local v1, "state":I
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v2, v0, v1, p1, p2}, Lcom/android/server/power/stats/MultiStateStats;->setState(IIJ)V

    .line 333
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_43
    if-ltz v2, :cond_53

    .line 334
    iget-object v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/power/stats/MultiStateStats;

    .line 335
    .local v3, "stateStats":Lcom/android/server/power/stats/MultiStateStats;
    invoke-virtual {v3, v0, v1, p1, p2}, Lcom/android/server/power/stats/MultiStateStats;->setState(IIJ)V

    .line 333
    .end local v3    # "stateStats":Lcom/android/server/power/stats/MultiStateStats;
    add-int/lit8 v2, v2, -0x1

    goto :goto_43

    :cond_53
    nop

    .line 330
    .end local v1    # "state":I
    .end local v2    # "i":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_2d

    .line 339
    .end local v0    # "stateId":I
    :cond_57
    return-void
.end method

.method private createStateStats(IJ)Lcom/android/server/power/stats/MultiStateStats;
    .registers 7
    .param p1, "key"    # I
    .param p2, "timestampMs"    # J

    .line 342
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

    if-nez v0, :cond_17

    .line 343
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    if-nez v0, :cond_a

    .line 344
    const/4 v0, 0x0

    return-object v0

    .line 346
    :cond_a
    new-instance v0, Lcom/android/server/power/stats/MultiStateStats$Factory;

    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    iget v1, v1, Lcom/android/internal/os/PowerStats$Descriptor;->stateStatsArrayLength:I

    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    invoke-direct {v0, v1, v2}, Lcom/android/server/power/stats/MultiStateStats$Factory;-><init>(I[Lcom/android/server/power/stats/MultiStateStats$States;)V

    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

    .line 350
    :cond_17
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

    invoke-virtual {v0}, Lcom/android/server/power/stats/MultiStateStats$Factory;->create()Lcom/android/server/power/stats/MultiStateStats;

    move-result-object v0

    .line 351
    .local v0, "stateStats":Lcom/android/server/power/stats/MultiStateStats;
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 352
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v1, :cond_2b

    .line 353
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v0, v1}, Lcom/android/server/power/stats/MultiStateStats;->copyStatesFrom(Lcom/android/server/power/stats/MultiStateStats;)V

    .line 356
    :cond_2b
    return-object v0
.end method

.method private createUidStats(Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;J)V
    .registers 8
    .param p1, "uidStats"    # Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    .param p2, "timestampMs"    # J

    .line 360
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

    if-nez v0, :cond_16

    .line 361
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    if-nez v0, :cond_9

    .line 362
    return-void

    .line 364
    :cond_9
    new-instance v0, Lcom/android/server/power/stats/MultiStateStats$Factory;

    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    iget v1, v1, Lcom/android/internal/os/PowerStats$Descriptor;->uidStatsArrayLength:I

    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    invoke-direct {v0, v1, v2}, Lcom/android/server/power/stats/MultiStateStats$Factory;-><init>(I[Lcom/android/server/power/stats/MultiStateStats$States;)V

    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

    .line 368
    :cond_16
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

    invoke-virtual {v0}, Lcom/android/server/power/stats/MultiStateStats$Factory;->create()Lcom/android/server/power/stats/MultiStateStats;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    .line 370
    iget-wide v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsTimestamp:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_28

    .line 371
    iget-wide p2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsTimestamp:J

    .line 373
    :cond_28
    cmp-long v0, p2, v2

    if-eqz v0, :cond_3e

    .line 374
    const/4 v0, 0x0

    .local v0, "stateId":I
    :goto_2d
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    array-length v1, v1

    if-ge v0, v1, :cond_3e

    .line 375
    iget-object v1, p1, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    iget-object v2, p1, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->states:[I

    aget v2, v2, v0

    invoke-virtual {v1, v0, v2, p2, p3}, Lcom/android/server/power/stats/MultiStateStats;->setState(IIJ)V

    .line 374
    add-int/lit8 v0, v0, 0x1

    goto :goto_2d

    .line 378
    .end local v0    # "stateId":I
    :cond_3e
    return-void
.end method

.method private dumpMultiStateStats(Landroid/util/IndentingPrintWriter;Lcom/android/server/power/stats/MultiStateStats;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/os/PowerStats$PowerStatsFormatter;)V
    .registers 20
    .param p1, "ipw"    # Landroid/util/IndentingPrintWriter;
    .param p2, "stats"    # Lcom/android/server/power/stats/MultiStateStats;
    .param p3, "header"    # Ljava/lang/String;
    .param p4, "additionalLabel"    # Ljava/lang/String;
    .param p5, "statsFormatter"    # Lcom/android/internal/os/PowerStats$PowerStatsFormatter;

    .line 499
    const/4 v0, 0x1

    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v0, v1, v2

    move-object v0, v1

    .line 500
    .local v0, "firstLine":[Z
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/power/stats/MultiStateStats;->getDimensionCount()I

    move-result v1

    new-array v1, v1, [J

    .line 501
    .local v1, "values":[J
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/power/stats/MultiStateStats;->getStates()[Lcom/android/server/power/stats/MultiStateStats$States;

    move-result-object v12

    .line 502
    .local v12, "stateInfo":[Lcom/android/server/power/stats/MultiStateStats$States;
    new-instance v13, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$$ExternalSyntheticLambda0;

    move-object v3, v13

    move-object/from16 v4, p2

    move-object v5, v1

    move-object v6, v0

    move-object v7, p1

    move-object/from16 v8, p3

    move-object v9, v12

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    invoke-direct/range {v3 .. v11}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/power/stats/MultiStateStats;[J[ZLandroid/util/IndentingPrintWriter;Ljava/lang/String;[Lcom/android/server/power/stats/MultiStateStats$States;Ljava/lang/String;Lcom/android/internal/os/PowerStats$PowerStatsFormatter;)V

    invoke-static {v12, v13}, Lcom/android/server/power/stats/MultiStateStats$States;->forEachTrackedStateCombination([Lcom/android/server/power/stats/MultiStateStats$States;Ljava/util/function/Consumer;)V

    .line 538
    aget-boolean v2, v0, v2

    if-nez v2, :cond_2d

    .line 539
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 541
    :cond_2d
    return-void
.end method

.method private getUidStats(I)Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    .registers 7
    .param p1, "uid"    # I

    .line 242
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    .line 243
    .local v0, "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    if-nez v0, :cond_55

    .line 244
    new-instance v1, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;-><init>(Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats-IA;)V

    move-object v0, v1

    .line 245
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->states:[I

    .line 246
    const/4 v1, 0x0

    .local v1, "stateId":I
    :goto_19
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    array-length v2, v2

    if-ge v1, v2, :cond_4f

    .line 247
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/server/power/stats/MultiStateStats$States;->isTracked()Z

    move-result v2

    if-eqz v2, :cond_4c

    .line 248
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    iget-object v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    aget-object v3, v3, v1

    .line 249
    invoke-virtual {v3}, Lcom/android/server/power/stats/MultiStateStats$States;->getName()Ljava/lang/String;

    move-result-object v3

    .line 248
    invoke-static {v2, v3}, Lcom/android/server/power/stats/MultiStateStats$States;->findTrackedStateByName([Lcom/android/server/power/stats/MultiStateStats$States;Ljava/lang/String;)I

    move-result v2

    .line 250
    .local v2, "deviceStateId":I
    const/4 v3, -0x1

    nop

    if-eq v2, v3, :cond_4c

    iget-object v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    aget-object v3, v3, v2

    .line 251
    invoke-virtual {v3}, Lcom/android/server/power/stats/MultiStateStats$States;->isTracked()Z

    move-result v3

    if-eqz v3, :cond_4c

    .line 252
    iget-object v3, v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->states:[I

    iget-object v4, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStates:[I

    aget v4, v4, v2

    aput v4, v3, v1

    .line 246
    .end local v2    # "deviceStateId":I
    :cond_4c
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_4f
    nop

    .line 256
    .end local v1    # "stateId":I
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 258
    :cond_55
    return-object v0
.end method

.method private static synthetic lambda$dumpMultiStateStats$0(Lcom/android/server/power/stats/MultiStateStats;[J[ZLandroid/util/IndentingPrintWriter;Ljava/lang/String;[Lcom/android/server/power/stats/MultiStateStats$States;Ljava/lang/String;Lcom/android/internal/os/PowerStats$PowerStatsFormatter;[I)V
    .registers 21
    .param p0, "stats"    # Lcom/android/server/power/stats/MultiStateStats;
    .param p1, "values"    # [J
    .param p2, "firstLine"    # [Z
    .param p3, "ipw"    # Landroid/util/IndentingPrintWriter;
    .param p4, "header"    # Ljava/lang/String;
    .param p5, "stateInfo"    # [Lcom/android/server/power/stats/MultiStateStats$States;
    .param p6, "additionalLabel"    # Ljava/lang/String;
    .param p7, "statsFormatter"    # Lcom/android/internal/os/PowerStats$PowerStatsFormatter;
    .param p8, "states"    # [I

    .line 503
    move-object v0, p1

    move-object/from16 v1, p6

    move-object/from16 v2, p8

    move-object v3, p0

    invoke-virtual {p0, p1, v2}, Lcom/android/server/power/stats/MultiStateStats;->getStats([J[I)V

    .line 504
    const/4 v4, 0x0

    .line 505
    .local v4, "nonZero":Z
    array-length v5, v0

    const/4 v6, 0x0

    move v7, v6

    :goto_d
    nop

    if-ge v7, v5, :cond_1e

    aget-wide v8, v0, v7

    .line 506
    .local v8, "value":J
    const-wide/16 v10, 0x0

    cmp-long v10, v8, v10

    if-eqz v10, :cond_1a

    .line 507
    const/4 v4, 0x1

    .line 508
    goto :goto_1e

    .line 506
    :cond_1a
    nop

    .line 505
    .end local v8    # "value":J
    add-int/lit8 v7, v7, 0x1

    goto :goto_d

    .line 511
    :cond_1e
    :goto_1e
    if-nez v4, :cond_21

    .line 512
    return-void

    .line 515
    :cond_21
    aget-boolean v5, p2, v6

    if-eqz v5, :cond_2b

    .line 516
    invoke-virtual/range {p3 .. p4}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 517
    invoke-virtual {p3}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 519
    :cond_2b
    aput-boolean v6, p2, v6

    .line 520
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 521
    .local v5, "sb":Ljava/lang/StringBuilder;
    const-string v6, "("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 522
    const/4 v6, 0x1

    .line 523
    .local v6, "first":Z
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_39
    array-length v8, v2

    const-string v9, " "

    if-ge v7, v8, :cond_5c

    .line 524
    aget-object v8, p5, v7

    invoke-virtual {v8}, Lcom/android/server/power/stats/MultiStateStats$States;->isTracked()Z

    move-result v8

    if-eqz v8, :cond_59

    .line 525
    if-nez v6, :cond_4b

    .line 526
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 528
    :cond_4b
    const/4 v6, 0x0

    .line 529
    aget-object v8, p5, v7

    invoke-virtual {v8}, Lcom/android/server/power/stats/MultiStateStats$States;->getLabels()[Ljava/lang/String;

    move-result-object v8

    aget v9, v2, v7

    aget-object v8, v8, v9

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 523
    :cond_59
    add-int/lit8 v7, v7, 0x1

    goto :goto_39

    :cond_5c
    nop

    .line 532
    .end local v7    # "i":I
    if-eqz v1, :cond_65

    .line 533
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 535
    :cond_65
    const-string v7, ") "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v7, p7

    invoke-virtual {v7, p1}, Lcom/android/internal/os/PowerStats$PowerStatsFormatter;->format([J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 536
    move-object v8, p3

    invoke-virtual {p3, v5}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/Object;)V

    .line 537
    return-void
.end method


# virtual methods
.method addPowerStats(Lcom/android/internal/os/PowerStats;J)V
    .registers 11
    .param p1, "powerStats"    # Lcom/android/internal/os/PowerStats;
    .param p2, "timestampMs"    # J

    .line 183
    iget-object v0, p1, Lcom/android/internal/os/PowerStats;->descriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    .line 185
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    if-nez v0, :cond_b

    .line 186
    invoke-direct {p0, p2, p3}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->createDeviceStats(J)V

    .line 189
    :cond_b
    iget-object v0, p1, Lcom/android/internal/os/PowerStats;->stateStats:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_13
    if-ltz v0, :cond_37

    .line 190
    iget-object v2, p1, Lcom/android/internal/os/PowerStats;->stateStats:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 191
    .local v2, "key":I
    iget-object v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/power/stats/MultiStateStats;

    .line 192
    .local v3, "stateStats":Lcom/android/server/power/stats/MultiStateStats;
    if-nez v3, :cond_29

    .line 193
    invoke-direct {p0, v2, p2, p3}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->createStateStats(IJ)Lcom/android/server/power/stats/MultiStateStats;

    move-result-object v3

    .line 195
    :cond_29
    iget-object v4, p1, Lcom/android/internal/os/PowerStats;->stateStats:Landroid/util/SparseArray;

    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [J

    invoke-virtual {v3, v4, p2, p3}, Lcom/android/server/power/stats/MultiStateStats;->increment([JJ)V

    .line 189
    .end local v2    # "key":I
    .end local v3    # "stateStats":Lcom/android/server/power/stats/MultiStateStats;
    add-int/lit8 v0, v0, -0x1

    goto :goto_13

    :cond_37
    nop

    .line 197
    .end local v0    # "i":I
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    iget-object v2, p1, Lcom/android/internal/os/PowerStats;->stats:[J

    invoke-virtual {v0, v2, p2, p3}, Lcom/android/server/power/stats/MultiStateStats;->increment([JJ)V

    .line 199
    iget-object v0, p1, Lcom/android/internal/os/PowerStats;->uidStats:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    sub-int/2addr v0, v1

    .restart local v0    # "i":I
    :goto_46
    if-ltz v0, :cond_89

    .line 200
    iget-object v2, p1, Lcom/android/internal/os/PowerStats;->uidStats:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 201
    .local v2, "uid":I
    invoke-direct {p0, v2}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->getUidStats(I)Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    move-result-object v3

    .line 202
    .local v3, "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    iget-object v4, v3, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    if-nez v4, :cond_59

    .line 203
    invoke-direct {p0, v3, p2, p3}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->createUidStats(Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;J)V

    .line 206
    :cond_59
    :try_start_59
    iget-object v4, v3, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    iget-object v5, p1, Lcom/android/internal/os/PowerStats;->uidStats:Landroid/util/SparseArray;

    invoke-virtual {v5, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [J

    invoke-virtual {v4, v5, p2, p3}, Lcom/android/server/power/stats/MultiStateStats;->increment([JJ)V

    .line 207
    iput-boolean v1, v3, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->updated:Z
    :try_end_68
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_59 .. :try_end_68} :catch_69

    .line 210
    goto :goto_86

    .line 208
    :catch_69
    move-exception v4

    .line 209
    .local v4, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "powerStats.uidStats cleared: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "power_component"

    invoke-static {v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    .end local v2    # "uid":I
    .end local v3    # "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    .end local v4    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    :goto_86
    add-int/lit8 v0, v0, -0x1

    goto :goto_46

    :cond_89
    nop

    .line 216
    .end local v0    # "i":I
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    sub-int/2addr v0, v1

    .restart local v0    # "i":I
    :goto_91
    if-ltz v0, :cond_c5

    .line 217
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    .line 218
    .local v1, "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    iget-boolean v2, v1, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->updated:Z

    if-nez v2, :cond_bf

    iget-object v2, v1, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v2, :cond_bf

    .line 219
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mZeroArray:[J

    if-eqz v2, :cond_b0

    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mZeroArray:[J

    array-length v2, v2

    iget-object v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    iget v3, v3, Lcom/android/internal/os/PowerStats$Descriptor;->uidStatsArrayLength:I

    if-eq v2, v3, :cond_b8

    .line 221
    :cond_b0
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    iget v2, v2, Lcom/android/internal/os/PowerStats$Descriptor;->uidStatsArrayLength:I

    new-array v2, v2, [J

    iput-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mZeroArray:[J

    .line 223
    :cond_b8
    iget-object v2, v1, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    iget-object v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mZeroArray:[J

    invoke-virtual {v2, v3, p2, p3}, Lcom/android/server/power/stats/MultiStateStats;->increment([JJ)V

    .line 225
    :cond_bf
    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->updated:Z

    .line 216
    .end local v1    # "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    add-int/lit8 v0, v0, -0x1

    goto :goto_91

    :cond_c5
    nop

    .line 228
    .end local v0    # "i":I
    iput-wide p2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsTimestamp:J

    .line 229
    return-void
.end method

.method collectUids(Ljava/util/Collection;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 262
    .local p1, "uids":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Integer;>;"
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_26

    .line 263
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    iget-object v1, v1, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v1, :cond_23

    .line 264
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 262
    :cond_23
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_26
    nop

    .line 267
    .end local v0    # "i":I
    return-void
.end method

.method dumpDevice(Landroid/util/IndentingPrintWriter;)V
    .registers 14
    .param p1, "ipw"    # Landroid/util/IndentingPrintWriter;

    .line 468
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v0, :cond_16

    .line 469
    iget-object v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    iget-object v4, v0, Lcom/android/internal/os/PowerStats$Descriptor;->name:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    .line 470
    invoke-virtual {v0}, Lcom/android/internal/os/PowerStats$Descriptor;->getDeviceStatsFormatter()Lcom/android/internal/os/PowerStats$PowerStatsFormatter;

    move-result-object v6

    .line 469
    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->dumpMultiStateStats(Landroid/util/IndentingPrintWriter;Lcom/android/server/power/stats/MultiStateStats;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/os/PowerStats$PowerStatsFormatter;)V

    .line 473
    :cond_16
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-eqz v0, :cond_6b

    .line 474
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 475
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    iget-object v1, v1, Lcom/android/internal/os/PowerStats$Descriptor;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " states"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 476
    .local v0, "header":Ljava/lang/String;
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    .line 477
    invoke-virtual {v1}, Lcom/android/internal/os/PowerStats$Descriptor;->getStateStatsFormatter()Lcom/android/internal/os/PowerStats$PowerStatsFormatter;

    move-result-object v1

    .line 478
    .local v1, "formatter":Lcom/android/internal/os/PowerStats$PowerStatsFormatter;
    const/4 v2, 0x0

    move v8, v2

    .local v8, "i":I
    :goto_3e
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v8, v2, :cond_67

    .line 479
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v2, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v9

    .line 480
    .local v9, "key":I
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    invoke-virtual {v2, v9}, Lcom/android/internal/os/PowerStats$Descriptor;->getStateLabel(I)Ljava/lang/String;

    move-result-object v10

    .line 481
    .local v10, "stateLabel":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v2, v8}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/android/server/power/stats/MultiStateStats;

    .line 482
    .local v11, "stateStats":Lcom/android/server/power/stats/MultiStateStats;
    move-object v2, p0

    move-object v3, p1

    move-object v4, v11

    move-object v5, v0

    move-object v6, v10

    move-object v7, v1

    invoke-direct/range {v2 .. v7}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->dumpMultiStateStats(Landroid/util/IndentingPrintWriter;Lcom/android/server/power/stats/MultiStateStats;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/os/PowerStats$PowerStatsFormatter;)V

    .line 478
    .end local v9    # "key":I
    .end local v10    # "stateLabel":Ljava/lang/String;
    .end local v11    # "stateStats":Lcom/android/server/power/stats/MultiStateStats;
    add-int/lit8 v8, v8, 0x1

    goto :goto_3e

    :cond_67
    nop

    .line 484
    .end local v8    # "i":I
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 486
    .end local v0    # "header":Ljava/lang/String;
    .end local v1    # "formatter":Lcom/android/internal/os/PowerStats$PowerStatsFormatter;
    :cond_6b
    return-void
.end method

.method dumpUid(Landroid/util/IndentingPrintWriter;I)V
    .registers 11
    .param p1, "ipw"    # Landroid/util/IndentingPrintWriter;
    .param p2, "uid"    # I

    .line 489
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    .line 490
    .local v0, "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    if-eqz v0, :cond_20

    iget-object v1, v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v1, :cond_20

    .line 491
    iget-object v4, v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    iget-object v5, v1, Lcom/android/internal/os/PowerStats$Descriptor;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    .line 492
    invoke-virtual {v1}, Lcom/android/internal/os/PowerStats$Descriptor;->getUidStatsFormatter()Lcom/android/internal/os/PowerStats$PowerStatsFormatter;

    move-result-object v7

    .line 491
    const/4 v6, 0x0

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->dumpMultiStateStats(Landroid/util/IndentingPrintWriter;Lcom/android/server/power/stats/MultiStateStats;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/os/PowerStats$PowerStatsFormatter;)V

    .line 494
    :cond_20
    return-void
.end method

.method forEachStateStatsKey(Ljava/util/function/IntConsumer;)V
    .registers 4
    .param p1, "consumer"    # Ljava/util/function/IntConsumer;

    .line 297
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_16

    .line 298
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-interface {p1, v1}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 297
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_16
    nop

    .line 300
    .end local v0    # "i":I
    return-void
.end method

.method getAggregatedPowerStats()Lcom/android/server/power/stats/AggregatedPowerStats;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 95
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mAggregatedPowerStats:Lcom/android/server/power/stats/AggregatedPowerStats;

    return-object v0
.end method

.method public getConfig()Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mConfig:Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;

    return-object v0
.end method

.method getDeviceStats([J[I)Z
    .registers 6
    .param p1, "outValues"    # [J
    .param p2, "deviceStates"    # [I

    .line 270
    array-length v0, p2

    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    array-length v1, v1

    if-ne v0, v1, :cond_13

    .line 275
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v0, :cond_11

    .line 276
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/power/stats/MultiStateStats;->getStats([J[I)V

    .line 277
    const/4 v0, 0x1

    return v0

    .line 279
    :cond_11
    const/4 v0, 0x0

    return v0

    .line 271
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid number of tracked states: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " expected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getPowerStatsDescriptor()Lcom/android/internal/os/PowerStats$Descriptor;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 105
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    return-object v0
.end method

.method getStateStats([JI[I)Z
    .registers 7
    .param p1, "outValues"    # [J
    .param p2, "key"    # I
    .param p3, "deviceStates"    # [I

    .line 283
    array-length v0, p3

    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    array-length v1, v1

    if-ne v0, v1, :cond_17

    .line 288
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/power/stats/MultiStateStats;

    .line 289
    .local v0, "stateStats":Lcom/android/server/power/stats/MultiStateStats;
    if-eqz v0, :cond_15

    .line 290
    invoke-virtual {v0, p1, p3}, Lcom/android/server/power/stats/MultiStateStats;->getStats([J[I)V

    .line 291
    const/4 v1, 0x1

    return v1

    .line 293
    :cond_15
    const/4 v1, 0x0

    return v1

    .line 284
    .end local v0    # "stateStats":Lcom/android/server/power/stats/MultiStateStats;
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid number of tracked states: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, p3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " expected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method getUidStats([JI[I)Z
    .registers 7
    .param p1, "outValues"    # [J
    .param p2, "uid"    # I
    .param p3, "uidStates"    # [I

    .line 303
    array-length v0, p3

    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    array-length v1, v1

    if-ne v0, v1, :cond_1d

    .line 308
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    .line 309
    .local v0, "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    if-eqz v0, :cond_1b

    iget-object v1, v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v1, :cond_1b

    .line 310
    iget-object v1, v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v1, p1, p3}, Lcom/android/server/power/stats/MultiStateStats;->getStats([J[I)V

    .line 311
    const/4 v1, 0x1

    return v1

    .line 313
    :cond_1b
    const/4 v1, 0x0

    return v1

    .line 304
    .end local v0    # "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid number of tracked states: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, p3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " expected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method isCompatible(Lcom/android/internal/os/PowerStats;)Z
    .registers 4
    .param p1, "powerStats"    # Lcom/android/internal/os/PowerStats;

    .line 179
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    iget-object v1, p1, Lcom/android/internal/os/PowerStats;->descriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    invoke-virtual {v0, v1}, Lcom/android/internal/os/PowerStats$Descriptor;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_e
    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :goto_11
    const/4 v0, 0x1

    :goto_12
    return v0
.end method

.method public readFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)Z
    .registers 10
    .param p1, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 420
    invoke-interface {p1}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 421
    .local v0, "outerTag":Ljava/lang/String;
    invoke-interface {p1}, Lcom/android/modules/utils/TypedXmlPullParser;->getEventType()I

    move-result v1

    .line 422
    .local v1, "eventType":I
    :goto_8
    const/4 v2, 0x1

    nop

    if-eq v1, v2, :cond_b2

    const/4 v3, 0x3

    if-ne v1, v3, :cond_19

    .line 423
    invoke-interface {p1}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b2

    .line 424
    :cond_19
    const/4 v4, 0x2

    if-ne v1, v4, :cond_ac

    .line 425
    invoke-interface {p1}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v6

    const/4 v7, 0x0

    sparse-switch v6, :sswitch_data_b4

    :cond_28
    goto :goto_52

    :sswitch_29
    const-string/jumbo v2, "uid-stats"

    invoke-virtual {v5, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v3

    goto :goto_53

    :sswitch_34
    const-string/jumbo v2, "state-stats"

    invoke-virtual {v5, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v4

    goto :goto_53

    :sswitch_3f
    const-string v2, "descriptor"

    invoke-virtual {v5, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v7

    goto :goto_53

    :sswitch_49
    const-string v3, "device-stats"

    invoke-virtual {v5, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    goto :goto_53

    :goto_52
    const/4 v2, -0x1

    :goto_53
    const/4 v3, 0x0

    const-wide/16 v4, -0x1

    packed-switch v2, :pswitch_data_c6

    goto :goto_ac

    .line 451
    :pswitch_5a
    const-string/jumbo v2, "uid"

    invoke-interface {p1, v3, v2}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 452
    .local v2, "uid":I
    invoke-direct {p0, v2}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->getUidStats(I)Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    move-result-object v3

    .line 453
    .local v3, "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    iget-object v6, v3, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    if-nez v6, :cond_6c

    .line 454
    invoke-direct {p0, v3, v4, v5}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->createUidStats(Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;J)V

    .line 456
    :cond_6c
    iget-object v4, v3, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v4, p1}, Lcom/android/server/power/stats/MultiStateStats;->readFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)Z

    move-result v4

    if-nez v4, :cond_ac

    .line 457
    return v7

    .line 441
    .end local v2    # "uid":I
    .end local v3    # "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    :pswitch_75
    const-string/jumbo v2, "key"

    invoke-interface {p1, v3, v2}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeInt(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 442
    .local v2, "key":I
    iget-object v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/power/stats/MultiStateStats;

    .line 443
    .local v3, "stats":Lcom/android/server/power/stats/MultiStateStats;
    if-nez v3, :cond_8a

    .line 444
    invoke-direct {p0, v2, v4, v5}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->createStateStats(IJ)Lcom/android/server/power/stats/MultiStateStats;

    move-result-object v3

    .line 446
    :cond_8a
    invoke-virtual {v3, p1}, Lcom/android/server/power/stats/MultiStateStats;->readFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)Z

    move-result v4

    if-nez v4, :cond_ac

    .line 447
    return v7

    .line 433
    .end local v2    # "key":I
    .end local v3    # "stats":Lcom/android/server/power/stats/MultiStateStats;
    :pswitch_91
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    if-nez v2, :cond_98

    .line 434
    invoke-direct {p0, v4, v5}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->createDeviceStats(J)V

    .line 436
    :cond_98
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v2, p1}, Lcom/android/server/power/stats/MultiStateStats;->readFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)Z

    move-result v2

    if-nez v2, :cond_ac

    .line 437
    return v7

    .line 427
    :pswitch_a1
    invoke-static {p1}, Lcom/android/internal/os/PowerStats$Descriptor;->createFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)Lcom/android/internal/os/PowerStats$Descriptor;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    .line 428
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    if-nez v2, :cond_ac

    .line 429
    return v7

    .line 462
    :cond_ac
    :goto_ac
    invoke-interface {p1}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v1

    goto/16 :goto_8

    .line 464
    :cond_b2
    return v2

    nop

    :sswitch_data_b4
    .sparse-switch
        -0x7836a198 -> :sswitch_49
        -0x2c9b2c91 -> :sswitch_3f
        0x6242c63 -> :sswitch_34
        0x5be620e2 -> :sswitch_29
    .end sparse-switch

    :pswitch_data_c6
    .packed-switch 0x0
        :pswitch_a1
        :pswitch_91
        :pswitch_75
        :pswitch_5a
    .end packed-switch
.end method

.method reset()V
    .registers 4

    .line 232
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

    .line 233
    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStatsFactory:Lcom/android/server/power/stats/MultiStateStats$Factory;

    .line 234
    iput-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    .line 235
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 236
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_14
    if-ltz v1, :cond_23

    .line 237
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    iput-object v0, v2, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    .line 236
    add-int/lit8 v1, v1, -0x1

    goto :goto_14

    :cond_23
    nop

    .line 239
    .end local v1    # "i":I
    return-void
.end method

.method setDeviceStats([I[J)V
    .registers 5
    .param p1, "states"    # [I
    .param p2, "values"    # [J

    .line 166
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    if-nez v0, :cond_9

    .line 167
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->createDeviceStats(J)V

    .line 169
    :cond_9
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/power/stats/MultiStateStats;->setStats([I[J)V

    .line 170
    return-void
.end method

.method public setPowerStatsDescriptor(Lcom/android/internal/os/PowerStats$Descriptor;)V
    .registers 2
    .param p1, "powerStatsDescriptor"    # Lcom/android/internal/os/PowerStats$Descriptor;

    .line 109
    iput-object p1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    .line 110
    return-void
.end method

.method setState(IIJ)V
    .registers 9
    .param p1, "stateId"    # I
    .param p2, "state"    # I
    .param p3, "timestampMs"    # J

    .line 114
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    if-nez v0, :cond_7

    .line 115
    invoke-direct {p0, p3, p4}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->createDeviceStats(J)V

    .line 118
    :cond_7
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStates:[I

    aput p2, v0, p1

    .line 120
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/android/server/power/stats/MultiStateStats$States;->isTracked()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 121
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v0, :cond_1e

    .line 122
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/server/power/stats/MultiStateStats;->setState(IIJ)V

    .line 124
    :cond_1e
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_26
    if-ltz v0, :cond_36

    .line 125
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/power/stats/MultiStateStats;

    .line 126
    .local v1, "stateStats":Lcom/android/server/power/stats/MultiStateStats;
    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/android/server/power/stats/MultiStateStats;->setState(IIJ)V

    .line 124
    .end local v1    # "stateStats":Lcom/android/server/power/stats/MultiStateStats;
    add-int/lit8 v0, v0, -0x1

    goto :goto_26

    .line 130
    .end local v0    # "i":I
    :cond_36
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    aget-object v1, v1, p1

    .line 131
    invoke-virtual {v1}, Lcom/android/server/power/stats/MultiStateStats$States;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/power/stats/MultiStateStats$States;->findTrackedStateByName([Lcom/android/server/power/stats/MultiStateStats$States;Ljava/lang/String;)I

    move-result v0

    .line 132
    .local v0, "uidStateId":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_7a

    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/android/server/power/stats/MultiStateStats$States;->isTracked()Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 133
    iget-object v1, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_59
    if-ltz v1, :cond_7a

    .line 134
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    .line 135
    .local v2, "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    iget-object v3, v2, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    if-nez v3, :cond_6a

    .line 136
    invoke-direct {p0, v2, p3, p4}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->createUidStats(Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;J)V

    .line 139
    :cond_6a
    iget-object v3, v2, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->states:[I

    aput p2, v3, v0

    .line 140
    iget-object v3, v2, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v3, :cond_77

    .line 141
    iget-object v3, v2, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v3, v0, p2, p3, p4}, Lcom/android/server/power/stats/MultiStateStats;->setState(IIJ)V

    .line 133
    .end local v2    # "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    :cond_77
    add-int/lit8 v1, v1, -0x1

    goto :goto_59

    .line 145
    .end local v1    # "i":I
    :cond_7a
    return-void
.end method

.method setUidState(IIIJ)V
    .registers 8
    .param p1, "uid"    # I
    .param p2, "stateId"    # I
    .param p3, "state"    # I
    .param p4, "timestampMs"    # J

    .line 149
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStateConfig:[Lcom/android/server/power/stats/MultiStateStats$States;

    aget-object v0, v0, p2

    invoke-virtual {v0}, Lcom/android/server/power/stats/MultiStateStats$States;->isTracked()Z

    move-result v0

    if-nez v0, :cond_b

    .line 150
    return-void

    .line 153
    :cond_b
    invoke-direct {p0, p1}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->getUidStats(I)Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    move-result-object v0

    .line 154
    .local v0, "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    iget-object v1, v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    if-nez v1, :cond_16

    .line 155
    invoke-direct {p0, v0, p4, p5}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->createUidStats(Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;J)V

    .line 158
    :cond_16
    iget-object v1, v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->states:[I

    aput p3, v1, p2

    .line 160
    iget-object v1, v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v1, :cond_23

    .line 161
    iget-object v1, v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v1, p2, p3, p4, p5}, Lcom/android/server/power/stats/MultiStateStats;->setState(IIJ)V

    .line 163
    :cond_23
    return-void
.end method

.method setUidStats(I[I[J)V
    .registers 6
    .param p1, "uid"    # I
    .param p2, "states"    # [I
    .param p3, "values"    # [J

    .line 174
    invoke-direct {p0, p1}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->getUidStats(I)Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    move-result-object v0

    .line 175
    .local v0, "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    iget-object v1, v0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v1, p2, p3}, Lcom/android/server/power/stats/MultiStateStats;->setStats([I[J)V

    .line 176
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    .line 545
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 546
    .local v0, "sw":Ljava/io/StringWriter;
    new-instance v1, Landroid/util/IndentingPrintWriter;

    invoke-direct {v1, v0}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;)V

    .line 547
    .local v1, "ipw":Landroid/util/IndentingPrintWriter;
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 548
    invoke-virtual {p0, v1}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->dumpDevice(Landroid/util/IndentingPrintWriter;)V

    .line 549
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 551
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    new-array v2, v2, [I

    .line 552
    .local v2, "uids":[I
    array-length v3, v2

    add-int/lit8 v3, v3, -0x1

    .local v3, "i":I
    :goto_1e
    if-ltz v3, :cond_2b

    .line 553
    iget-object v4, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    aput v4, v2, v3

    .line 552
    add-int/lit8 v3, v3, -0x1

    goto :goto_1e

    :cond_2b
    nop

    .line 555
    .end local v3    # "i":I
    invoke-static {v2}, Ljava/util/Arrays;->sort([I)V

    .line 556
    array-length v3, v2

    const/4 v4, 0x0

    :goto_31
    if-ge v4, v3, :cond_48

    aget v5, v2, v4

    .line 557
    .local v5, "uid":I
    invoke-static {v5}, Landroid/os/UserHandle;->formatUid(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 558
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 559
    invoke-virtual {p0, v1, v5}, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->dumpUid(Landroid/util/IndentingPrintWriter;I)V

    .line 560
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 556
    .end local v5    # "uid":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_31

    .line 563
    :cond_48
    invoke-virtual {v1}, Landroid/util/IndentingPrintWriter;->flush()V

    .line 565
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method public writeXml(Lcom/android/modules/utils/TypedXmlSerializer;)V
    .registers 9
    .param p1, "serializer"    # Lcom/android/modules/utils/TypedXmlSerializer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 382
    iget-object v0, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    if-nez v0, :cond_5

    .line 383
    return-void

    .line 386
    :cond_5
    const/4 v0, 0x0

    const-string/jumbo v1, "power_component"

    invoke-interface {p1, v0, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 387
    const-string/jumbo v2, "id"

    iget v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->powerComponentId:I

    invoke-interface {p1, v0, v2, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 388
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mPowerStatsDescriptor:Lcom/android/internal/os/PowerStats$Descriptor;

    invoke-virtual {v2, p1}, Lcom/android/internal/os/PowerStats$Descriptor;->writeXml(Lcom/android/modules/utils/TypedXmlSerializer;)V

    .line 390
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v2, :cond_2a

    .line 391
    const-string v2, "device-stats"

    invoke-interface {p1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 392
    iget-object v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mDeviceStats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v3, p1}, Lcom/android/server/power/stats/MultiStateStats;->writeXml(Lcom/android/modules/utils/TypedXmlSerializer;)V

    .line 393
    invoke-interface {p1, v0, v2}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 396
    :cond_2a
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2b
    iget-object v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_56

    .line 397
    const-string/jumbo v3, "state-stats"

    invoke-interface {p1, v0, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 398
    iget-object v4, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    const-string/jumbo v5, "key"

    invoke-interface {p1, v0, v5, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 399
    iget-object v4, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mStateStats:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v4, p1}, Lcom/android/server/power/stats/MultiStateStats;->writeXml(Lcom/android/modules/utils/TypedXmlSerializer;)V

    .line 400
    invoke-interface {p1, v0, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 396
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    :cond_56
    nop

    .line 403
    .end local v2    # "i":I
    iget-object v2, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .restart local v2    # "i":I
    :goto_5f
    if-ltz v2, :cond_8a

    .line 404
    iget-object v3, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 405
    .local v3, "uid":I
    iget-object v4, p0, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats;->mUidStats:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;

    .line 406
    .local v4, "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    iget-object v5, v4, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    if-eqz v5, :cond_87

    .line 407
    const-string/jumbo v5, "uid-stats"

    invoke-interface {p1, v0, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 408
    const-string/jumbo v6, "uid"

    invoke-interface {p1, v0, v6, v3}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeInt(Ljava/lang/String;Ljava/lang/String;I)Lorg/xmlpull/v1/XmlSerializer;

    .line 409
    iget-object v6, v4, Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;->stats:Lcom/android/server/power/stats/MultiStateStats;

    invoke-virtual {v6, p1}, Lcom/android/server/power/stats/MultiStateStats;->writeXml(Lcom/android/modules/utils/TypedXmlSerializer;)V

    .line 410
    invoke-interface {p1, v0, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 403
    .end local v3    # "uid":I
    .end local v4    # "uidStats":Lcom/android/server/power/stats/PowerComponentAggregatedPowerStats$UidStats;
    :cond_87
    add-int/lit8 v2, v2, -0x1

    goto :goto_5f

    :cond_8a
    nop

    .line 414
    .end local v2    # "i":I
    invoke-interface {p1, v0, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 415
    invoke-interface {p1}, Lcom/android/modules/utils/TypedXmlSerializer;->flush()V

    .line 416
    return-void
.end method
