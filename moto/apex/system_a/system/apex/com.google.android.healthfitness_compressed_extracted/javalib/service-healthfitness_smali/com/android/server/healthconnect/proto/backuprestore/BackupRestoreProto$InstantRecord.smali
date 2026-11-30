.class public final Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final BASAL_BODY_TEMPERATURE_FIELD_NUMBER:I = 0x65

.field public static final BASAL_METABOLIC_RATE_FIELD_NUMBER:I = 0x66

.field public static final BLOOD_GLUCOSE_FIELD_NUMBER:I = 0x67

.field public static final BLOOD_PRESSURE_FIELD_NUMBER:I = 0x64

.field public static final BODY_FAT_FIELD_NUMBER:I = 0x68

.field public static final BODY_TEMPERATURE_FIELD_NUMBER:I = 0x69

.field public static final BODY_WATER_MASS_FIELD_NUMBER:I = 0x6a

.field public static final BONE_MASS_FIELD_NUMBER:I = 0x6b

.field public static final CERVICAL_MUCUS_FIELD_NUMBER:I = 0x6c

.field private static final DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

.field public static final HEART_RATE_VARIABILITY_RMSSD_FIELD_NUMBER:I = 0x6d

.field public static final HEIGHT_FIELD_NUMBER:I = 0x6e

.field public static final INTERMENSTRUAL_BLEEDING_FIELD_NUMBER:I = 0x6f

.field public static final LEAN_BODY_MASS_FIELD_NUMBER:I = 0x70

.field public static final MENSTRUATION_FLOW_FIELD_NUMBER:I = 0x71

.field public static final OVULATION_TEST_FIELD_NUMBER:I = 0x72

.field public static final OXYGEN_SATURATION_FIELD_NUMBER:I = 0x73

.field private static volatile PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/healthconnect/jarjar/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final RESPIRATORY_RATE_FIELD_NUMBER:I = 0x74

.field public static final RESTING_HEART_RATE_FIELD_NUMBER:I = 0x75

.field public static final SEXUAL_ACTIVITY_FIELD_NUMBER:I = 0x76

.field public static final TIME_FIELD_NUMBER:I = 0x1

.field public static final VO2_MAX_FIELD_NUMBER:I = 0x77

.field public static final WEIGHT_FIELD_NUMBER:I = 0x78

.field public static final ZONE_OFFSET_FIELD_NUMBER:I = 0x2


# instance fields
.field private dataCase_:I

.field private data_:Ljava/lang/Object;

.field private time_:J

.field private zoneOffset_:I


# direct methods
.method public static -$$Nest$msetBasalBodyTemperature(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x65

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetBasalMetabolicRate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x66

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetBloodGlucose(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x67

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetBloodPressure(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x64

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetBodyFat(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x68

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetBodyTemperature(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x69

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetBodyWaterMass(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x6a

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetBoneMass(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x6b

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetCervicalMucus(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x6c

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetHeartRateVariabilityRmssd(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x6d

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetHeight(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x6e

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetIntermenstrualBleeding(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntermenstrualBleeding;)V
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
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    const/16 p1, 0x6f

    .line 10
    .line 11
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 12
    .line 13
    return-void
.end method

.method public static -$$Nest$msetLeanBodyMass(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x70

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetMenstruationFlow(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x71

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetOvulationTest(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x72

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetOxygenSaturation(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x73

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetRespiratoryRate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x74

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetRestingHeartRate(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x75

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetSexualActivity(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x76

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetTime(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;J)V
    .registers 3

    .line 1
    iput-wide p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->time_:J

    .line 2
    .line 3
    return-void
.end method

.method public static -$$Nest$msetVo2Max(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x77

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetWeight(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 5
    .line 6
    const/16 p1, 0x78

    .line 7
    .line 8
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 9
    .line 10
    return-void
.end method

.method public static -$$Nest$msetZoneOffset(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->zoneOffset_:I

    .line 2
    .line 3
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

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
    iput v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 6
    .line 7
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 29

    .line 1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_81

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
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

    .line 23
    .line 24
    if-nez v0, :cond_2e

    .line 25
    .line 26
    const-class v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1c
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sput-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->PARSER:Lcom/android/server/healthconnect/jarjar/protobuf/Parser;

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
    sget-object v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 51
    .line 52
    return-object v0

    .line 53
    :cond_34
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$Builder;

    .line 54
    .line 55
    sget-object v1, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 56
    .line 57
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)V

    .line 58
    .line 59
    .line 60
    return-object v0

    .line 61
    :cond_3c
    new-instance v0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 62
    .line 63
    invoke-direct {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;-><init>()V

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
    const-string v4, "time_"

    .line 72
    .line 73
    const-string v5, "zoneOffset_"

    .line 74
    .line 75
    const-class v6, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;

    .line 76
    .line 77
    const-class v7, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;

    .line 78
    .line 79
    const-class v8, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;

    .line 80
    .line 81
    const-class v9, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;

    .line 82
    .line 83
    const-class v10, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;

    .line 84
    .line 85
    const-class v11, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;

    .line 86
    .line 87
    const-class v12, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;

    .line 88
    .line 89
    const-class v13, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;

    .line 90
    .line 91
    const-class v14, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;

    .line 92
    .line 93
    const-class v15, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;

    .line 94
    .line 95
    const-class v16, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;

    .line 96
    .line 97
    const-class v17, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntermenstrualBleeding;

    .line 98
    .line 99
    const-class v18, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;

    .line 100
    .line 101
    const-class v19, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;

    .line 102
    .line 103
    const-class v20, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;

    .line 104
    .line 105
    const-class v21, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;

    .line 106
    .line 107
    const-class v22, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;

    .line 108
    .line 109
    const-class v23, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;

    .line 110
    .line 111
    const-class v24, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;

    .line 112
    .line 113
    const-class v25, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;

    .line 114
    .line 115
    const-class v26, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;

    .line 116
    .line 117
    filled-new-array/range {v2 .. v26}, [Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    const-string v1, "\u0000\u0017\u0001\u0000\u0001x\u0017\u0000\u0000\u0000\u0001\u0002\u0002\u0004d<\u0000e<\u0000f<\u0000g<\u0000h<\u0000i<\u0000j<\u0000k<\u0000l<\u0000m<\u0000n<\u0000o<\u0000p<\u0000q<\u0000r<\u0000s<\u0000t<\u0000u<\u0000v<\u0000w<\u0000x<\u0000"

    .line 122
    .line 123
    sget-object v2, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 124
    .line 125
    invoke-static {v2, v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/RawMessageInfo;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    return-object v0

    .line 130
    :cond_81
    const/4 v0, 0x1

    .line 131
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    return-object v0
.end method

.method public final getBasalBodyTemperature()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x65

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getBasalMetabolicRate()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x66

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getBloodGlucose()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x67

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getBloodPressure()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x64

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getBodyFat()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x68

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getBodyTemperature()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x69

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getBodyWaterMass()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x6a

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getBoneMass()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x6b

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getCervicalMucus()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x6c

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getDataCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    if-eqz p0, :cond_48

    .line 4
    .line 5
    packed-switch p0, :pswitch_data_4c

    .line 6
    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return-object p0

    .line 10
    :pswitch_9
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->WEIGHT:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 11
    .line 12
    return-object p0

    .line 13
    :pswitch_c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->VO2_MAX:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 14
    .line 15
    return-object p0

    .line 16
    :pswitch_f
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->SEXUAL_ACTIVITY:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 17
    .line 18
    return-object p0

    .line 19
    :pswitch_12
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->RESTING_HEART_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 20
    .line 21
    return-object p0

    .line 22
    :pswitch_15
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->RESPIRATORY_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 23
    .line 24
    return-object p0

    .line 25
    :pswitch_18
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->OXYGEN_SATURATION:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 26
    .line 27
    return-object p0

    .line 28
    :pswitch_1b
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->OVULATION_TEST:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 29
    .line 30
    return-object p0

    .line 31
    :pswitch_1e
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->MENSTRUATION_FLOW:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 32
    .line 33
    return-object p0

    .line 34
    :pswitch_21
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->LEAN_BODY_MASS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 35
    .line 36
    return-object p0

    .line 37
    :pswitch_24
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->INTERMENSTRUAL_BLEEDING:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 38
    .line 39
    return-object p0

    .line 40
    :pswitch_27
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->HEIGHT:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 41
    .line 42
    return-object p0

    .line 43
    :pswitch_2a
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->HEART_RATE_VARIABILITY_RMSSD:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 44
    .line 45
    return-object p0

    .line 46
    :pswitch_2d
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->CERVICAL_MUCUS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 47
    .line 48
    return-object p0

    .line 49
    :pswitch_30
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BONE_MASS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 50
    .line 51
    return-object p0

    .line 52
    :pswitch_33
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BODY_WATER_MASS:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 53
    .line 54
    return-object p0

    .line 55
    :pswitch_36
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BODY_TEMPERATURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 56
    .line 57
    return-object p0

    .line 58
    :pswitch_39
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BODY_FAT:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 59
    .line 60
    return-object p0

    .line 61
    :pswitch_3c
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BLOOD_GLUCOSE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 62
    .line 63
    return-object p0

    .line 64
    :pswitch_3f
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BASAL_METABOLIC_RATE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 65
    .line 66
    return-object p0

    .line 67
    :pswitch_42
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BASAL_BODY_TEMPERATURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 68
    .line 69
    return-object p0

    .line 70
    :pswitch_45
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->BLOOD_PRESSURE:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 71
    .line 72
    return-object p0

    .line 73
    :cond_48
    sget-object p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;->DATA_NOT_SET:Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 74
    .line 75
    return-object p0

    .line 76
    nop

    .line 77
    :pswitch_data_4c
    .packed-switch 0x64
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

.method public final getHeartRateVariabilityRmssd()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x6d

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getHeight()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x6e

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getLeanBodyMass()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x70

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getMenstruationFlow()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x71

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getOvulationTest()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x72

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getOxygenSaturation()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x73

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getRespiratoryRate()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x74

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getRestingHeartRate()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x75

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getSexualActivity()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x76

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getTime()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->time_:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final getVo2Max()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x77

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getWeight()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->dataCase_:I

    .line 2
    .line 3
    const/16 v1, 0x78

    .line 4
    .line 5
    if-ne v0, v1, :cond_b

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->data_:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-static {}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;->getDefaultInstance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final getZoneOffset()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->zoneOffset_:I

    .line 2
    .line 3
    return p0
.end method
