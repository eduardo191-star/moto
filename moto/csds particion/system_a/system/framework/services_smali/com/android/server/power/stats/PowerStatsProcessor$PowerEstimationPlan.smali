.class public Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;
.super Ljava/lang/Object;
.source "PowerStatsProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/power/stats/PowerStatsProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "PowerEstimationPlan"
.end annotation


# instance fields
.field public combinedDeviceStateEstimations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;",
            ">;"
        }
    .end annotation
.end field

.field public deviceStateEstimations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;",
            ">;"
        }
    .end annotation
.end field

.field private final mConfig:Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;

.field public uidStateEstimates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;)V
    .registers 3
    .param p1, "config"    # Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->deviceStateEstimations:Ljava/util/List;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->combinedDeviceStateEstimations:Ljava/util/List;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->uidStateEstimates:Ljava/util/List;

    .line 72
    iput-object p1, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->mConfig:Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;

    .line 73
    invoke-direct {p0}, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->addDeviceStateEstimations()V

    .line 74
    invoke-direct {p0}, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->combineDeviceStateEstimations()V

    .line 75
    invoke-direct {p0}, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->addUidStateEstimations()V

    .line 76
    return-void
.end method

.method private addDeviceStateEstimations()V
    .registers 8

    .line 79
    iget-object v0, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->mConfig:Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;

    invoke-virtual {v0}, Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;->getDeviceStateConfig()[Lcom/android/server/power/stats/MultiStateStats$States;

    move-result-object v0

    .line 80
    .local v0, "config":[Lcom/android/server/power/stats/MultiStateStats$States;
    invoke-static {v0}, Lcom/android/server/power/stats/PowerStatsProcessor;->-$$Nest$smgetAllTrackedStateCombinations([Lcom/android/server/power/stats/MultiStateStats$States;)[[I

    move-result-object v1

    .line 81
    .local v1, "deviceStateCombinations":[[I
    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_1d

    aget-object v4, v1, v3

    .line 82
    .local v4, "deviceStateCombination":[I
    iget-object v5, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->deviceStateEstimations:Ljava/util/List;

    new-instance v6, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;

    invoke-direct {v6, v0, v4}, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;-><init>([Lcom/android/server/power/stats/MultiStateStats$States;[I)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    .end local v4    # "deviceStateCombination":[I
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 85
    :cond_1d
    return-void
.end method

.method private addUidStateEstimations()V
    .registers 13

    .line 138
    iget-object v0, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->mConfig:Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;

    invoke-virtual {v0}, Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;->getDeviceStateConfig()[Lcom/android/server/power/stats/MultiStateStats$States;

    move-result-object v0

    .line 139
    .local v0, "deviceStateConfig":[Lcom/android/server/power/stats/MultiStateStats$States;
    iget-object v1, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->mConfig:Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;

    invoke-virtual {v1}, Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;->getUidStateConfig()[Lcom/android/server/power/stats/MultiStateStats$States;

    move-result-object v1

    .line 140
    .local v1, "uidStateConfig":[Lcom/android/server/power/stats/MultiStateStats$States;
    array-length v2, v1

    new-array v2, v2, [Lcom/android/server/power/stats/MultiStateStats$States;

    .line 142
    .local v2, "uidStatesTrackedForDevice":[Lcom/android/server/power/stats/MultiStateStats$States;
    array-length v3, v1

    new-array v3, v3, [Lcom/android/server/power/stats/MultiStateStats$States;

    .line 145
    .local v3, "uidStatesNotTrackedForDevice":[Lcom/android/server/power/stats/MultiStateStats$States;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_13
    array-length v5, v1

    if-ge v4, v5, :cond_40

    .line 146
    aget-object v5, v1, v4

    invoke-virtual {v5}, Lcom/android/server/power/stats/MultiStateStats$States;->isTracked()Z

    move-result v5

    if-nez v5, :cond_1f

    .line 147
    goto :goto_3d

    .line 150
    :cond_1f
    aget-object v5, v1, v4

    invoke-virtual {v5}, Lcom/android/server/power/stats/MultiStateStats$States;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/android/server/power/stats/MultiStateStats$States;->findTrackedStateByName([Lcom/android/server/power/stats/MultiStateStats$States;Ljava/lang/String;)I

    move-result v5

    .line 151
    .local v5, "index":I
    const/4 v6, -0x1

    if-eq v5, v6, :cond_39

    aget-object v6, v0, v5

    invoke-virtual {v6}, Lcom/android/server/power/stats/MultiStateStats$States;->isTracked()Z

    move-result v6

    if-eqz v6, :cond_39

    .line 152
    aget-object v6, v1, v4

    aput-object v6, v2, v4

    goto :goto_3d

    .line 154
    :cond_39
    aget-object v6, v1, v4

    aput-object v6, v3, v4

    .line 145
    .end local v5    # "index":I
    :goto_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :cond_40
    nop

    .line 159
    .end local v4    # "i":I
    invoke-static {v1}, Lcom/android/server/power/stats/PowerStatsProcessor;->-$$Nest$smgetAllTrackedStateCombinations([Lcom/android/server/power/stats/MultiStateStats$States;)[[I

    move-result-object v4

    .line 160
    .local v4, "uidStateCombinations":[[I
    array-length v5, v4

    const/4 v6, 0x0

    :goto_47
    if-ge v6, v5, :cond_8b

    aget-object v7, v4, v6

    .line 161
    .local v7, "stateValues":[I
    nop

    .line 162
    invoke-virtual {p0, v2, v7}, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->getCombinedDeviceStateEstimate([Lcom/android/server/power/stats/MultiStateStats$States;[I)Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;

    move-result-object v8

    .line 163
    .local v8, "combined":Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;
    if-nez v8, :cond_6d

    .line 165
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Mismatch in UID and combined device states: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    invoke-static {v2, v7}, Lcom/android/server/power/stats/PowerStatsProcessor;->-$$Nest$smconcatLabels([Lcom/android/server/power/stats/MultiStateStats$States;[I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 165
    const-string v10, "PowerStatsProcessor"

    invoke-static {v10, v9}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    goto :goto_88

    .line 169
    :cond_6d
    invoke-virtual {p0, v8}, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->getUidStateEstimate(Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;)Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;

    move-result-object v9

    .line 170
    .local v9, "uidStateEstimate":Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;
    if-nez v9, :cond_7e

    .line 171
    new-instance v10, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;

    invoke-direct {v10, v8, v3}, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;-><init>(Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;[Lcom/android/server/power/stats/MultiStateStats$States;)V

    move-object v9, v10

    .line 172
    iget-object v10, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->uidStateEstimates:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    :cond_7e
    iget-object v10, v9, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;->proportionalEstimates:Ljava/util/List;

    new-instance v11, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateProportionalEstimate;

    invoke-direct {v11, v7}, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateProportionalEstimate;-><init>([I)V

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 160
    .end local v7    # "stateValues":[I
    .end local v8    # "combined":Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;
    .end local v9    # "uidStateEstimate":Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;
    :goto_88
    add-int/lit8 v6, v6, 0x1

    goto :goto_47

    .line 177
    :cond_8b
    return-void
.end method

.method private combineDeviceStateEstimations()V
    .registers 7

    .line 88
    iget-object v0, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->mConfig:Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;

    invoke-virtual {v0}, Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;->getDeviceStateConfig()[Lcom/android/server/power/stats/MultiStateStats$States;

    move-result-object v0

    .line 89
    .local v0, "deviceStateConfig":[Lcom/android/server/power/stats/MultiStateStats$States;
    iget-object v1, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->mConfig:Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;

    invoke-virtual {v1}, Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;->getUidStateConfig()[Lcom/android/server/power/stats/MultiStateStats$States;

    move-result-object v1

    .line 90
    .local v1, "uidStateConfig":[Lcom/android/server/power/stats/MultiStateStats$States;
    array-length v2, v0

    new-array v2, v2, [Lcom/android/server/power/stats/MultiStateStats$States;

    .line 93
    .local v2, "deviceStatesTrackedPerUid":[Lcom/android/server/power/stats/MultiStateStats$States;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_10
    array-length v4, v0

    if-ge v3, v4, :cond_38

    .line 94
    aget-object v4, v0, v3

    invoke-virtual {v4}, Lcom/android/server/power/stats/MultiStateStats$States;->isTracked()Z

    move-result v4

    if-nez v4, :cond_1c

    .line 95
    goto :goto_35

    .line 98
    :cond_1c
    aget-object v4, v0, v3

    invoke-virtual {v4}, Lcom/android/server/power/stats/MultiStateStats$States;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/android/server/power/stats/MultiStateStats$States;->findTrackedStateByName([Lcom/android/server/power/stats/MultiStateStats$States;Ljava/lang/String;)I

    move-result v4

    .line 99
    .local v4, "index":I
    const/4 v5, -0x1

    if-eq v4, v5, :cond_35

    aget-object v5, v1, v4

    invoke-virtual {v5}, Lcom/android/server/power/stats/MultiStateStats$States;->isTracked()Z

    move-result v5

    if-eqz v5, :cond_35

    .line 100
    aget-object v5, v0, v3

    aput-object v5, v2, v3

    .line 93
    .end local v4    # "index":I
    :cond_35
    :goto_35
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_38
    nop

    .line 104
    .end local v3    # "i":I
    array-length v3, v0

    new-array v3, v3, [I

    const/4 v4, 0x0

    invoke-direct {p0, v0, v2, v3, v4}, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->combineDeviceStateEstimationsRecursively([Lcom/android/server/power/stats/MultiStateStats$States;[Lcom/android/server/power/stats/MultiStateStats$States;[II)V

    .line 106
    return-void
.end method

.method private combineDeviceStateEstimationsRecursively([Lcom/android/server/power/stats/MultiStateStats$States;[Lcom/android/server/power/stats/MultiStateStats$States;[II)V
    .registers 8
    .param p1, "deviceStateConfig"    # [Lcom/android/server/power/stats/MultiStateStats$States;
    .param p2, "deviceStatesTrackedPerUid"    # [Lcom/android/server/power/stats/MultiStateStats$States;
    .param p3, "stateValues"    # [I
    .param p4, "state"    # I

    .line 111
    array-length v0, p1

    if-lt p4, v0, :cond_1e

    .line 112
    invoke-virtual {p0, p3}, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->getDeviceStateEstimate([I)Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;

    move-result-object v0

    .line 113
    .local v0, "dse":Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;
    invoke-virtual {p0, p2, p3}, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->getCombinedDeviceStateEstimate([Lcom/android/server/power/stats/MultiStateStats$States;[I)Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;

    move-result-object v1

    .line 115
    .local v1, "cdse":Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;
    if-nez v1, :cond_18

    .line 116
    new-instance v2, Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;

    invoke-direct {v2, p2, p3}, Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;-><init>([Lcom/android/server/power/stats/MultiStateStats$States;[I)V

    move-object v1, v2

    .line 117
    iget-object v2, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->combinedDeviceStateEstimations:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    :cond_18
    iget-object v2, v1, Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;->deviceStateEstimations:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    return-void

    .line 123
    .end local v0    # "dse":Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;
    .end local v1    # "cdse":Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;
    :cond_1e
    aget-object v0, p1, p4

    invoke-virtual {v0}, Lcom/android/server/power/stats/MultiStateStats$States;->isTracked()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 124
    const/4 v0, 0x0

    .line 125
    .local v0, "stateValue":I
    :goto_27
    aget-object v1, p1, p4

    invoke-virtual {v1}, Lcom/android/server/power/stats/MultiStateStats$States;->getLabels()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_3a

    .line 127
    aput v0, p3, p4

    .line 128
    add-int/lit8 v1, p4, 0x1

    invoke-direct {p0, p1, p2, p3, v1}, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->combineDeviceStateEstimationsRecursively([Lcom/android/server/power/stats/MultiStateStats$States;[Lcom/android/server/power/stats/MultiStateStats$States;[II)V

    .line 126
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    .line 125
    :cond_3a
    nop

    .line 126
    .end local v0    # "stateValue":I
    goto :goto_41

    .line 132
    :cond_3c
    add-int/lit8 v0, p4, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->combineDeviceStateEstimationsRecursively([Lcom/android/server/power/stats/MultiStateStats$States;[Lcom/android/server/power/stats/MultiStateStats$States;[II)V

    .line 135
    :goto_41
    return-void
.end method


# virtual methods
.method public getCombinedDeviceStateEstimate([Lcom/android/server/power/stats/MultiStateStats$States;[I)Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;
    .registers 7
    .param p1, "deviceStates"    # [Lcom/android/server/power/stats/MultiStateStats$States;
    .param p2, "stateValues"    # [I

    .line 238
    invoke-static {p1, p2}, Lcom/android/server/power/stats/PowerStatsProcessor;->-$$Nest$smconcatLabels([Lcom/android/server/power/stats/MultiStateStats$States;[I)Ljava/lang/String;

    move-result-object v0

    .line 239
    .local v0, "label":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    iget-object v2, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->combinedDeviceStateEstimations:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 240
    iget-object v2, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->combinedDeviceStateEstimations:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;

    .line 241
    .local v2, "cdse":Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;
    iget-object v3, v2, Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;->id:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 242
    return-object v2

    .line 241
    :cond_1e
    nop

    .line 239
    .end local v2    # "cdse":Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_22
    nop

    .line 245
    .end local v1    # "i":I
    const/4 v1, 0x0

    return-object v1
.end method

.method public getDeviceStateEstimate([I)Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;
    .registers 6
    .param p1, "stateValues"    # [I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 225
    iget-object v0, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->mConfig:Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;

    invoke-virtual {v0}, Lcom/android/server/power/stats/AggregatedPowerStatsConfig$PowerComponent;->getDeviceStateConfig()[Lcom/android/server/power/stats/MultiStateStats$States;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/server/power/stats/PowerStatsProcessor;->-$$Nest$smconcatLabels([Lcom/android/server/power/stats/MultiStateStats$States;[I)Ljava/lang/String;

    move-result-object v0

    .line 226
    .local v0, "label":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b
    iget-object v2, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->deviceStateEstimations:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 227
    iget-object v2, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->deviceStateEstimations:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;

    .line 228
    .local v2, "deviceStateEstimation":Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;
    iget-object v3, v2, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;->id:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 229
    return-object v2

    .line 228
    :cond_24
    nop

    .line 226
    .end local v2    # "deviceStateEstimation":Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_28
    nop

    .line 232
    .end local v1    # "i":I
    const/4 v1, 0x0

    return-object v1
.end method

.method public getUidStateEstimate(Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;)Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;
    .registers 5
    .param p1, "combined"    # Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;

    .line 249
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->uidStateEstimates:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1a

    .line 250
    iget-object v1, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->uidStateEstimates:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;

    .line 251
    .local v1, "uidStateEstimate":Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;
    iget-object v2, v1, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;->combinedDeviceStateEstimate:Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;

    if-ne v2, p1, :cond_16

    .line 252
    return-object v1

    .line 251
    :cond_16
    nop

    .line 249
    .end local v1    # "uidStateEstimate":Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1a
    nop

    .line 255
    .end local v0    # "i":I
    const/4 v0, 0x0

    return-object v0
.end method

.method public resetIntermediates()V
    .registers 7

    .line 259
    iget-object v0, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->deviceStateEstimations:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    const/4 v1, 0x0

    if-ltz v0, :cond_18

    .line 260
    iget-object v2, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->deviceStateEstimations:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;

    iput-object v1, v2, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;->intermediates:Ljava/lang/Object;

    .line 259
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_18
    nop

    .line 262
    .end local v0    # "i":I
    iget-object v0, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->deviceStateEstimations:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .restart local v0    # "i":I
    :goto_21
    if-ltz v0, :cond_30

    .line 263
    iget-object v2, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->deviceStateEstimations:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;

    iput-object v1, v2, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;->intermediates:Ljava/lang/Object;

    .line 262
    add-int/lit8 v0, v0, -0x1

    goto :goto_21

    :cond_30
    nop

    .line 265
    .end local v0    # "i":I
    iget-object v0, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->uidStateEstimates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .restart local v0    # "i":I
    :goto_39
    if-ltz v0, :cond_5c

    .line 266
    iget-object v2, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->uidStateEstimates:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;

    .line 267
    .local v2, "uidStateEstimate":Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;
    iget-object v3, v2, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;->proportionalEstimates:Ljava/util/List;

    .line 269
    .local v3, "proportionalEstimates":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/power/stats/PowerStatsProcessor$UidStateProportionalEstimate;>;"
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    .local v4, "j":I
    :goto_4b
    if-ltz v4, :cond_58

    .line 270
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateProportionalEstimate;

    iput-object v1, v5, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateProportionalEstimate;->intermediates:Ljava/lang/Object;

    .line 269
    add-int/lit8 v4, v4, -0x1

    goto :goto_4b

    :cond_58
    nop

    .line 265
    .end local v2    # "uidStateEstimate":Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;
    .end local v3    # "proportionalEstimates":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/power/stats/PowerStatsProcessor$UidStateProportionalEstimate;>;"
    .end local v4    # "j":I
    add-int/lit8 v0, v0, -0x1

    goto :goto_39

    :cond_5c
    nop

    .line 273
    .end local v0    # "i":I
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 11

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 182
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "Step 1. Compute device-wide power estimates for state combinations:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    iget-object v1, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->deviceStateEstimations:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "\n"

    const-string v4, "    "

    if-eqz v2, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;

    .line 184
    .local v2, "deviceStateEstimation":Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;->id:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    .end local v2    # "deviceStateEstimation":Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;
    goto :goto_10

    .line 186
    :cond_2c
    const-string v1, "Step 2. Combine device-wide estimates that are untracked per UID:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    const/4 v1, 0x0

    .line 188
    .local v1, "any":Z
    iget-object v2, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->combinedDeviceStateEstimations:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_38
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_81

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;

    .line 189
    .local v5, "cdse":Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;
    iget-object v6, v5, Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;->deviceStateEstimations:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x1

    if-gt v6, v7, :cond_4e

    .line 190
    goto :goto_38

    .line 192
    :cond_4e
    const/4 v1, 0x1

    .line 193
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v5, Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;->id:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_5d
    iget-object v7, v5, Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;->deviceStateEstimations:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_7c

    .line 195
    if-eqz v6, :cond_6c

    .line 196
    const-string v7, " + "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    :cond_6c
    iget-object v7, v5, Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;->deviceStateEstimations:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;

    iget-object v7, v7, Lcom/android/server/power/stats/PowerStatsProcessor$DeviceStateEstimation;->id:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    add-int/lit8 v6, v6, 0x1

    goto :goto_5d

    :cond_7c
    nop

    .line 200
    .end local v6    # "i":I
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    .end local v5    # "cdse":Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;
    goto :goto_38

    .line 202
    :cond_81
    if-nez v1, :cond_88

    .line 203
    const-string v2, "    N/A\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    :cond_88
    const-string v2, "Step 3. Proportionally distribute power estimates to UIDs:\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    iget-object v2, p0, Lcom/android/server/power/stats/PowerStatsProcessor$PowerEstimationPlan;->uidStateEstimates:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_93
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;

    .line 207
    .local v5, "uidStateEstimate":Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v5, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;->combinedDeviceStateEstimate:Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;

    iget-object v6, v6, Lcom/android/server/power/stats/PowerStatsProcessor$CombinedDeviceStateEstimate;->id:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    const-string v6, "\n        among: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    const/4 v6, 0x0

    .restart local v6    # "i":I
    :goto_af
    iget-object v7, v5, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;->proportionalEstimates:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_d4

    .line 210
    iget-object v7, v5, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;->proportionalEstimates:Ljava/util/List;

    .line 211
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateProportionalEstimate;

    .line 212
    .local v7, "uspe":Lcom/android/server/power/stats/PowerStatsProcessor$UidStateProportionalEstimate;
    if-eqz v6, :cond_c6

    .line 213
    const-string v8, ", "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    :cond_c6
    iget-object v8, v5, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;->states:[Lcom/android/server/power/stats/MultiStateStats$States;

    iget-object v9, v7, Lcom/android/server/power/stats/PowerStatsProcessor$UidStateProportionalEstimate;->stateValues:[I

    invoke-static {v8, v9}, Lcom/android/server/power/stats/PowerStatsProcessor;->-$$Nest$smconcatLabels([Lcom/android/server/power/stats/MultiStateStats$States;[I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    .end local v7    # "uspe":Lcom/android/server/power/stats/PowerStatsProcessor$UidStateProportionalEstimate;
    add-int/lit8 v6, v6, 0x1

    goto :goto_af

    :cond_d4
    nop

    .line 217
    .end local v6    # "i":I
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    .end local v5    # "uidStateEstimate":Lcom/android/server/power/stats/PowerStatsProcessor$UidStateEstimate;
    goto :goto_93

    .line 219
    :cond_d9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method
