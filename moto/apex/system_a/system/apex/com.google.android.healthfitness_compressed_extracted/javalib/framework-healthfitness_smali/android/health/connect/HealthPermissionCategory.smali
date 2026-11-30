.class public Landroid/health/connect/HealthPermissionCategory;
.super Ljava/lang/Object;
.source "HealthPermissionCategory.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/HealthPermissionCategory$Type;
    }
.end annotation


# static fields
.field public static final whitelist ACTIVE_CALORIES_BURNED:I = 0x1

.field public static final whitelist ACTIVITY_INTENSITY:I = 0x2a

.field public static final whitelist ALCOHOL_CONSUMPTION:I = 0x2c

.field public static final whitelist BASAL_BODY_TEMPERATURE:I = 0x21

.field public static final whitelist BASAL_METABOLIC_RATE:I = 0x9

.field public static final whitelist BLOOD_GLUCOSE:I = 0x1a

.field public static final whitelist BLOOD_PRESSURE:I = 0x1b

.field public static final whitelist BODY_FAT:I = 0xa

.field public static final whitelist BODY_TEMPERATURE:I = 0x1c

.field public static final whitelist BODY_WATER_MASS:I = 0xb

.field public static final whitelist BONE_MASS:I = 0xc

.field public static final whitelist CERVICAL_MUCUS:I = 0x12

.field public static final whitelist DISTANCE:I = 0x2

.field public static final whitelist ELEVATION_GAINED:I = 0x3

.field public static final whitelist EXERCISE:I = 0x4

.field public static final whitelist FLOORS_CLIMBED:I = 0x5

.field public static final whitelist HEART_RATE:I = 0x1d

.field public static final whitelist HEART_RATE_VARIABILITY:I = 0x1e

.field public static final whitelist HEIGHT:I = 0xd

.field public static final whitelist HYDRATION:I = 0x17

.field public static final whitelist INTERMENSTRUAL_BLEEDING:I = 0x26

.field public static final whitelist LEAN_BODY_MASS:I = 0xf

.field public static final blacklist MENSTRUAL_CYCLE_PHASE:I = 0x68

.field public static final whitelist MENSTRUATION:I = 0x14

.field public static final whitelist MINDFULNESS:I = 0x29

.field public static final blacklist NICOTINE_INTAKE:I = 0x2b

.field public static final whitelist NUTRITION:I = 0x18

.field public static final whitelist OVULATION_TEST:I = 0x15

.field public static final whitelist OXYGEN_SATURATION:I = 0x1f

.field public static final whitelist PLANNED_EXERCISE:I = 0x28

.field public static final whitelist POWER:I = 0x24

.field public static final whitelist RESPIRATORY_RATE:I = 0x20

.field public static final whitelist RESTING_HEART_RATE:I = 0x22

.field public static final whitelist SEXUAL_ACTIVITY:I = 0x16

.field public static final whitelist SKIN_TEMPERATURE:I = 0x27

.field public static final whitelist SLEEP:I = 0x19

.field public static final whitelist SPEED:I = 0x25

.field public static final whitelist STEPS:I = 0x6

.field public static final whitelist SYMPTOM_ABDOMINAL_PAIN:I = 0x2d

.field public static final whitelist SYMPTOM_ACNE:I = 0x2e

.field public static final whitelist SYMPTOM_BACK_PAIN:I = 0x2f

.field public static final whitelist SYMPTOM_BLOATING:I = 0x30

.field public static final whitelist SYMPTOM_BRAIN_FOG:I = 0x31

.field public static final whitelist SYMPTOM_BREAST_TENDERNESS:I = 0x32

.field public static final whitelist SYMPTOM_BRITTLE_NAILS:I = 0x33

.field public static final whitelist SYMPTOM_BURNING_MOUTH:I = 0x34

.field public static final whitelist SYMPTOM_CHEST_PAIN:I = 0x35

.field public static final whitelist SYMPTOM_CHEST_TIGHTNESS:I = 0x36

.field public static final whitelist SYMPTOM_CHILLS:I = 0x37

.field public static final whitelist SYMPTOM_CONSTIPATION:I = 0x38

.field public static final whitelist SYMPTOM_COUGH:I = 0x39

.field public static final whitelist SYMPTOM_CRAMPS:I = 0x3a

.field public static final whitelist SYMPTOM_CRAVINGS:I = 0x3b

.field public static final whitelist SYMPTOM_DEHYDRATION:I = 0x3c

.field public static final whitelist SYMPTOM_DIARRHEA:I = 0x3d

.field public static final whitelist SYMPTOM_DIFFICULTY_SWALLOWING:I = 0x3e

.field public static final whitelist SYMPTOM_DIZZINESS:I = 0x3f

.field public static final whitelist SYMPTOM_DRY_SKIN:I = 0x40

.field public static final whitelist SYMPTOM_EARACHES:I = 0x41

.field public static final whitelist SYMPTOM_FATIGUE:I = 0x42

.field public static final whitelist SYMPTOM_FEVER:I = 0x43

.field public static final whitelist SYMPTOM_GENERALIZED_BODY_ACHE:I = 0x44

.field public static final whitelist SYMPTOM_HAIR_LOSS:I = 0x45

.field public static final whitelist SYMPTOM_HEADACHE:I = 0x46

.field public static final whitelist SYMPTOM_HEARTBURN:I = 0x47

.field public static final whitelist SYMPTOM_HEART_PALPITATIONS:I = 0x48

.field public static final whitelist SYMPTOM_HOT_FLASHES:I = 0x49

.field public static final whitelist SYMPTOM_INSOMNIA:I = 0x4a

.field public static final whitelist SYMPTOM_JOINT_PAIN:I = 0x4b

.field public static final whitelist SYMPTOM_JOINT_STIFFNESS:I = 0x4c

.field public static final whitelist SYMPTOM_LOSS_OF_APPETITE:I = 0x4d

.field public static final whitelist SYMPTOM_LOSS_OF_CONSCIOUSNESS:I = 0x4e

.field public static final whitelist SYMPTOM_LOWER_BACK_PAIN:I = 0x4f

.field public static final whitelist SYMPTOM_MEMORY_LAPSE:I = 0x50

.field public static final whitelist SYMPTOM_MOOD_CHANGE:I = 0x51

.field public static final whitelist SYMPTOM_MUSCLE_PAIN:I = 0x52

.field public static final whitelist SYMPTOM_NAUSEA:I = 0x53

.field public static final whitelist SYMPTOM_NIGHT_SWEATS:I = 0x54

.field public static final whitelist SYMPTOM_PELVIC_PAIN:I = 0x55

.field public static final whitelist SYMPTOM_RAPID_POUNDING_OR_FLUTTERING_HEARTBEAT:I = 0x56

.field public static final whitelist SYMPTOM_REDUCED_CAPACITY_FOR_EXERCISE:I = 0x57

.field public static final whitelist SYMPTOM_RUNNY_NOSE:I = 0x58

.field public static final whitelist SYMPTOM_SHORTNESS_OF_BREATH:I = 0x59

.field public static final whitelist SYMPTOM_SKIPPED_HEARTBEAT:I = 0x5a

.field public static final whitelist SYMPTOM_SLEEPINESS:I = 0x5c

.field public static final whitelist SYMPTOM_SLEEP_CHANGES:I = 0x5b

.field public static final whitelist SYMPTOM_SNEEZING:I = 0x5d

.field public static final whitelist SYMPTOM_SNORE:I = 0x5e

.field public static final whitelist SYMPTOM_SORE_THROAT:I = 0x5f

.field public static final whitelist SYMPTOM_STOMACH_ACHE:I = 0x60

.field public static final whitelist SYMPTOM_STUFFY_NOSE:I = 0x61

.field public static final whitelist SYMPTOM_UNEXPLAINED_WEIGHT_CHANGES:I = 0x62

.field public static final whitelist SYMPTOM_VAGINAL_DRYNESS:I = 0x63

.field public static final whitelist SYMPTOM_VAGINAL_ITCHINESS:I = 0x64

.field public static final whitelist SYMPTOM_VOMITING:I = 0x65

.field public static final whitelist SYMPTOM_WATER_RETENTION:I = 0x66

.field public static final whitelist SYMPTOM_WHEEZING:I = 0x67

.field public static final whitelist TOTAL_CALORIES_BURNED:I = 0x23

.field public static final whitelist UNKNOWN:I = 0x0

.field public static final whitelist VO2_MAX:I = 0x7

.field public static final whitelist WEIGHT:I = 0x11

.field public static final whitelist WHEELCHAIR_PUSHES:I = 0x8


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 433
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
