.class public final Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;
.super Ljava/lang/Object;
.source "AggregationTypeIdMapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;
    }
.end annotation


# static fields
.field private static volatile blacklist sAggregationTypeIdMapper:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;


# instance fields
.field private final blacklist mDataAggregationTypeIdMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mIdDataAggregationTypeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final blacklist mIdToParcelDataReader:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor blacklist <init>()V
    .registers 19

    .line 147
    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 148
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    .line 149
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdDataAggregationTypeMap:Ljava/util/Map;

    .line 150
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mDataAggregationTypeIdMap:Ljava/util/Map;

    .line 152
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xc

    new-array v3, v2, [Landroid/health/connect/datatypes/AggregationType;

    sget-object v4, Landroid/health/connect/datatypes/HeartRateRecord;->BPM_MAX:Landroid/health/connect/datatypes/AggregationType;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Landroid/health/connect/datatypes/HeartRateRecord;->BPM_MIN:Landroid/health/connect/datatypes/AggregationType;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    sget-object v4, Landroid/health/connect/datatypes/StepsRecord;->STEPS_COUNT_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    sget-object v4, Landroid/health/connect/datatypes/HeartRateRecord;->BPM_AVG:Landroid/health/connect/datatypes/AggregationType;

    const/4 v8, 0x3

    aput-object v4, v3, v8

    sget-object v4, Landroid/health/connect/datatypes/RestingHeartRateRecord;->BPM_MAX:Landroid/health/connect/datatypes/AggregationType;

    const/4 v9, 0x4

    aput-object v4, v3, v9

    sget-object v4, Landroid/health/connect/datatypes/RestingHeartRateRecord;->BPM_MIN:Landroid/health/connect/datatypes/AggregationType;

    const/4 v10, 0x5

    aput-object v4, v3, v10

    sget-object v4, Landroid/health/connect/datatypes/RestingHeartRateRecord;->BPM_AVG:Landroid/health/connect/datatypes/AggregationType;

    const/4 v11, 0x6

    aput-object v4, v3, v11

    sget-object v4, Landroid/health/connect/datatypes/WheelchairPushesRecord;->WHEEL_CHAIR_PUSHES_COUNT_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    const/4 v12, 0x7

    aput-object v4, v3, v12

    sget-object v4, Landroid/health/connect/datatypes/HeartRateRecord;->HEART_MEASUREMENTS_COUNT:Landroid/health/connect/datatypes/AggregationType;

    const/16 v13, 0x8

    aput-object v4, v3, v13

    sget-object v4, Landroid/health/connect/datatypes/SleepSessionRecord;->SLEEP_DURATION_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    const/16 v14, 0x9

    aput-object v4, v3, v14

    sget-object v4, Landroid/health/connect/datatypes/ExerciseSessionRecord;->EXERCISE_DURATION_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    const/16 v15, 0xa

    aput-object v4, v3, v15

    sget-object v4, Landroid/health/connect/datatypes/MindfulnessSessionRecord;->MINDFULNESS_DURATION_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    const/16 v16, 0xb

    aput-object v4, v3, v16

    .line 154
    invoke-static {v3}, Ljava/util/List;->of([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 167
    .local v1, "longAggregations":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 170
    .local v3, "durationAggregations":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-static {}, Lcom/android/healthfitness/flags/Flags;->activityIntensity()Z

    move-result v4

    if-eqz v4, :cond_8c

    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isActivityIntensityEnabled()Z

    move-result v4

    if-eqz v4, :cond_8c

    .line 171
    sget-object v4, Landroid/health/connect/datatypes/ActivityIntensityRecord;->MODERATE_DURATION_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    sget-object v4, Landroid/health/connect/datatypes/ActivityIntensityRecord;->VIGOROUS_DURATION_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    sget-object v4, Landroid/health/connect/datatypes/ActivityIntensityRecord;->DURATION_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    sget-object v4, Landroid/health/connect/datatypes/ActivityIntensityRecord;->INTENSITY_MINUTES_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    :cond_8c
    invoke-direct {v0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->addLongIdsToAggregateResultMap(Ljava/util/List;)V

    .line 178
    new-array v4, v12, [Landroid/health/connect/datatypes/AggregationType;

    sget-object v17, Landroid/health/connect/datatypes/FloorsClimbedRecord;->FLOORS_CLIMBED_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v5

    sget-object v17, Landroid/health/connect/datatypes/CyclingPedalingCadenceRecord;->RPM_AVG:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v6

    sget-object v17, Landroid/health/connect/datatypes/CyclingPedalingCadenceRecord;->RPM_MAX:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v7

    sget-object v17, Landroid/health/connect/datatypes/CyclingPedalingCadenceRecord;->RPM_MIN:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v8

    sget-object v17, Landroid/health/connect/datatypes/StepsCadenceRecord;->STEPS_CADENCE_RATE_MAX:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v9

    sget-object v17, Landroid/health/connect/datatypes/StepsCadenceRecord;->STEPS_CADENCE_RATE_AVG:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v10

    sget-object v17, Landroid/health/connect/datatypes/StepsCadenceRecord;->STEPS_CADENCE_RATE_MIN:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v11

    .line 179
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 178
    invoke-direct {v0, v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->addDoubleIdsToAggregateResultMap(Ljava/util/List;)V

    .line 187
    new-array v4, v8, [Landroid/health/connect/datatypes/AggregationType;

    sget-object v17, Landroid/health/connect/datatypes/PowerRecord;->POWER_MIN:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v5

    sget-object v17, Landroid/health/connect/datatypes/PowerRecord;->POWER_MAX:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v6

    sget-object v17, Landroid/health/connect/datatypes/PowerRecord;->POWER_AVG:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v7

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->addPowerIdsToAggregateResultMap(Ljava/util/List;)V

    .line 188
    new-array v4, v8, [Landroid/health/connect/datatypes/AggregationType;

    sget-object v17, Landroid/health/connect/datatypes/SkinTemperatureRecord;->SKIN_TEMPERATURE_DELTA_AVG:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v5

    sget-object v17, Landroid/health/connect/datatypes/SkinTemperatureRecord;->SKIN_TEMPERATURE_DELTA_MIN:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v6

    sget-object v17, Landroid/health/connect/datatypes/SkinTemperatureRecord;->SKIN_TEMPERATURE_DELTA_MAX:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v7

    .line 189
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 188
    invoke-direct {v0, v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->addTemperatureDeltaIdsToAggregateResultMap(Ljava/util/List;)V

    .line 193
    new-array v4, v10, [Landroid/health/connect/datatypes/AggregationType;

    sget-object v17, Landroid/health/connect/datatypes/ActiveCaloriesBurnedRecord;->ACTIVE_CALORIES_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v5

    sget-object v17, Landroid/health/connect/datatypes/BasalMetabolicRateRecord;->BASAL_CALORIES_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v6

    sget-object v17, Landroid/health/connect/datatypes/NutritionRecord;->ENERGY_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v7

    sget-object v17, Landroid/health/connect/datatypes/NutritionRecord;->ENERGY_FROM_FAT_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v8

    sget-object v17, Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord;->ENERGY_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v9

    .line 194
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 193
    invoke-direct {v0, v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->addEnergyIdsToAggregateResultMap(Ljava/util/List;)V

    .line 200
    new-array v4, v6, [Landroid/health/connect/datatypes/AggregationType;

    sget-object v17, Landroid/health/connect/datatypes/HydrationRecord;->VOLUME_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v5

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->addVolumeIdsToAggregateResultMap(Ljava/util/List;)V

    .line 201
    new-array v4, v10, [Landroid/health/connect/datatypes/AggregationType;

    sget-object v17, Landroid/health/connect/datatypes/DistanceRecord;->DISTANCE_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v5

    sget-object v17, Landroid/health/connect/datatypes/ElevationGainedRecord;->ELEVATION_GAINED_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v6

    sget-object v17, Landroid/health/connect/datatypes/HeightRecord;->HEIGHT_AVG:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v7

    sget-object v17, Landroid/health/connect/datatypes/HeightRecord;->HEIGHT_MAX:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v8

    sget-object v17, Landroid/health/connect/datatypes/HeightRecord;->HEIGHT_MIN:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v9

    .line 202
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 201
    invoke-direct {v0, v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->addLengthIdsToAggregateResultMap(Ljava/util/List;)V

    .line 208
    const/16 v4, 0x2b

    new-array v4, v4, [Landroid/health/connect/datatypes/AggregationType;

    sget-object v17, Landroid/health/connect/datatypes/NutritionRecord;->BIOTIN_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v5

    sget-object v17, Landroid/health/connect/datatypes/NutritionRecord;->CAFFEINE_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v6

    sget-object v17, Landroid/health/connect/datatypes/NutritionRecord;->CALCIUM_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v7

    sget-object v17, Landroid/health/connect/datatypes/NutritionRecord;->CHLORIDE_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v8

    sget-object v17, Landroid/health/connect/datatypes/NutritionRecord;->CHOLESTEROL_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v9

    sget-object v17, Landroid/health/connect/datatypes/NutritionRecord;->CHROMIUM_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v10

    sget-object v17, Landroid/health/connect/datatypes/NutritionRecord;->COPPER_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v11

    sget-object v17, Landroid/health/connect/datatypes/NutritionRecord;->DIETARY_FIBER_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v17, v4, v12

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->FOLATE_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v13

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->FOLIC_ACID_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v14

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->IODINE_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v15

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->IRON_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v16

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->MAGNESIUM_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0xd

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->MANGANESE_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0xe

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->MOLYBDENUM_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0xf

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->MONOUNSATURATED_FAT_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x10

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->NIACIN_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x11

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->PANTOTHENIC_ACID_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x12

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->PHOSPHORUS_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x13

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->POLYUNSATURATED_FAT_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x14

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->POTASSIUM_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x15

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->PROTEIN_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x16

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->RIBOFLAVIN_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x17

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->SATURATED_FAT_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x18

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->SELENIUM_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x19

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->SODIUM_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x1a

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->SUGAR_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x1b

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->THIAMIN_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x1c

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->TOTAL_CARBOHYDRATE_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x1d

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->TOTAL_FAT_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x1e

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->UNSATURATED_FAT_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x1f

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->VITAMIN_A_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x20

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->VITAMIN_B12_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x21

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->VITAMIN_B6_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x22

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->VITAMIN_C_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x23

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->VITAMIN_D_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x24

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->VITAMIN_E_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x25

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->VITAMIN_K_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x26

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->ZINC_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x27

    sget-object v12, Landroid/health/connect/datatypes/WeightRecord;->WEIGHT_AVG:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x28

    sget-object v12, Landroid/health/connect/datatypes/WeightRecord;->WEIGHT_MAX:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x29

    sget-object v12, Landroid/health/connect/datatypes/WeightRecord;->WEIGHT_MIN:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    const/16 v2, 0x2a

    sget-object v12, Landroid/health/connect/datatypes/NutritionRecord;->TRANS_FAT_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    aput-object v12, v4, v2

    .line 209
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 208
    invoke-direct {v0, v2}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->addMassIdsToAggregateResultMap(Ljava/util/List;)V

    .line 253
    new-array v2, v8, [Landroid/health/connect/datatypes/AggregationType;

    sget-object v4, Landroid/health/connect/datatypes/SpeedRecord;->SPEED_MAX:Landroid/health/connect/datatypes/AggregationType;

    aput-object v4, v2, v5

    sget-object v4, Landroid/health/connect/datatypes/SpeedRecord;->SPEED_AVG:Landroid/health/connect/datatypes/AggregationType;

    aput-object v4, v2, v6

    sget-object v4, Landroid/health/connect/datatypes/SpeedRecord;->SPEED_MIN:Landroid/health/connect/datatypes/AggregationType;

    aput-object v4, v2, v7

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->addVelocityIdsToAggregateResultMap(Ljava/util/List;)V

    .line 254
    new-array v2, v11, [Landroid/health/connect/datatypes/AggregationType;

    sget-object v4, Landroid/health/connect/datatypes/BloodPressureRecord;->DIASTOLIC_AVG:Landroid/health/connect/datatypes/AggregationType;

    aput-object v4, v2, v5

    sget-object v4, Landroid/health/connect/datatypes/BloodPressureRecord;->DIASTOLIC_MAX:Landroid/health/connect/datatypes/AggregationType;

    aput-object v4, v2, v6

    sget-object v4, Landroid/health/connect/datatypes/BloodPressureRecord;->DIASTOLIC_MIN:Landroid/health/connect/datatypes/AggregationType;

    aput-object v4, v2, v7

    sget-object v4, Landroid/health/connect/datatypes/BloodPressureRecord;->SYSTOLIC_AVG:Landroid/health/connect/datatypes/AggregationType;

    aput-object v4, v2, v8

    sget-object v4, Landroid/health/connect/datatypes/BloodPressureRecord;->SYSTOLIC_MAX:Landroid/health/connect/datatypes/AggregationType;

    aput-object v4, v2, v9

    sget-object v4, Landroid/health/connect/datatypes/BloodPressureRecord;->SYSTOLIC_MIN:Landroid/health/connect/datatypes/AggregationType;

    aput-object v4, v2, v10

    .line 255
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 254
    invoke-direct {v0, v2}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->addPressureIdsToAggregateResultMap(Ljava/util/List;)V

    .line 262
    invoke-direct {v0, v3}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->addDurationIdsToAggregateResultMap(Ljava/util/List;)V

    .line 263
    return-void
.end method

.method private blacklist addDoubleIdsToAggregateResultMap(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;)V"
        }
    .end annotation

    .line 306
    .local p1, "aggregationTypeList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/AggregationType;

    .line 307
    .local v1, "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda9;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda9;-><init>()V

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    invoke-direct {p0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V

    .line 309
    .end local v1    # "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    goto :goto_4

    .line 310
    :cond_26
    return-void
.end method

.method private blacklist addDurationIdsToAggregateResultMap(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;)V"
        }
    .end annotation

    .line 394
    .local p1, "aggregationTypeList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/AggregationType;

    .line 395
    .local v1, "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    .line 396
    invoke-virtual {v1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda5;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda5;-><init>()V

    .line 395
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 398
    invoke-direct {p0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V

    .line 399
    .end local v1    # "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    goto :goto_4

    .line 400
    :cond_26
    return-void
.end method

.method private blacklist addEnergyIdsToAggregateResultMap(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;)V"
        }
    .end annotation

    .line 314
    .local p1, "aggregationTypeList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/AggregationType;

    .line 315
    .local v1, "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    .line 316
    invoke-virtual {v1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda4;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda4;-><init>()V

    .line 315
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    invoke-direct {p0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V

    .line 319
    .end local v1    # "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    goto :goto_4

    .line 320
    :cond_26
    return-void
.end method

.method private blacklist addLengthIdsToAggregateResultMap(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;)V"
        }
    .end annotation

    .line 354
    .local p1, "aggregationTypeList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/AggregationType;

    .line 355
    .local v1, "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    .line 356
    invoke-virtual {v1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda2;-><init>()V

    .line 355
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 358
    invoke-direct {p0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V

    .line 359
    .end local v1    # "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    goto :goto_4

    .line 360
    :cond_26
    return-void
.end method

.method private blacklist addLongIdsToAggregateResultMap(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;)V"
        }
    .end annotation

    .line 298
    .local p1, "aggregationTypeList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/AggregationType;

    .line 299
    .local v1, "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    invoke-direct {p0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V

    .line 301
    .end local v1    # "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    goto :goto_4

    .line 302
    :cond_26
    return-void
.end method

.method private blacklist addMassIdsToAggregateResultMap(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;)V"
        }
    .end annotation

    .line 374
    .local p1, "aggregationTypeList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/AggregationType;

    .line 375
    .local v1, "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    .line 376
    invoke-virtual {v1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda1;-><init>()V

    .line 375
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    invoke-direct {p0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V

    .line 379
    .end local v1    # "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    goto :goto_4

    .line 380
    :cond_26
    return-void
.end method

.method private blacklist addPowerIdsToAggregateResultMap(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;)V"
        }
    .end annotation

    .line 324
    .local p1, "aggregationTypeList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/AggregationType;

    .line 325
    .local v1, "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    .line 326
    invoke-virtual {v1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda10;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda10;-><init>()V

    .line 325
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    invoke-direct {p0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V

    .line 329
    .end local v1    # "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    goto :goto_4

    .line 330
    :cond_26
    return-void
.end method

.method private blacklist addPressureIdsToAggregateResultMap(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;)V"
        }
    .end annotation

    .line 344
    .local p1, "aggregationTypeList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/AggregationType;

    .line 345
    .local v1, "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    .line 346
    invoke-virtual {v1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda8;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda8;-><init>()V

    .line 345
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    invoke-direct {p0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V

    .line 349
    .end local v1    # "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    goto :goto_4

    .line 350
    :cond_26
    return-void
.end method

.method private blacklist addTemperatureDeltaIdsToAggregateResultMap(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;)V"
        }
    .end annotation

    .line 334
    .local p1, "aggregationTypeList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/AggregationType;

    .line 335
    .local v1, "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    .line 336
    invoke-virtual {v1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda7;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda7;-><init>()V

    .line 335
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    invoke-direct {p0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V

    .line 339
    .end local v1    # "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    goto :goto_4

    .line 340
    :cond_26
    return-void
.end method

.method private blacklist addVelocityIdsToAggregateResultMap(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;)V"
        }
    .end annotation

    .line 384
    .local p1, "aggregationTypeList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/AggregationType;

    .line 385
    .local v1, "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    .line 386
    invoke-virtual {v1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda3;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda3;-><init>()V

    .line 385
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    invoke-direct {p0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V

    .line 389
    .end local v1    # "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    goto :goto_4

    .line 390
    :cond_26
    return-void
.end method

.method private blacklist addVolumeIdsToAggregateResultMap(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;>;)V"
        }
    .end annotation

    .line 364
    .local p1, "aggregationTypeList":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/AggregationType<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/AggregationType;

    .line 365
    .local v1, "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v2, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    .line 366
    invoke-virtual {v1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda6;

    invoke-direct {v4}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$$ExternalSyntheticLambda6;-><init>()V

    .line 365
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    invoke-direct {p0, v1}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V

    .line 369
    .end local v1    # "type":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    goto :goto_4

    .line 370
    :cond_26
    return-void
.end method

.method public static declared-synchronized blacklist getInstance()Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;
    .registers 3

    const-class v0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    monitor-enter v0

    .line 267
    :try_start_3
    sget-object v1, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->sAggregationTypeIdMapper:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    .line 268
    .local v1, "instance":Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;
    if-nez v1, :cond_f

    .line 269
    new-instance v2, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    invoke-direct {v2}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;-><init>()V

    move-object v1, v2

    .line 270
    sput-object v1, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->sAggregationTypeIdMapper:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_11

    .line 273
    :cond_f
    monitor-exit v0

    return-object v1

    .line 266
    .end local v1    # "instance":Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;
    :catchall_11
    move-exception v1

    :try_start_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

    throw v1
.end method

.method static synthetic blacklist lambda$addDurationIdsToAggregateResultMap$8(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3
    .param p0, "parcel"    # Landroid/os/Parcel;

    .line 397
    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$addEnergyIdsToAggregateResultMap$0(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3
    .param p0, "parcel"    # Landroid/os/Parcel;

    .line 317
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Energy;->fromCalories(D)Landroid/health/connect/datatypes/units/Energy;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$addLengthIdsToAggregateResultMap$4(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3
    .param p0, "parcel"    # Landroid/os/Parcel;

    .line 357
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Length;->fromMeters(D)Landroid/health/connect/datatypes/units/Length;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$addMassIdsToAggregateResultMap$6(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3
    .param p0, "parcel"    # Landroid/os/Parcel;

    .line 377
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Mass;->fromGrams(D)Landroid/health/connect/datatypes/units/Mass;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$addPowerIdsToAggregateResultMap$1(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3
    .param p0, "parcel"    # Landroid/os/Parcel;

    .line 327
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Power;->fromWatts(D)Landroid/health/connect/datatypes/units/Power;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$addPressureIdsToAggregateResultMap$3(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3
    .param p0, "parcel"    # Landroid/os/Parcel;

    .line 347
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Pressure;->fromMillimetersOfMercury(D)Landroid/health/connect/datatypes/units/Pressure;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$addTemperatureDeltaIdsToAggregateResultMap$2(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3
    .param p0, "parcel"    # Landroid/os/Parcel;

    .line 337
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/TemperatureDelta;->fromCelsius(D)Landroid/health/connect/datatypes/units/TemperatureDelta;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$addVelocityIdsToAggregateResultMap$7(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3
    .param p0, "parcel"    # Landroid/os/Parcel;

    .line 387
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Velocity;->fromMetersPerSecond(D)Landroid/health/connect/datatypes/units/Velocity;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$addVolumeIdsToAggregateResultMap$5(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3
    .param p0, "parcel"    # Landroid/os/Parcel;

    .line 367
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/health/connect/datatypes/units/Volume;->fromLiters(D)Landroid/health/connect/datatypes/units/Volume;

    move-result-object v0

    return-object v0
.end method

.method private blacklist populateIdDataAggregationType(Landroid/health/connect/datatypes/AggregationType;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;)V"
        }
    .end annotation

    .line 403
    .local p1, "aggregationType":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdDataAggregationTypeMap:Ljava/util/Map;

    .line 404
    invoke-virtual {p1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 403
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 405
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mDataAggregationTypeIdMap:Ljava/util/Map;

    .line 406
    invoke-virtual {p1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 405
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    return-void
.end method


# virtual methods
.method public blacklist getAggregationTypeFor(I)Landroid/health/connect/datatypes/AggregationType;
    .registers 5
    .param p1, "id"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;"
        }
    .end annotation

    .line 285
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdDataAggregationTypeMap:Ljava/util/Map;

    .line 286
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/datatypes/AggregationType;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No aggregation type for id "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 285
    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/datatypes/AggregationType;

    return-object v0
.end method

.method public blacklist getIdFor(Landroid/health/connect/datatypes/AggregationType;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/datatypes/AggregationType<",
            "*>;)I"
        }
    .end annotation

    .line 291
    .local p1, "aggregationType":Landroid/health/connect/datatypes/AggregationType;, "Landroid/health/connect/datatypes/AggregationType<*>;"
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mDataAggregationTypeIdMap:Ljava/util/Map;

    .line 292
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No aggregation type id for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 291
    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public blacklist getParcelDataReaderFor(I)Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;
    .registers 5
    .param p1, "id"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader<",
            "*>;"
        }
    .end annotation

    .line 279
    iget-object v0, p0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->mIdToParcelDataReader:Ljava/util/Map;

    .line 280
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No parcel data reader for aggregation type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 279
    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper$ParcelDataReader;

    return-object v0
.end method
