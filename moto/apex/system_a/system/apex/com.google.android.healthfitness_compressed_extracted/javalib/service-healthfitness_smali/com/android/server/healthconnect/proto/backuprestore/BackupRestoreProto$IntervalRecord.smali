.class public final Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final ACTIVE_CALORIES_BURNED_FIELD_NUMBER:I = 0x65

.field public static final ACTIVITY_INTENSITY_FIELD_NUMBER:I = 0x66

.field public static final ALCOHOL_CONSUMPTION_FIELD_NUMBER:I = 0x7b

.field public static final CYCLING_PEDALING_CADENCE_FIELD_NUMBER:I = 0x67

.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

.field public static final DISTANCE_FIELD_NUMBER:I = 0x68

.field public static final ELEVATION_GAINED_FIELD_NUMBER:I = 0x69

.field public static final END_TIME_FIELD_NUMBER:I = 0x3

.field public static final END_ZONE_OFFSET_FIELD_NUMBER:I = 0x4

.field public static final EXERCISE_SESSION_FIELD_NUMBER:I = 0x6a

.field public static final FLOORS_CLIMBED_FIELD_NUMBER:I = 0x6b

.field public static final HEART_RATE_FIELD_NUMBER:I = 0x6c

.field public static final HYDRATION_FIELD_NUMBER:I = 0x6d

.field public static final MENSTRUAL_CYCLE_PHASE_FIELD_NUMBER:I = 0x7c

.field public static final MENSTRUATION_PERIOD_FIELD_NUMBER:I = 0x6e

.field public static final MINDFULNESS_SESSION_FIELD_NUMBER:I = 0x6f

.field public static final NICOTINE_INTAKE_FIELD_NUMBER:I = 0x79

.field public static final NUTRITION_FIELD_NUMBER:I = 0x70

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PLANNED_EXERCISE_SESSION_FIELD_NUMBER:I = 0x71

.field public static final POWER_FIELD_NUMBER:I = 0x72

.field public static final SKIN_TEMPERATURE_FIELD_NUMBER:I = 0x73

.field public static final SLEEP_SESSION_FIELD_NUMBER:I = 0x74

.field public static final SPEED_FIELD_NUMBER:I = 0x75

.field public static final START_TIME_FIELD_NUMBER:I = 0x1

.field public static final START_ZONE_OFFSET_FIELD_NUMBER:I = 0x2

.field public static final STEPS_CADENCE_FIELD_NUMBER:I = 0x76

.field public static final STEPS_FIELD_NUMBER:I = 0x64

.field public static final SYMPTOMS_FIELD_NUMBER:I = 0x7a

.field public static final TOTAL_CALORIES_BURNED_FIELD_NUMBER:I = 0x77

.field public static final WHEELCHAIR_PUSHES_FIELD_NUMBER:I = 0x78


# instance fields
.field private dataCase_:I

.field private data_:Ljava/lang/Object;

.field private endTime_:J

.field private endZoneOffset_:I

.field private startTime_:J

.field private startZoneOffset_:I


# direct methods
.method public static -$$Nest$msetActiveCaloriesBurned(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x65

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetActivityIntensity(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x66

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetAlcoholConsumption(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x7b

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetCyclingPedalingCadence(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x67

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetDistance(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x68

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetElevationGained(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x69

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetEndTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;J)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->endTime_:J

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetEndZoneOffset(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->endZoneOffset_:I

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetExerciseSession(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x6a

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetFloorsClimbed(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x6b

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetHeartRate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x6c

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetHydration(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x6d

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetMenstrualCyclePhase(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x7c

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetMenstruationPeriod(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationPeriod;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    const/16 p1, 0x6e

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 12
    .line 13
    return-void
.end method

.method public static -$$Nest$msetMindfulnessSession(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x6f

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetNicotineIntake(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x79

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetNutrition(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x70

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetPlannedExerciseSession(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x71

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetPower(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x72

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetSkinTemperature(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x73

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetSleepSession(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x74

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetSpeed(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x75

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetStartTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;J)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->startTime_:J

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetStartZoneOffset(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->startZoneOffset_:I

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetSteps(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x64

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetStepsCadence(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x76

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetSymptoms(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x7a

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetTotalCaloriesBurned(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x77

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetWheelchairPushes(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x78

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 6
    .line 7
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 35

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_8d

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    if-eq v0, v1, :cond_42

    .line 9
    .line 10
    const/4 v1, 0x3

    .line 11
    if-eq v0, v1, :cond_3c

    .line 12
    .line 13
    const/4 v1, 0x4

    .line 14
    if-eq v0, v1, :cond_34

    .line 15
    .line 16
    const/4 v1, 0x5

    .line 17
    if-eq v0, v1, :cond_31

    .line 18
    .line 19
    const/4 v1, 0x6

    .line 20
    if-ne v0, v1, :cond_2f

    .line 21
    .line 22
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_2e

    .line 25
    .line 26
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 30
    .line 31
    if-nez v0, :cond_2a

    .line 32
    .line 33
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 36
    .line 37
    .line 38
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 39
    .line 40
    goto :goto_2a

    .line 41
    :catchall_28
    move-exception v0

    .line 42
    goto :goto_2c

    .line 43
    :cond_2a
    :goto_2a
    monitor-exit v1

    .line 44
    return-object v0

    .line 45
    :goto_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_1c .. :try_end_2d} :catchall_28

    .line 46
    throw v0

    .line 47
    :cond_2e
    return-object v0

    .line 48
    :cond_2f
    const/4 v0, 0x0

    .line 49
    throw v0

    .line 50
    :cond_31
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 51
    .line 52
    return-object v0

    .line 53
    :cond_34
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$Builder;

    .line 54
    .line 55
    sget-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 56
    .line 57
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 58
    .line 59
    .line 60
    return-object v0

    .line 61
    :cond_3c
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 62
    .line 63
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;-><init>()V

    .line 64
    .line 65
    .line 66
    return-object v0

    .line 67
    :cond_42
    const-string v2, "data_"

    .line 68
    .line 69
    const-string v3, "dataCase_"

    .line 70
    .line 71
    const-string v4, "startTime_"

    .line 72
    .line 73
    const-string v5, "startZoneOffset_"

    .line 74
    .line 75
    const-string v6, "endTime_"

    .line 76
    .line 77
    const-string v7, "endZoneOffset_"

    .line 78
    .line 79
    const-class v8, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;

    .line 80
    .line 81
    const-class v9, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;

    .line 82
    .line 83
    const-class v10, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;

    .line 84
    .line 85
    const-class v11, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;

    .line 86
    .line 87
    const-class v12, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;

    .line 88
    .line 89
    const-class v13, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;

    .line 90
    .line 91
    const-class v14, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 92
    .line 93
    const-class v15, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;

    .line 94
    .line 95
    const-class v16, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;

    .line 96
    .line 97
    const-class v17, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;

    .line 98
    .line 99
    const-class v18, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationPeriod;

    .line 100
    .line 101
    const-class v19, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;

    .line 102
    .line 103
    const-class v20, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 104
    .line 105
    const-class v21, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;

    .line 106
    .line 107
    const-class v22, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;

    .line 108
    .line 109
    const-class v23, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 110
    .line 111
    const-class v24, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 112
    .line 113
    const-class v25, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;

    .line 114
    .line 115
    const-class v26, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;

    .line 116
    .line 117
    const-class v27, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;

    .line 118
    .line 119
    const-class v28, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;

    .line 120
    .line 121
    const-class v29, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;

    .line 122
    .line 123
    const-class v30, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;

    .line 124
    .line 125
    const-class v31, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 126
    .line 127
    const-class v32, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;

    .line 128
    .line 129
    filled-new-array/range {v2 .. v32}, [Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    const-string v1, "\u0000\u001d\u0001\u0000\u0001|\u001d\u0000\u0000\u0000\u0001\u0002\u0002\u0004\u0003\u0002\u0004\u0004d<\u0000e<\u0000f<\u0000g<\u0000h<\u0000i<\u0000j<\u0000k<\u0000l<\u0000m<\u0000n<\u0000o<\u0000p<\u0000q<\u0000r<\u0000s<\u0000t<\u0000u<\u0000v<\u0000w<\u0000x<\u0000y<\u0000z<\u0000{<\u0000|<\u0000"

    .line 134
    .line 135
    sget-object v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 136
    .line 137
    invoke-static {v2, v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    return-object v0

    .line 142
    :cond_8d
    const/4 v0, 0x1

    .line 143
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    return-object v0
.end method

.method public final getActiveCaloriesBurned()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x65

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getActivityIntensity()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x66

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getAlcoholConsumption()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x7b

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getCyclingPedalingCadence()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x67

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getDataCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    if-eqz p0, :cond_54

    .line 4
    .line 5
    packed-switch p0, :pswitch_data_58

    .line 6
    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return-object p0

    .line 10
    :pswitch_9
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->MENSTRUAL_CYCLE_PHASE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 11
    .line 12
    return-object p0

    .line 13
    :pswitch_c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->ALCOHOL_CONSUMPTION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 14
    .line 15
    return-object p0

    .line 16
    :pswitch_f
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->SYMPTOMS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 17
    .line 18
    return-object p0

    .line 19
    :pswitch_12
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->NICOTINE_INTAKE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 20
    .line 21
    return-object p0

    .line 22
    :pswitch_15
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->WHEELCHAIR_PUSHES:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 23
    .line 24
    return-object p0

    .line 25
    :pswitch_18
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->TOTAL_CALORIES_BURNED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 26
    .line 27
    return-object p0

    .line 28
    :pswitch_1b
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->STEPS_CADENCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 29
    .line 30
    return-object p0

    .line 31
    :pswitch_1e
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->SPEED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 32
    .line 33
    return-object p0

    .line 34
    :pswitch_21
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->SLEEP_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 35
    .line 36
    return-object p0

    .line 37
    :pswitch_24
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->SKIN_TEMPERATURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 38
    .line 39
    return-object p0

    .line 40
    :pswitch_27
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->POWER:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 41
    .line 42
    return-object p0

    .line 43
    :pswitch_2a
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->PLANNED_EXERCISE_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 44
    .line 45
    return-object p0

    .line 46
    :pswitch_2d
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->NUTRITION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 47
    .line 48
    return-object p0

    .line 49
    :pswitch_30
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->MINDFULNESS_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 50
    .line 51
    return-object p0

    .line 52
    :pswitch_33
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->MENSTRUATION_PERIOD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 53
    .line 54
    return-object p0

    .line 55
    :pswitch_36
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->HYDRATION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 56
    .line 57
    return-object p0

    .line 58
    :pswitch_39
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->HEART_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 59
    .line 60
    return-object p0

    .line 61
    :pswitch_3c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->FLOORS_CLIMBED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 62
    .line 63
    return-object p0

    .line 64
    :pswitch_3f
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->EXERCISE_SESSION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 65
    .line 66
    return-object p0

    .line 67
    :pswitch_42
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->ELEVATION_GAINED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 68
    .line 69
    return-object p0

    .line 70
    :pswitch_45
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->DISTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 71
    .line 72
    return-object p0

    .line 73
    :pswitch_48
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->CYCLING_PEDALING_CADENCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 74
    .line 75
    return-object p0

    .line 76
    :pswitch_4b
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->ACTIVITY_INTENSITY:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 77
    .line 78
    return-object p0

    .line 79
    :pswitch_4e
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->ACTIVE_CALORIES_BURNED:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 80
    .line 81
    return-object p0

    .line 82
    :pswitch_51
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->STEPS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 83
    .line 84
    return-object p0

    .line 85
    :cond_54
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;->DATA_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 86
    .line 87
    return-object p0

    .line 88
    nop

    .line 89
    :pswitch_data_58
    .packed-switch 0x64
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
    .end packed-switch
.end method

.method public final getDistance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x68

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getElevationGained()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x69

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getEndTime()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->endTime_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getEndZoneOffset()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->endZoneOffset_:I

    .line 2
    .line 3
    return p0
.end method

.method public final getExerciseSession()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x6a

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getFloorsClimbed()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x6b

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getHeartRate()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x6c

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getHydration()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x6d

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getMenstrualCyclePhase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x7c

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getMindfulnessSession()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x6f

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getNicotineIntake()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x79

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getNutrition()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x70

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getPlannedExerciseSession()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x71

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getPower()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x72

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getSkinTemperature()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x73

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getSleepSession()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x74

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getSpeed()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x75

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getStartTime()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->startTime_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getStartZoneOffset()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->startZoneOffset_:I

    .line 2
    .line 3
    return p0
.end method

.method public final getSteps()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x64

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getStepsCadence()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x76

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getSymptoms()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x7a

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getTotalCaloriesBurned()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x77

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getWheelchairPushes()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x78

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method
